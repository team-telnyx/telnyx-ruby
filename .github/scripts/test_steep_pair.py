"""Run locally with python3 .github/scripts/test_steep_pair.py (PyYAML)."""
import unittest
from pathlib import Path

import yaml

from run_steep_shard import command_for_shard

ROOT = Path(__file__).resolve().parents[2]


class SteepPairTest(unittest.TestCase):
    def test_isolated_full_matrices(self):
        path = ROOT / ".github/workflows/steep-pair.yml"
        self.assertTrue(path.is_file())
        workflow = yaml.safe_load(path.read_text())
        self.assertEqual(workflow["on"], {"pull_request": {"branches": ["master"], "types": ["opened", "synchronize", "reopened"]}})
        self.assertEqual(workflow["permissions"], {"contents": "read"})
        jobs = workflow["jobs"]
        self.assertEqual(set(jobs), {"eight", "four"})
        self.assertEqual(jobs["four"]["needs"], "eight")
        expected = [p.relative_to(ROOT).as_posix() for directory, pattern in
                    (("lib", "*.rb"), ("sig", "*.rbs"))
                    for p in (ROOT / directory).rglob(pattern) if p.is_file()]
        self.assertTrue(expected)
        for name, count in (("eight", 8), ("four", 4)):
            job = jobs[name]
            self.assertEqual(job["if"], "github.event.pull_request.draft && github.event.pull_request.head.repo.full_name == github.repository && github.head_ref == 'ci/steep-pair'")
            self.assertEqual(job["runs-on"], "ubuntu-24.04")
            self.assertNotIn("permissions", job)
            self.assertEqual(job["steps"], jobs["eight"]["steps"])
            self.assertFalse(job["steps"][0]["with"]["persist-credentials"])
            self.assertEqual(job["steps"][0]["with"]["ref"], "${{ github.sha }}")
            self.assertEqual(job["steps"][-1]["run"].strip(),
                             "python3 .github/scripts/run_steep_shard.py "
                             "--shard-index ${{ matrix.index }} --shard-count ${{ strategy.job-total }} --jobs 2")
            indices = job["strategy"]["matrix"]["index"]
            self.assertEqual(indices, list(range(count)))
            selected = []
            for i in indices:
                command = command_for_shard(ROOT, i, len(indices), 2)
                self.assertEqual(command[:5], ["bundle", "exec", "steep", "check", "--jobs=2"])
                selected.extend(command[5:])
            self.assertCountEqual(selected, expected)


if __name__ == "__main__":
    unittest.main()
