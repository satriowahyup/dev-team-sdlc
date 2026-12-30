#!/usr/bin/env python3
"""Compute the next Semantic Version from git tags and Conventional Commits.

Auto-release rules (when --bump auto):
- BREAKING CHANGE: or `<type>!:` -> major bump
- `feat:` / `feat(scope):`       -> minor bump
- `fix:`, `refactor:`, `perf:`   -> patch bump
- `docs:`, `chore:`, `ci:`, etc. -> skip release (no version bump)
"""

from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
SEMVER_TAG_RE = re.compile(r"^v(\d+)\.(\d+)\.(\d+)$")
BREAKING_RE = re.compile(r"BREAKING CHANGE:|^[a-z]+(\([^)]+\))?!:", re.MULTILINE)
FEAT_RE = re.compile(r"^feat(\([^)]+\))?:", re.MULTILINE)
PATCH_RE = re.compile(r"^(fix|refactor|perf)(\([^)]+\))?:", re.MULTILINE)


def git(*args: str) -> str:
    return subprocess.check_output(["git", *args], cwd=REPO_ROOT, text=True).strip()


def write_outputs(values: dict[str, str]) -> None:
    gh_out = os.environ.get("GITHUB_OUTPUT")
    if gh_out:
        with open(gh_out, "a", encoding="utf-8") as fh:
            for k, v in values.items():
                fh.write(f"{k}={v}\n")
    for k, v in values.items():
        print(f"{k}={v}")


def determine_bump(commit_log: str, manual_bump: str) -> str | None:
    if manual_bump in {"major", "minor", "patch"}:
        return manual_bump
    if BREAKING_RE.search(commit_log):
        return "major"
    if FEAT_RE.search(commit_log):
        return "minor"
    if PATCH_RE.search(commit_log):
        return "patch"
    return None


def main() -> None:
    parser = argparse.ArgumentParser(description="Compute next SemVer release tag.")
    parser.add_argument(
        "--bump",
        choices=["auto", "patch", "minor", "major"],
        default="auto",
        help="Bump mode (auto derives bump from Conventional Commits since last tag).",
    )
    parser.add_argument(
        "--sync-manifest",
        action="store_true",
        help="Write the computed version into plugin.json when releasing.",
    )
    args = parser.parse_args()

    head_tags = [t for t in git("tag", "--points-at", "HEAD").splitlines() if SEMVER_TAG_RE.match(t)]
    if head_tags:
        print(f"HEAD is already tagged with {head_tags}; skipping duplicate release.")
        write_outputs({"should_release": "false"})
        return

    all_tags = [
        t
        for t in git("tag", "--sort=-v:refname", "--list", "v*.*.*").splitlines()
        if SEMVER_TAG_RE.match(t)
    ]

    plugin_path = REPO_ROOT / "plugin.json"
    plugin_data = json.loads(plugin_path.read_text(encoding="utf-8"))
    manifest_version = plugin_data.get("version", "1.0.0")

    if not all_tags:
        next_version = manifest_version
        prev_tag = ""
        bump_reason = "initial"
    else:
        prev_tag = all_tags[0]
        match = SEMVER_TAG_RE.match(prev_tag)
        assert match is not None
        major, minor, patch = (int(match.group(1)), int(match.group(2)), int(match.group(3)))

        commit_log = git("log", f"{prev_tag}..HEAD", "--pretty=format:%s%n%b%n---END---")
        bump_reason = determine_bump(commit_log, args.bump)

        if bump_reason is None:
            print(
                f"No releasable commits (feat/fix/refactor/perf/BREAKING CHANGE) since {prev_tag}; "
                "skipping release."
            )
            write_outputs({"should_release": "false"})
            return

        if bump_reason == "major":
            major, minor, patch = major + 1, 0, 0
        elif bump_reason == "minor":
            minor, patch = minor + 1, 0
        else:
            patch += 1

        next_version = f"{major}.{minor}.{patch}"

    if args.sync_manifest and plugin_data.get("version") != next_version:
        plugin_data["version"] = next_version
        plugin_path.write_text(json.dumps(plugin_data, indent=2) + "\n", encoding="utf-8")

    write_outputs(
        {
            "should_release": "true",
            "version": next_version,
            "tag": f"v{next_version}",
            "prev_tag": prev_tag,
            "bump": bump_reason,
        }
    )


if __name__ == "__main__":
    main()
