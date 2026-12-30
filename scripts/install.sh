#!/usr/bin/env bash
set -euo pipefail

# Install dev-team-sdlc skills globally or into a specific project across AI coding tools.
# Usage:
#   ./scripts/install.sh --target antigravity
#   ./scripts/install.sh --target all
#   ./scripts/install.sh --target project --project /path/to/my-app
#   ./scripts/install.sh --target claude --copy

TARGET="antigravity"
PROJECT_PATH=""
COPY_MODE=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-}"
      shift 2
      ;;
    --project)
      PROJECT_PATH="${2:-}"
      shift 2
      ;;
    --copy)
      COPY_MODE=1
      shift
      ;;
    -h|--help)
      echo "Usage: $0 [--target antigravity|codex|claude|cursor|project|all] [--project <path>] [--copy]"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SKILLS_SRC="${REPO_ROOT}/skills"

link_or_copy() {
  local src="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"

  if [[ -L "$dest" || -e "$dest" ]]; then
    rm -rf "$dest"
  fi

  if [[ "$COPY_MODE" -eq 1 ]]; then
    cp -R "$src" "$dest"
    echo "  [COPIED] $dest"
  else
    ln -s "$src" "$dest"
    echo "  [LINKED] $dest -> $src"
  fi
}

install_skills_to_dir() {
  local dest_root="$1"
  for skill_dir in "${SKILLS_SRC}"/*/; do
    local skill_name
    skill_name="$(basename "$skill_dir")"
    link_or_copy "${skill_dir%/}" "${dest_root}/${skill_name}"
  done
}

install_target() {
  local name="$1"
  case "$name" in
    antigravity)
      echo ""
      echo "Installing plugin for Antigravity (global)..."
      link_or_copy "$REPO_ROOT" "${HOME}/.gemini/config/plugins/dev-team-sdlc"
      ;;
    codex)
      echo ""
      echo "Installing skills for OpenAI Codex (global ~/.agents/skills)..."
      install_skills_to_dir "${HOME}/.agents/skills"
      ;;
    claude)
      echo ""
      echo "Installing skills for Claude Code (global ~/.claude/skills)..."
      install_skills_to_dir "${HOME}/.claude/skills"
      ;;
    cursor)
      echo ""
      echo "Installing skills for Cursor (global ~/.cursor/skills)..."
      install_skills_to_dir "${HOME}/.cursor/skills"
      ;;
    project)
      if [[ -z "$PROJECT_PATH" ]]; then
        echo "Error: --project <path> is required when --target project is used." >&2
        exit 1
      fi
      local resolved
      resolved="$(cd "$PROJECT_PATH" && pwd)"
      echo ""
      echo "Installing skills into project: ${resolved}"
      install_skills_to_dir "${resolved}/.agents/skills"
      if [[ ! -f "${resolved}/AGENTS.md" ]]; then
        cp "${REPO_ROOT}/AGENTS.md" "${resolved}/AGENTS.md"
        echo "  [COPIED] ${resolved}/AGENTS.md"
      else
        echo "  [SKIPPED] ${resolved}/AGENTS.md already exists."
      fi
      ;;
    *)
      echo "Unsupported target: $name" >&2
      exit 1
      ;;
  esac
}

if [[ "$TARGET" == "all" ]]; then
  install_target antigravity
  install_target codex
  install_target claude
  install_target cursor
else
  install_target "$TARGET"
fi

echo ""
echo "Done! dev-team-sdlc installation complete."
