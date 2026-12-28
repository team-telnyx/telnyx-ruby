#!/usr/bin/env python3
import importlib.util
import io
import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

SCRIPT = Path(__file__).with_name("run_steep_shards.py")


def load_module():
    spec = importlib.util.spec_from_file_location("run_steep_shards", SCRIPT)
    if spec is None or spec.loader is None:
        raise AssertionError("unable to load shard orchestrator")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


class FakeActionsApi:
    def __init__(self):
        self.dispatched = []
        self.cancelled = []

    def dispatch(self, ref, inputs):
        self.dispatched.append((ref, inputs.copy()))

    def find_runs(self, correlation_id, *, quick=False):
        return [
            {
                "id": 100 + shard,
                "name": f"Steep worker {correlation_id} · shard {shard}",
                "html_url": f"https://example.test/runs/{100 + shard}",
                "status": "completed",
                "conclusion": "success",
                "run_started_at": "2026-08-15T00:00:00Z",
                "updated_at": "2026-08-15T00:01:00Z",
            }
            for shard in range(12)
        ]

    def get_run(self, run_id):
        return next(run for run in self.find_runs("123-1-" + "a" * 40) if run["id"] == run_id)

    def cancel(self, run_id):
        self.cancelled.append(run_id)


class RunSteepShardsTest(unittest.TestCase):
    def test_retries_transient_github_server_errors_with_bounded_backoff(self):
        module = load_module()

        class Response:
            def __enter__(self):
                return self

            def __exit__(self, *_args):
                return False

            def read(self):
                return b'{"workflow_runs":[]}'

        for status in (500, 502, 503, 504):
            with self.subTest(status=status):
                api = module.GitHubActionsApi("https://api.github.test", "owner/repo", "token")
                transient = module.urllib.error.HTTPError(
                    "https://api.github.test",
                    status,
                    "Server Error",
                    {},
                    io.BytesIO(b'{"message":"Server Error"}'),
                )
                with (
                    mock.patch.object(
                        module.urllib.request, "urlopen", side_effect=[transient, Response()]
                    ) as request,
                    mock.patch.object(module.time, "sleep") as sleep,
                ):
                    result = api._request("GET", "/actions/runs")

                self.assertEqual(result, {"workflow_runs": []})
                self.assertEqual(request.call_count, 2)
                sleep.assert_called_once_with(2)

    def test_does_not_retry_non_transient_github_api_errors(self):
        module = load_module()
        api = module.GitHubActionsApi("https://api.github.test", "owner/repo", "token")
        permanent = module.urllib.error.HTTPError(
            "https://api.github.test", 422, "Unprocessable", {}, io.BytesIO(b'{"message":"bad request"}')
        )
        with (
            mock.patch.object(module.urllib.request, "urlopen", side_effect=permanent) as request,
            mock.patch.object(module.time, "sleep") as sleep,
            self.assertRaises(module.ApiError),
        ):
            api._request("POST", "/actions/workflows/ci.yml/dispatches", {})

        self.assertEqual(request.call_count, 1)
        sleep.assert_not_called()

    def test_installs_handlers_so_parent_cancellation_reaches_workers(self):
        module = load_module()
        with mock.patch.object(module.signal, "signal") as install:
            module.install_signal_handlers()
        self.assertEqual(install.call_count, 2)

    def test_dispatches_twelve_workers_and_reports_one_successful_summary(self):
        module = load_module()
        api = FakeActionsApi()
        correlation = "123-1-" + "a" * 40
        with tempfile.TemporaryDirectory() as directory:
            summary = Path(directory) / "summary.md"
            result = module.orchestrate(
                api=api,
                worker_ref="ci/steep-workers",
                target_sha="a" * 40,
                correlation_id=correlation,
                summary_path=summary,
                poll_seconds=0,
                timeout_seconds=1,
            )

            self.assertTrue(result)
            self.assertEqual(
                [ref for ref, _ in api.dispatched], ["ci/steep-workers"] * 12
            )
            self.assertEqual(
                [inputs["shard_index"] for _, inputs in api.dispatched],
                [str(index) for index in range(12)],
            )
            for _, inputs in api.dispatched:
                self.assertEqual(inputs["shard_count"], "12")
                self.assertEqual(inputs["target_sha"], "a" * 40)
                self.assertEqual(inputs["correlation_id"], correlation)
            text = summary.read_text()
            self.assertIn("## Steep shards", text)
            self.assertIn("12 GitHub-hosted workers", text)
            self.assertEqual(text.count("✅"), 12)

    def test_fails_closed_when_any_worker_fails(self):
        module = load_module()

        class FailedWorkerApi(FakeActionsApi):
            def get_run(self, run_id):
                run = super().get_run(run_id).copy()
                if run_id == 102:
                    run["conclusion"] = "failure"
                return run

        api = FailedWorkerApi()
        with tempfile.TemporaryDirectory() as directory:
            summary = Path(directory) / "summary.md"
            with self.assertRaisesRegex(RuntimeError, r"\[2\]"):
                module.orchestrate(
                    api=api,
                    worker_ref="ci/steep-workers",
                    target_sha="a" * 40,
                    correlation_id="123-1-" + "a" * 40,
                    summary_path=summary,
                    poll_seconds=0,
                    timeout_seconds=1,
                )
            self.assertIn("Shard 2: ❌", summary.read_text())

    def test_partial_timeout_cleans_only_attempted_exact_children_even_if_late(self):
        module = load_module()
        correlation = "123-2-" + "a" * 40
        api = FakeActionsApi()
        api.dispatch = mock.Mock(side_effect=[None, TimeoutError("accepted")])
        runs = [dict(run, status="queued") for run in api.find_runs(correlation)]
        unrelated = [
            dict(runs[0], id=i, display_title=module.title_for(other, 0))
            for i, other in enumerate(("124-2-" + "a" * 40, "123-1-" + "a" * 40,
                                       "123-2-" + "b" * 40), 200)
        ]
        api.find_runs = mock.Mock(side_effect=[[], unrelated + runs])
        with self.assertRaisesRegex(TimeoutError, "accepted"):
            module.orchestrate(api, "ci/steep-workers", "a" * 40, correlation, None, 0)
        self.assertEqual(api.cancelled, [100, 101])

    def test_cleanup_is_bounded_and_reports_failures_without_masking_signal(self):
        module = load_module()
        correlation = "123-1-" + "a" * 40
        api = FakeActionsApi()
        runs = [dict(run, status="queued") for run in api.find_runs(correlation)]
        runs[2]["status"] = "completed"
        api.dispatch = mock.Mock(side_effect=[None] * 3 + [module.CancellationRequested("stop")])
        api.find_runs = mock.Mock(side_effect=[OSError(), runs[:1]] + [runs[:3]] * 3)
        api.cancel = mock.Mock(side_effect=[OSError("denied"), None])
        with (
            mock.patch("sys.stderr", new_callable=io.StringIO) as errors,
            mock.patch.object(module.time, "sleep") as sleep,
            self.assertRaisesRegex(module.CancellationRequested, "stop"),
        ):
            module.orchestrate(api, "ci/steep-workers", "a" * 40, correlation, None)
        self.assertEqual(api.find_runs.call_count, 5)
        self.assertEqual(sleep.call_args_list, [mock.call(2)] * 4)
        self.assertEqual(api.cancel.call_args_list, [mock.call(100), mock.call(101)])
        self.assertIn("100", errors.getvalue())
        self.assertIn("[3]", errors.getvalue())

    def test_rejects_correlation_for_different_target_before_dispatch(self):
        module = load_module()
        api = FakeActionsApi()
        with self.assertRaises(ValueError):
            module.orchestrate(api, "ci/steep-workers", "a" * 40, "123-1-" + "b" * 40, None)
        self.assertFalse(api.dispatched)

    def test_cleanup_requests_do_not_spend_normal_retry_budget(self):
        module = load_module()
        api = module.GitHubActionsApi("https://api.github.test", "owner/repo", "token")
        api.dispatch = mock.Mock(side_effect=TimeoutError("accepted"))
        unavailable = module.urllib.error.HTTPError("url", 503, "down", {}, io.BytesIO())
        with (
            mock.patch.object(module.urllib.request, "urlopen", side_effect=unavailable) as request,
            mock.patch.object(module.time, "sleep"),
            mock.patch("sys.stderr", new_callable=io.StringIO),
            self.assertRaisesRegex(TimeoutError, "accepted"),
        ):
            module.orchestrate(api, "ci/steep-workers", "a" * 40, "123-1-" + "a" * 40, None)
        self.assertEqual(request.call_count, 5)
        self.assertTrue(all(call.kwargs["timeout"] <= 3 for call in request.call_args_list))

    def release(self, sha="a", repo="owner/repo"):
        return {
            "number": 7, "state": "open",
            "base": {"ref": "master", "repo": {"full_name": "owner/repo"}},
            "head": {"ref": "release-please--master", "repo": {"full_name": repo}, "sha": sha * 40},
        }

    def run_parent(self, module, api, pr=None, event_name="pull_request", payload=None):
        with tempfile.TemporaryDirectory() as directory:
            event = Path(directory) / "event.json"
            event.write_text(payload or json.dumps({
                "repository": {"full_name": "owner/repo", "default_branch": "master"},
                "number": 7, "pull_request": self.release() if pr is None else pr,
            }))
            env = dict(GH_TOKEN="token", TARGET_SHA="a" * 40, CORRELATION_ID="123-2-" + "a" * 40,
                       PRIMARY_WORKER_REF="ci/steep-workers", GITHUB_REPOSITORY="owner/repo",
                       GITHUB_API_URL="https://api.github.test", GITHUB_EVENT_PATH=str(event),
                       GITHUB_EVENT_NAME=event_name, GITHUB_RUN_ATTEMPT="2", GITHUB_RUN_ID="123")
            with (
                mock.patch.dict(module.os.environ, env, clear=True),
                mock.patch.object(module.signal, "signal"),
                mock.patch.object(module, "GitHubActionsApi", return_value=api),
                mock.patch.object(module.time, "sleep") as sleep,
            ):
                try:
                    return module.main()
                finally:
                    self.assertNotIn(mock.call(20), sleep.call_args_list)

    def test_stale_rerun_stops_before_first_dispatch(self):
        module = load_module()
        api = module.GitHubActionsApi("https://api.github.test", "owner/repo", "token")
        api.dispatch = mock.Mock(side_effect=AssertionError("unexpected dispatch"))
        response = mock.MagicMock()
        response.__enter__.return_value.read.return_value = json.dumps(self.release("b")).encode()
        with (
            mock.patch.object(module.urllib.request, "urlopen", return_value=response) as request,
            self.assertRaisesRegex(RuntimeError, "superseded"),
        ):
            self.run_parent(module, api)
        self.assertEqual([call.args[0].full_url for call in request.call_args_list],
                         ["https://api.github.test/repos/owner/repo/pulls/7"] * 2)

    def test_live_change_during_dispatch_or_poll_cancels_only_outstanding_workers(self):
        module = load_module()
        for n, expected in [(1, [100]), (13, list(range(101, 112)))]:
            with self.subTest(current_reads=n):
                api = FakeActionsApi()
                api.get = mock.Mock(side_effect=[self.release()] * n + [self.release("b")] * 2)
                runs = api.find_runs("123-2-" + "a" * 40)
                pending = [dict(run, status="queued") for run in runs]
                api.find_runs = mock.Mock(return_value=pending)
                api.get_run = mock.Mock(side_effect=[runs[0], *pending[1:], *runs])
                with self.assertRaisesRegex(RuntimeError, "superseded"):
                    self.run_parent(module, api)
                self.assertEqual(api.cancelled, expected)
                self.assertEqual(len(api.dispatched), min(n, 12))

    def test_truncated_head_read_keeps_all_workers_during_dispatch_and_poll(self):
        from http.client import IncompleteRead

        module = load_module()
        for index in (0, 1, 12):
            with self.subTest(index=index):
                api = FakeActionsApi()
                responses = [self.release()] * 13
                responses[index] = IncompleteRead(b"{", 100)
                api.get = mock.Mock(side_effect=responses)
                self.assertEqual(self.run_parent(module, api, self.release()), 0)
                self.assertEqual(api.get.call_count, 13)
                self.assertEqual(len(api.dispatched), 12)
                self.assertFalse(api.cancelled)

    def test_inconclusive_or_current_head_keeps_all_checks(self):
        module = load_module()
        for pr, name, response, reads in [
            (self.release(), "pull_request", self.release(), True),
            (self.release(), "pull_request", module.ApiError(503, "down"), True),
            (self.release(), "pull_request", {}, True),
            (self.release(repo="fork/repo"), "pull_request", self.release("b"), False),
            ({}, "pull_request", self.release("b"), False),
            (self.release(), "push", self.release("b"), False),
        ]:
            with self.subTest(pr=pr, name=name, response=response):
                api = FakeActionsApi()
                api.get = mock.Mock(return_value=response)
                if isinstance(response, Exception):
                    api.get.side_effect = response
                self.assertEqual(self.run_parent(module, api, pr, name), 0)
                self.assertEqual(api.get.called, reads)
                self.assertEqual(len(api.dispatched), 12)
                self.assertFalse(api.cancelled)

    def test_signal_during_live_read_propagates_after_cleanup(self):
        module = load_module()
        api = FakeActionsApi()
        api.get = mock.Mock(side_effect=[self.release(), module.CancellationRequested("signal")])
        api.find_runs = mock.Mock(return_value=[dict(run, status="queued")
                                                for run in api.find_runs("123-2-" + "a" * 40)])
        with self.assertRaisesRegex(module.CancellationRequested, "signal"):
            self.run_parent(module, api)
        self.assertEqual(api.cancelled, [100])

    def test_parent_permissions(self):
        workflow = (SCRIPT.parents[1] / "workflows/ci.yml").read_text()
        parent = workflow.split("  lint-steep:", 1)[1].split("    steps:", 1)[0]
        self.assertEqual(parent.split("permissions:", 1)[1].splitlines()[1:], [
            "      actions: write", "      contents: read", "      pull-requests: read",
        ])

    def test_bad_event_file_retains_full_checks(self):
        module = load_module()
        for payload in ("[", "null"):
            api = FakeActionsApi()
            self.assertEqual(self.run_parent(module, api, payload=payload), 0)
            self.assertEqual(len(api.dispatched), 12)

    def test_duplicate_workers_remain_owned_when_cleanup_listing_fails(self):
        module = load_module()
        api = FakeActionsApi()
        correlation = "123-1-" + "a" * 40
        runs = [dict(run, status="queued") for run in api.find_runs(correlation)]
        runs.insert(1, dict(runs[0], id=112))
        runs.append(dict(runs[0], id=113, status="completed"))
        runs.append(dict(runs[0], id=114, display_title="unrelated"))
        self.assertEqual(len({run["id"] for run in runs}), len(runs))
        api.find_runs = mock.Mock(side_effect=[runs, OSError("offline")])
        with self.assertRaisesRegex(RuntimeError, "multiple worker runs"):
            module.orchestrate(api, "ci/steep-workers", "a" * 40, correlation, None, 0)
        self.assertCountEqual(api.cancelled, range(100, 113))

    def test_duplicate_last_shard_fails_and_cancels_both_workers(self):
        module = load_module()
        api = FakeActionsApi()
        correlation = "123-1-" + "a" * 40
        runs = [dict(run, status="queued") for run in api.find_runs(correlation)]
        api.find_runs = mock.Mock(return_value=runs + [dict(runs[-1], id=112)])
        with self.assertRaisesRegex(RuntimeError, "multiple worker runs"):
            module.orchestrate(api, "ci/steep-workers", "a" * 40, correlation, None, 0)
        self.assertCountEqual(api.cancelled, range(100, 113))

    def test_timeout_cancels_discovered_workers(self):
        module = load_module()

        class HangingWorkerApi(FakeActionsApi):
            def find_runs(self, correlation_id, *, quick=False):
                runs = super().find_runs(correlation_id)[:2]
                for run in runs:
                    run["status"] = "in_progress"
                    run["conclusion"] = None
                return runs

            def get_run(self, run_id):
                return next(
                    run
                    for run in self.find_runs("123-1-" + "a" * 40)
                    if run["id"] == run_id
                )

        api = HangingWorkerApi()
        with self.assertRaisesRegex(TimeoutError, r"\[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11\]"):
            module.orchestrate(
                api=api,
                worker_ref="ci/steep-workers",
                target_sha="a" * 40,
                correlation_id="123-1-" + "a" * 40,
                summary_path=None,
                poll_seconds=0.001,
                timeout_seconds=0.01,
            )
        self.assertEqual(api.cancelled, [100, 101])

    def test_dispatch_failure_is_fail_closed_without_untrusted_ref_fallback(self):
        module = load_module()

        class UnavailableApi(FakeActionsApi):
            def dispatch(self, ref, inputs):
                raise module.ApiError(422, "workflow_dispatch is unavailable")

        api = UnavailableApi()
        with self.assertRaises(module.ApiError):
            module.orchestrate(
                api=api,
                worker_ref="ci/steep-workers",
                target_sha="a" * 40,
                correlation_id="123-1-" + "a" * 40,
                summary_path=None,
                poll_seconds=0,
                timeout_seconds=1,
            )
        self.assertEqual(api.dispatched, [])


if __name__ == "__main__":
    unittest.main()
