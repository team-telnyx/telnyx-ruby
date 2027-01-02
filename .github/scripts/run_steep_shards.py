#!/usr/bin/env python3
"""Dispatch protected Steep workers and require every shard to succeed."""

import http.client
import json
import os
import re
import signal
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from datetime import datetime
from pathlib import Path
from typing import Dict, List, Optional

from classify_production_ci import superseded_release

WORKFLOW = "ci.yml"
# Smallest pool accepted by ci/steep-workers. Each runs two Steep processes.
SHARD_COUNT = 4
TRANSIENT_HTTP_STATUSES = frozenset({500, 502, 503, 504})
MAX_API_ATTEMPTS = 4
SHA_RE = re.compile(r"^[0-9a-f]{40}$")
CORRELATION_RE = re.compile(r"^[0-9]+-[0-9]+-[0-9a-f]{40}$")


class ApiError(RuntimeError):
    def __init__(self, status: int, message: str):
        super().__init__(f"GitHub API returned {status}: {message}")
        self.status = status


class CancellationRequested(RuntimeError):
    pass


def install_signal_handlers() -> None:
    def cancel(signum, _frame):
        raise CancellationRequested(f"received signal {signum}")

    signal.signal(signal.SIGINT, cancel)
    signal.signal(signal.SIGTERM, cancel)


class GitHubActionsApi:
    """Minimal GitHub Actions REST boundary used by the orchestrator."""

    def __init__(self, api_url: str, repository: str, token: str):
        self.base = f"{api_url.rstrip('/')}/repos/{repository}"
        self.token = token
        self.prefix = f"repos/{repository}/"

    def get(self, path):
        if not path.startswith(self.prefix):
            raise ValueError("unexpected repository")
        return self._request("GET", "/" + path[len(self.prefix):], quick=True)

    def _request(self, method: str, path: str, payload=None, *, quick=False):
        data = None if payload is None else json.dumps(payload).encode()
        request = urllib.request.Request(
            f"{self.base}{path}",
            data=data,
            method=method,
            headers={
                "Accept": "application/vnd.github+json",
                "Authorization": f"Bearer {self.token}",
                "Content-Type": "application/json",
                "X-GitHub-Api-Version": "2022-11-28",
            },
        )
        attempts = 1 if quick else MAX_API_ATTEMPTS
        for attempt in range(attempts):
            try:
                with urllib.request.urlopen(request, timeout=3 if quick else 30) as response:
                    body = response.read()
                    return None if not body else json.loads(body.decode())
            except urllib.error.HTTPError as error:
                body = error.read().decode(errors="replace")
                should_retry = (
                    error.code in TRANSIENT_HTTP_STATUSES
                    and attempt + 1 < attempts
                )
                if not should_retry:
                    raise ApiError(error.code, body) from error
                time.sleep(2 ** (attempt + 1))

        raise AssertionError("unreachable GitHub API retry state")

    def dispatch(self, ref: str, inputs: Dict[str, str]) -> None:
        # Ref: https://docs.github.com/en/rest/actions/workflows#create-a-workflow-dispatch-event
        self._request(
            "POST",
            f"/actions/workflows/{WORKFLOW}/dispatches",
            {"ref": ref, "inputs": inputs},
        )

    def find_runs(self, correlation_id: str, *, quick=False) -> List[dict]:
        # Ref: https://docs.github.com/en/rest/actions/workflow-runs#list-workflow-runs-for-a-workflow
        query = urllib.parse.urlencode({"event": "workflow_dispatch", "per_page": 100})
        result = self._request(
            "GET", f"/actions/workflows/{WORKFLOW}/runs?{query}", quick=quick
        )
        prefix = f"Steep worker {correlation_id} · shard "
        return [
            run
            for run in result.get("workflow_runs", [])
            if run.get("display_title", run.get("name", "")).startswith(prefix)
        ]

    def get_run(self, run_id: int) -> dict:
        return self._request("GET", f"/actions/runs/{run_id}")

    def cancel(self, run_id: int) -> None:
        try:
            self._request("POST", f"/actions/runs/{run_id}/cancel", quick=True)
        except ApiError as error:
            if error.status != 409:
                raise


def title_for(correlation_id: str, shard: int) -> str:
    return f"Steep worker {correlation_id} · shard {shard}"


def validate_inputs(target_sha: str, correlation_id: str, worker_ref: str) -> None:
    if not SHA_RE.fullmatch(target_sha):
        raise ValueError("TARGET_SHA must be a lowercase 40-character commit SHA")
    if not CORRELATION_RE.fullmatch(correlation_id) or not correlation_id.endswith(target_sha):
        raise ValueError("CORRELATION_ID has an invalid shape")
    if not worker_ref or any(character.isspace() for character in worker_ref):
        raise ValueError("worker ref must be non-empty and contain no whitespace")


def duration(run: dict) -> str:
    start = run.get("run_started_at")
    end = run.get("updated_at")
    if not start or not end:
        return "n/a"
    started = datetime.fromisoformat(start.replace("Z", "+00:00"))
    finished = datetime.fromisoformat(end.replace("Z", "+00:00"))
    seconds = max(0, int((finished - started).total_seconds()))
    return f"{seconds // 60}m {seconds % 60:02d}s"


