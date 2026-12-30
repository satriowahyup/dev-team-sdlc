#!/usr/bin/env python3
"""Validate dev-team-sdlc plugin manifest, skills, references, and README links."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
ALLOWED_PLUGIN_KEYS = {
    "name",
    "description",
    "logo",
    "suggestedPrompts",
    "displayName",
    "version",
    "author",
    "homepage",
    "repository",
    "disabled",
}


def fail(msg: str) -> None:
    print(f"ERROR: {msg}", file=sys.stderr)
    sys.exit(1)


def validate_plugin_json() -> None:
    plugin_path = REPO_ROOT / "plugin.json"
    if not plugin_path.exists():
        fail("plugin.json not found")

    data = json.loads(plugin_path.read_text(encoding="utf-8"))
    extra = set(data.keys()) - ALLOWED_PLUGIN_KEYS
    if extra:
        fail(f"Unsupported top-level keys in plugin.json: {sorted(extra)}")

    if not data.get("name"):
        fail("plugin.json missing 'name'")

    version = data.get("version", "")
    if not re.match(r"^\d+\.\d+\.\d+$", version):
        fail(f"plugin.json version '{version}' is not valid SemVer (X.Y.Z)")

    logo = data.get("logo")
    if logo and not (REPO_ROOT / logo).exists():
        fail(f"plugin.json logo path missing: {logo}")

    prompts = data.get("suggestedPrompts", [])
    if len(prompts) > 3:
        fail(f"plugin.json has {len(prompts)} suggestedPrompts (max 3)")

    print(f"OK: plugin.json valid (name={data['name']}, version={version})")


def validate_rules() -> None:
    for rel in ("AGENTS.md", "rules/AGENTS.md", "references/default-stack.md"):
        if not (REPO_ROOT / rel).exists():
            fail(f"Required file missing: {rel}")
    print("OK: Shared rules and default stack profile present")


def validate_skills() -> None:
    skills_root = REPO_ROOT / "skills"
    skill_dirs = sorted(p for p in skills_root.iterdir() if p.is_dir())
    if not skill_dirs:
        fail("No skill directories found under skills/")

    for skill_dir in skill_dirs:
        skill_md = skill_dir / "SKILL.md"
        if not skill_md.exists():
            fail(f"Missing SKILL.md in {skill_dir.name}")

        raw = skill_md.read_text(encoding="utf-8")
        fm_match = re.match(r"^---\r?\n(.*?)\r?\n---", raw, flags=re.DOTALL)
        if not fm_match:
            fail(f"Missing YAML frontmatter in {skill_dir.name}/SKILL.md")

        fm = fm_match.group(1)
        if not re.search(rf"^name:\s*{re.escape(skill_dir.name)}\s*$", fm, flags=re.MULTILINE):
            fail(f"Frontmatter name mismatch in {skill_dir.name}/SKILL.md")
        if not re.search(r"^description:\s*", fm, flags=re.MULTILINE):
            fail(f"Frontmatter missing description in {skill_dir.name}/SKILL.md")

        links = re.findall(r"\]\((\./[^)]+)\)", raw)
        for rel in links:
            target = (skill_dir / rel).resolve()
            if not target.exists():
                fail(f"Broken relative link in {skill_dir.name}/SKILL.md: {rel}")

    print(f"OK: Validated {len(skill_dirs)} skills and all reference links")


def validate_readme() -> None:
    readme_path = REPO_ROOT / "README.md"
    raw = readme_path.read_text(encoding="utf-8")

    file_links = re.findall(r'(?:href="|\]\()(\./[^")]+)', raw)
    for rel in file_links:
        if not (REPO_ROOT / rel).exists():
            fail(f"Broken relative link in README.md: {rel}")

    headings: set[str] = set()
    for match in re.finditer(r"^##+\s+(.+)$", raw, flags=re.MULTILINE):
        slug = match.group(1).strip().lower()
        slug = re.sub(r"[^a-z0-9\s-]", "", slug)
        slug = re.sub(r"\s", "-", slug)
        headings.add(slug)

    anchors = re.findall(r'(?:href="|\]\()#([^")]+)', raw)
    for anchor in anchors:
        if anchor not in headings:
            fail(f"Broken anchor link in README.md: #{anchor}")

    print(f"OK: README.md valid ({len(file_links)} file links, {len(anchors)} anchors)")


def main() -> None:
    validate_plugin_json()
    validate_rules()
    validate_skills()
    validate_readme()
    print("All validations passed.")


if __name__ == "__main__":
    main()
