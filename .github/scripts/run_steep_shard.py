#!/usr/bin/env python3
"""Run one deterministic, load-balanced shard of Ruby and RBS Steep inputs."""

import argparse
import hashlib
import os
import subprocess
from pathlib import Path
from typing import List, Optional, Sequence


# Frozen means of two local Steep 1.10.0 job timings (ns), sampled from
# workers 6 and 11 at 5e90bdf2. Unseen files use their family median.
SAMPLE_NS = {
    "sig/telnyx/internal/cursor_flat_pagination.rbs": 995_288_500,
    "sig/telnyx/internal/type/array_of.rbs": 830_841_500,
    "sig/telnyx/internal/type/enum.rbs": 768_696_500,
    "sig/telnyx/models/call_dial_params.rbs": 1_617_395_500,
    "sig/telnyx/models/calls/action_transfer_params.rbs": 1_466_658_000,
    "sig/telnyx/models/compute/func_list_params.rbs": 1_558_878_500,
    "sig/telnyx/models/iam/role_list_params.rbs": 1_423_803_500,
    "sig/telnyx/resources/ai/assistants.rbs": 868_307_000,
    "sig/telnyx/resources/email_inboxes.rbs": 790_476_000,
    "sig/telnyx/resources/iam/grants.rbs": 747_849_500,
    "sig/telnyx/resources/texml/accounts/conferences/participants.rbs": 784_527_500,
}


def estimate_ns(path: str) -> int:
    if path in SAMPLE_NS:
        return SAMPLE_NS[path]
    if path.startswith("sig/telnyx/models/"):
        return 1_512_768_250
    if path.startswith("sig/telnyx/resources/"):
        return 787_501_750
    return 830_841_500


def hosted_process(path: str) -> int:
    # Steep 1.10.0 Services::PathAssignment hashes target::absolute_path.
    # Model the two hosted jobs with a fixed checkout prefix so workers always
    # agree on coverage. A runner path or Steep change only affects balance.
    key = f"lib::/home/runner/work/telnyx-ruby/telnyx-ruby/{path}"
    return hashlib.md5(key.encode(), usedforsecurity=False).digest()[-1] % 2


def partition_steep_files(root: Path, shard_count: int) -> List[List[Path]]:
    if shard_count < 1:
        raise ValueError("shard count must be positive")

    root = root.resolve()
    files = []
    for directory, pattern in (("lib", "*.rb"), ("sig", "*.rbs")):
        input_root = (root / directory).resolve()
        for path in (root / directory).rglob(pattern):
            if not path.is_file():
                continue
            resolved = path.resolve()
            try:
                resolved.relative_to(input_root)
            except ValueError as error:
                raise ValueError(f"Steep input escapes {directory}/: {path}") from error
            files.append(resolved)

    if not files:
        raise ValueError("no Steep input files found under lib/ or sig/")
    if shard_count > len(files):
        raise ValueError("shard count exceeds Steep input file count")

    shards: List[List[Path]] = [[] for _ in range(shard_count)]
    totals = [0] * shard_count
    # Offset one third of core Ruby bytes in each generated family, leaving
    # one third uncompensated to limit family skew. This is a heuristic,
    # not a runtime estimate. RBS stays independent.
    core = [0] * shard_count
    family_totals = {("lib",): core}
    sizes = {path: path.stat().st_size for path in files}
    for path in sorted(files, key=lambda p: (-sizes[p], p.as_posix())):
        parts = path.relative_to(root).parts
        generated = parts[:3] in (
            ("lib", "telnyx", "models"), ("lib", "telnyx", "resources")
        )
        family = parts[:3] if generated else parts[:1]
        load = family_totals.setdefault(family, [0] * shard_count)
        index = min(
            range(shard_count),
            key=lambda i: (
                3 * load[i] + (core[i] if generated else 0),
                totals[i], len(shards[i]), i,
            ),
        )
        shards[index].append(path)
        load[index] += sizes[path]
        totals[index] += sizes[path]

    # Keep the byte pass intact: its tie breakers affect Ruby placement.
    # Only trial timing weights when every production worker can get RBS.
    signatures = [p for p in files if p.suffix == ".rbs"]
    if shard_count == 12 and len(signatures) >= shard_count:
        shards = [[p for p in shard if p.suffix != ".rbs"] for shard in shards]
        weights = {p: estimate_ns(p.relative_to(root).as_posix()) for p in signatures}
        # A shard finishes when its slower Steep process finishes. Balance
        # estimated signature cost independently for each process, using
        # total cost to break ties. Ruby placement stays unchanged.
        process_loads = [[0] * shard_count for _ in range(2)]
        loads = [0] * shard_count
        for path in sorted(signatures, key=lambda p: (-weights[p], p.as_posix())):
            process = process_loads[hosted_process(path.relative_to(root).as_posix())]
            index = min(range(shard_count), key=lambda i: (process[i], loads[i], i))
            process[index] += weights[path]
            shards[index].append(path)
            loads[index] += weights[path]

    for shard in shards:
        shard.sort(key=lambda path: path.as_posix())
    return shards


STEEP = ["bundle", "exec", "ruby", "-r./.github/scripts/steep_deprecation_cache.rb", "-S", "steep", "check"]


def command_for_shard(
    root: Path, shard_index: int, shard_count: int, jobs: int
) -> List[str]:
    if not 0 <= shard_index < shard_count:
        raise ValueError("shard index must be within the shard count")
    if jobs < 1:
        raise ValueError("jobs must be positive")

    root = root.resolve()
    shards = partition_steep_files(root, shard_count)
    selected = [path.relative_to(root).as_posix() for path in shards[shard_index]]
    return [*STEEP, f"--jobs={jobs}", *selected]


def parse_args(argv: Optional[Sequence[str]] = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument("--shard-index", type=int, required=True)
    parser.add_argument("--shard-count", type=int, required=True)
    parser.add_argument("--jobs", type=int, default=2)
    return parser.parse_args(argv)


def main(argv: Optional[Sequence[str]] = None) -> int:
    args = parse_args(argv)
    root = Path.cwd().resolve()
    command = command_for_shard(
        root,
        shard_index=args.shard_index,
        shard_count=args.shard_count,
        jobs=args.jobs,
    )
    selected = command[len(STEEP) + 1:]
    total_bytes = sum((root / path).stat().st_size for path in selected)
    ruby_count = sum(path.endswith(".rb") for path in selected)
    rbs_count = sum(path.endswith(".rbs") for path in selected)
    print(
        f"Running Steep shard {args.shard_index + 1}/{args.shard_count}: "
        f"{ruby_count} Ruby files, {rbs_count} RBS files, "
        f"{total_bytes} input bytes",
        flush=True,
    )
    # Match staging's JIT setting only for Steep and its worker processes.
    env = os.environ.copy()
    env["RUBYOPT"] = f"{env.get('RUBYOPT', '')} --yjit".strip()
    subprocess.run(command, cwd=root, env=env, check=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
