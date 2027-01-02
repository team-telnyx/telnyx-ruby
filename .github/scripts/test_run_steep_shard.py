#!/usr/bin/env python3
import importlib.util
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest import mock

SCRIPT = Path(__file__).with_name("run_steep_shard.py")


def load_module():
    spec = importlib.util.spec_from_file_location("run_steep_shard", SCRIPT)
    if spec is None or spec.loader is None:
        raise AssertionError("unable to load shard helper")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


class RunSteepShardTest(unittest.TestCase):
    def test_twelve_workers_schedule_signatures_by_time_not_size(self) -> None:
        module = load_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            models = root / "sig/telnyx/models"
            models.mkdir(parents=True)
            paths = [models / f"new{i:02}.rbs" for i in range(12)]
            measured = models / "call_dial_params.rbs"
            for path in paths + [measured]:
                path.write_bytes(b"x")
            large = root / "sig/large.rbs"
            large.write_bytes(b"x" * 1000)
            with mock.patch.object(module, "hosted_process", return_value=0):
                shards = module.partition_steep_files(root, 12)
            # Measured model > model median > other median. Ties use path then index.
            self.assertEqual(shards[0], [measured])
            self.assertEqual(shards[1], [paths[0], paths[11]])
            self.assertEqual(shards[2], [large, paths[1]])
            self.assertCountEqual(sum(shards, []), paths + [measured, large])

    def test_hosted_process_matches_steep_1_10_path_assignment(self) -> None:
        module = load_module()
        # Reference values from PathAssignment.index_for on the hosted path.
        self.assertEqual(module.hosted_process("sig/telnyx/client.rbs"), 0)
        self.assertEqual(module.hosted_process("sig/telnyx/file_part.rbs"), 1)

    def test_twelve_workers_balance_both_steep_processes(self) -> None:
        module = load_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            (root / "sig").mkdir()
            paths = [root / "sig" / f"{i:02}.rbs" for i in range(48)]
            for path in paths:
                path.touch()
            # A byte or total-cost round robin puts all even paths on even shards.
            def process(path):
                return int(Path(path).stem) % 2

            with mock.patch.object(module, "hosted_process", side_effect=process):
                shards = module.partition_steep_files(root, 12)
            self.assertCountEqual(sum(shards, []), paths)
            for shard in shards:
                self.assertCountEqual([process(p) for p in shard], [0, 0, 1, 1])

    def test_shards_are_deterministic_disjoint_and_complete(self) -> None:
        module = load_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            files = []
            for subdir, suffix, sizes in [
                ("lib", ".rb", [80, 30, 10, 3]),
                ("sig", ".rbs", [50, 20, 5]),
            ]:
                for index, size in enumerate(sizes):
                    path = root / subdir / f"file_{index}{suffix}"
                    path.parent.mkdir(parents=True, exist_ok=True)
                    path.write_bytes(b"x" * size)
                    files.append(path)
            (root / "lib" / "ignored.txt").write_text("not a Steep input")

            first = module.partition_steep_files(root, shard_count=3)
            second = module.partition_steep_files(root, shard_count=3)

            self.assertEqual(first, second)
            flattened = [path for shard in first for path in shard]
            self.assertCountEqual(flattened, [path.resolve() for path in files])
            self.assertEqual(len(flattened), len(set(flattened)))

    def test_balances_each_kind_even_when_total_bytes_are_equal(self) -> None:
        module = load_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            for folder, suffix in [("lib/telnyx/resources", "rb"), ("lib/telnyx/models", "rb"), ("sig", "rbs")]:
                parent = root / folder
                parent.mkdir(parents=True)
                for i, size in enumerate([100, 80, 60, 40]):
                    (parent / f"{i}.{suffix}").write_bytes(b"x" * size)

            for shard in module.partition_steep_files(root, shard_count=2):
                for kind in ("resources", "models", "sig"):
                    self.assertEqual(sum(p.stat().st_size for p in shard if p.parent.name == kind), 140)

    def test_large_core_file_offsets_generated_ruby_work(self) -> None:
        module = load_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            (root / "lib").mkdir()
            (root / "lib/telnyx.rb").write_bytes(b"x" * 120)
            for family in ("models", "resources"):
                parent = root / "lib/telnyx" / family
                parent.mkdir(parents=True)
                for i in range(12):
                    (parent / f"{i}.rb").write_bytes(b"x" * 10)

            shards = module.partition_steep_files(root, shard_count=2)
            # Independent family byte balancing leaves the entire 120-byte gap.
            totals = [sum(p.stat().st_size for p in shard) for shard in shards]
            self.assertLessEqual(abs(totals[0] - totals[1]), 50)
            for shard in shards:
                for family in ("models", "resources"):
                    self.assertGreaterEqual(sum(p.parent.name == family for p in shard), 4)

    def test_greedy_partition_balances_input_bytes(self) -> None:
        module = load_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for index, size in enumerate([100, 80, 60, 40]):
                path = root / "lib" / f"file_{index}.rb"
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(b"x" * size)
            for index, size in enumerate([90, 70, 50, 30]):
                path = root / "sig" / f"file_{index}.rbs"
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(b"x" * size)

            shards = module.partition_steep_files(root, shard_count=4)
            totals = [sum(path.stat().st_size for path in shard) for shard in shards]
            self.assertLessEqual(max(totals) - min(totals), 30)

    def test_rejects_invalid_shard_arguments_and_empty_inputs(self) -> None:
        module = load_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "lib").mkdir()
            (root / "sig").mkdir()
            with self.assertRaisesRegex(ValueError, "no Steep input files"):
                module.partition_steep_files(root, shard_count=2)
            with self.assertRaisesRegex(ValueError, "shard count"):
                module.partition_steep_files(root, shard_count=0)
            with self.assertRaisesRegex(ValueError, "shard index"):
                module.command_for_shard(root, shard_index=2, shard_count=2, jobs=2)

    def test_yjit_is_scoped_to_steep_and_failures_propagate(self) -> None:
        module = load_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            (root / "sig").mkdir()
            (root / "sig/test.rbs").touch()
            command = [*module.STEEP, "--jobs=2", "sig/test.rbs"]
            with mock.patch.object(module.Path, "cwd", return_value=root), \
                    mock.patch.dict(module.os.environ, {"RUBYOPT": "-w"}), \
                    mock.patch.object(module.subprocess, "run") as run:
                run.side_effect = subprocess.CalledProcessError(1, command)
                with self.assertRaises(subprocess.CalledProcessError):
                    module.main(["--shard-count", "1", "--shard-index", "0"])
                self.assertEqual(module.os.environ["RUBYOPT"], "-w")
                run.assert_called_once_with(
                    command, cwd=root, env=dict(module.os.environ, RUBYOPT="-w --yjit"), check=True
                )

    def test_command_checks_selected_ruby_and_rbs_files(self) -> None:
        module = load_module()
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for index, size in enumerate([40, 20]):
                path = root / "lib" / f"file_{index}.rb"
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(b"x" * size)
            for index, size in enumerate([30, 10]):
                path = root / "sig" / f"file_{index}.rbs"
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(b"x" * size)

            commands = [
                module.command_for_shard(root, shard_index=index, shard_count=2, jobs=2)
                for index in range(2)
            ]
            for command in commands:
                self.assertEqual(
                    command[:8],
                    ["bundle", "exec", "ruby", "-r./.github/scripts/steep_deprecation_cache.rb",
                     "-S", "steep", "check", "--jobs=2"],
                )
                self.assertNotIn("--validate=skip", command)
                self.assertTrue(command[8:])
            selected = [path for command in commands for path in command[8:]]
            self.assertTrue(any(path.startswith("lib/") for path in selected))
            self.assertTrue(any(path.startswith("sig/") for path in selected))


if __name__ == "__main__":
    unittest.main()