def write_summary(summary_path: Optional[Path], runs: Dict[int, dict]) -> None:
    if summary_path is None:
        return
    lines = ["## Steep shards", "", f"{SHARD_COUNT} GitHub-hosted workers requested for the same immutable commit.", ""]
    for shard in range(SHARD_COUNT):
        run = runs[shard]
        icon = "✅" if run.get("conclusion") == "success" else "❌"
        lines.append(
            f"- Shard {shard}: {icon} [{duration(run)}]({run.get('html_url', '')})"
        )
    summary_path.write_text("\n".join(lines) + "\n")


def cleanup(api, correlation_id, attempted, run_ids, terminal_runs, poll_seconds, duplicates):
    missing = set(attempted.values()) - run_ids.keys()
    handled = set(run_ids.values())

    def cancel(run_id):
        try:
            api.cancel(run_id)
        except CancellationRequested:
            raise
        except Exception as error:
            print(f"Unresolved Steep worker {run_id}: {error}", file=sys.stderr)

    for shard, run_id in run_ids.items():
        if shard not in terminal_runs:
            cancel(run_id)

    for run_id, status in duplicates.items():
        if run_id not in handled and status != "completed":
            cancel(run_id)
        handled.add(run_id)

    for attempt in range(5):
        if not attempted or (attempt and not missing):
            break
        if attempt:
            time.sleep(min(2, poll_seconds))
        try:
            for run in api.find_runs(correlation_id, quick=True):
                shard = attempted.get(run.get("display_title", run.get("name")))
                if shard is None or run["id"] in handled:
                    continue
                missing.discard(shard)
                handled.add(run["id"])
                if run.get("status") != "completed":
                    cancel(run["id"])
        except CancellationRequested:
            raise
        except Exception as error:
            print(f"Steep cleanup discovery failed: {error}", file=sys.stderr)
    if missing:
        print(f"Unresolved Steep shards for {correlation_id}: {sorted(missing)}", file=sys.stderr)


def orchestrate(
    api,
    worker_ref: str,
    target_sha: str,
    correlation_id: str,
    summary_path: Optional[Path],
    poll_seconds: float = 5,
    timeout_seconds: float = 3300,
    event=None,
) -> bool:
    validate_inputs(target_sha, correlation_id, worker_ref)

    def check_head():
        try:
            stale = event and superseded_release(event, api.get, delay=0)
        except (ApiError, http.client.HTTPException):
            return  # Unconfirmed: retain full validation. Never swallow cancellation.
        if stale:
            raise RuntimeError("Release PR head superseded")

    attempted = {}
    duplicates = {}
    run_ids: Dict[int, int] = {}
    terminal_runs: Dict[int, dict] = {}
    try:
        for shard in range(SHARD_COUNT):
            check_head()
            # A timeout or signal can follow acceptance of the dispatch.
            attempted[title_for(correlation_id, shard)] = shard
            api.dispatch(worker_ref, {
                "target_sha": target_sha,
                "shard_index": str(shard),
                "shard_count": str(SHARD_COUNT),
                "correlation_id": correlation_id,
            })

        deadline = time.monotonic() + timeout_seconds
        while time.monotonic() < deadline:
            check_head()
            for run in api.find_runs(correlation_id):
                shard = attempted.get(run.get("display_title", run.get("name")))
                if shard is None:
                    continue
                if run_ids.setdefault(shard, run["id"]) != run["id"]:
                    # Retain every matching ID even if cleanup cannot list runs again.
                    duplicates[run["id"]] = run.get("status")
            if duplicates:
                raise RuntimeError("multiple worker runs found for a Steep shard")

            for shard, run_id in run_ids.items():
                run = api.get_run(run_id)
                if run.get("status") == "completed":
                    terminal_runs[shard] = run

            if len(terminal_runs) == SHARD_COUNT:
                write_summary(summary_path, terminal_runs)
                failed = [
                    shard
                    for shard, run in terminal_runs.items()
                    if run.get("conclusion") != "success"
                ]
                if failed:
                    raise RuntimeError(f"Steep workers failed or were cancelled: {failed}")
                return True
            time.sleep(poll_seconds)
    finally:
        if len(terminal_runs) != SHARD_COUNT:
            cleanup(api, correlation_id, attempted, run_ids, terminal_runs, poll_seconds, duplicates)

    missing = sorted(set(range(SHARD_COUNT)) - set(terminal_runs))
    raise TimeoutError(f"Timed out waiting for Steep workers: {missing}")


def main() -> int:
    install_signal_handlers()
    required = [
        "GH_TOKEN",
        "TARGET_SHA",
        "CORRELATION_ID",
        "PRIMARY_WORKER_REF",
        "GITHUB_REPOSITORY",
        "GITHUB_API_URL",
    ]
    missing = [name for name in required if not os.environ.get(name)]
    if missing:
        raise RuntimeError(f"Missing required environment variables: {missing}")

    api = GitHubActionsApi(
        os.environ["GITHUB_API_URL"],
        os.environ["GITHUB_REPOSITORY"],
        os.environ["GH_TOKEN"],
    )
    try:
        event = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_text())
        event["event_name"] = os.environ.get("GITHUB_EVENT_NAME")
    except (OSError, KeyError, ValueError, TypeError):
        event = None
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    orchestrate(
        api=api,
        worker_ref=os.environ["PRIMARY_WORKER_REF"],
        target_sha=os.environ["TARGET_SHA"],
        correlation_id=os.environ["CORRELATION_ID"],
        summary_path=Path(summary) if summary else None,
        event=event,
    )
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (ApiError, RuntimeError, TimeoutError, ValueError) as error:
        print(f"Steep shard orchestration failed: {error}", file=sys.stderr)
        raise SystemExit(1)
