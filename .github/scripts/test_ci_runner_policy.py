#!/usr/bin/env python3
import unittest
from pathlib import Path

WORKFLOW = Path(__file__).parents[1] / "workflows" / "ci.yml"


def job_block(text: str, name: str, next_name: str) -> str:
    start = f"  {name}:\n"
    end = f"\n  {next_name}:\n"
    if text.count(start) != 1 or text.count(end) != 1:
        raise AssertionError(f"unable to isolate {name} job")
    return text.split(start, 1)[1].split(end, 1)[0]


class CiRunnerPolicyTest(unittest.TestCase):
    def setUp(self) -> None:
        self.workflow = WORKFLOW.read_text()

    def test_locked_gem_cache_is_limited_to_trusted_hosted_jobs(self):
        import re
        jobs = dict(re.findall(
            r"^  ([\w-]+):\n(.*?)(?=^  [\w-]+:|\Z)",
            self.workflow.split("jobs:\n", 1)[1], re.MULTILINE | re.DOTALL,
        ))
        guard = "if: github.event_name == 'push' || github.event.pull_request.head.repo.full_name == github.repository"
        self.assertNotIn("actions/cache@", jobs["lint-steep"])
        for name in ("lint-rubocop", "lint-sorbet", "test"):
            with self.subTest(job=name):
                body = jobs[name]
                cache, = [step for step in body.split("\n      - ") if "actions/cache@" in step]
                self.assertIn(guard, [line.strip() for line in cache.splitlines()])
                self.assertIn("path: ${{ runner.temp }}/ci-bundle", cache)
                self.assertIn("${{ github.repository }}-ubuntu-24.04-${{ runner.arch }}-", cache)
                self.assertIn("hashFiles('.ruby-version', 'Gemfile', 'Gemfile.lock', '*.gemspec')", cache)
                self.assertNotIn("restore-keys", cache)
                self.assertIn("BUNDLE_PATH=$RUNNER_TEMP/ci-bundle", body)
                self.assertLess(body.index("actions/cache@"), body.index("bundle install"))

    def test_ruby_jobs_use_supported_hosted_image(self) -> None:
        # Inspect actual job blocks, including the conditional fork-safe path.
        import re

        jobs = re.split(r"(?m)^  ([\w-]+):\n", self.workflow.split("jobs:\n", 1)[1])
        ruby_jobs = 0
        for index in range(1, len(jobs), 2):
            name, body = jobs[index:index + 2]
            if "uses: ruby/setup-ruby@" in body:
                ruby_jobs += 1
                with self.subTest(job=name):
                    self.assertRegex(body, r"(?m)^    runs-on: ubuntu-24\.04$")
        self.assertEqual(ruby_jobs, 4)

    def test_publish_uses_the_supported_hosted_ruby_image(self) -> None:
        publish = WORKFLOW.with_name("publish-gem.yml").read_text()
        self.assertRegex(publish, r"(?m)^    runs-on: ubuntu-24\.04$")
        self.assertIn("ruby/setup-ruby@c4e5b1316158f92e3d49443a9d58b31d25ac0f8f", publish)
        self.assertNotIn("ruby-version:", publish)  # Keep the project's .ruby-version.

    def test_production_steep_has_one_pr_facing_check_and_no_skipped_worker_rows(self) -> None:
        self.assertNotIn("  lint-steep-shards:\n", self.workflow)
        self.assertNotIn("  lint-steep-worker:\n", self.workflow)
        self.assertNotIn("  lint-steep-staging:\n", self.workflow)
        self.assertNotIn("workflow_dispatch:", self.workflow)
        self.assertEqual(self.workflow.count("name: lint (steep)\n"), 1)
        steep = job_block(self.workflow, "lint-steep", "lint-sorbet")
        self.assertIn("run_steep_shards.py", steep)

    def test_aggregator_preserves_required_check_name_and_fails_closed(self) -> None:
        steep = job_block(self.workflow, "lint-steep", "lint-sorbet")
        self.assertIn("name: lint (steep)", steep)
        self.assertIn("runs-on: ubuntu-24.04", steep)
        self.assertIn("needs: classify-production-ci", steep)
        self.assertIn("if: ${{ !cancelled() && (needs.classify-production-ci.result != 'success' || needs.classify-production-ci.outputs.run_full == 'true') }}", steep)
        self.assertNotIn("lint-steep-staging", steep)
        self.assertNotIn("lint-steep-signatures", steep)
        self.assertIn("actions: write", steep)
        self.assertIn("TARGET_SHA:", steep)
        self.assertIn("CORRELATION_ID:", steep)
        self.assertIn("PRIMARY_WORKER_REF:", steep)
        self.assertIn("PRIMARY_WORKER_REF: ci/steep-workers", steep)
        self.assertNotIn("ROLLOUT_FALLBACK_REF", steep)

    def test_fork_steep_uses_yjit_only_for_the_full_check(self) -> None:
        steep = job_block(self.workflow, "lint-steep", "lint-sorbet")
        self.assertIn("          bundle install\n          RUBYOPT=--yjit bundle exec ruby -r./.github/scripts/steep_deprecation_cache.rb -S steep check --jobs=2\n", steep)
        self.assertEqual(self.workflow.count("--yjit"), 1)

    def test_existing_rubocop_check_runs_policy_tests(self) -> None:
        rubocop = job_block(self.workflow, "lint-rubocop", "lint-steep")
        self.assertIn("python3 .github/scripts/test_ci_runner_policy.py", rubocop)
        self.assertIn("python3 .github/scripts/test_run_steep_shard.py", rubocop)
        self.assertIn("python3 .github/scripts/test_run_steep_shards.py", rubocop)
        self.assertIn("name: lint (rubocop)", rubocop)

    def test_push_ci_runs_only_on_long_lived_branches_to_avoid_duplicate_pr_checks(self) -> None:
        trigger = self.workflow.split("  push:\n", 1)[1].split("  pull_request:\n", 1)[0]
        self.assertNotIn("- '**'", trigger)
        for branch in ("main", "master", "next", "codegen/stl/**"):
            self.assertIn(f"- '{branch}'", trigger)

    def test_serial_production_signature_job_is_removed(self) -> None:
        self.assertNotIn("  lint-steep-signatures:\n", self.workflow)
        self.assertNotIn("--no-type-check --validate=project", self.workflow)


if __name__ == "__main__":
    unittest.main()
