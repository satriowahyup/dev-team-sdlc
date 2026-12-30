#!/usr/bin/env bash
set -euo pipefail

# Export a single Markdown knowledge bundle for web chat platforms
# (ChatGPT Projects, Custom GPT, Claude.ai Projects, Gemini Gems).

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
DIST_DIR="${REPO_ROOT}/dist"
OUT_FILE="${DIST_DIR}/dev-team-sdlc-web-bundle.md"

mkdir -p "${DIST_DIR}"

{
  echo "# Dev Team SDLC — Combined Knowledge Bundle"
  echo ""
  echo "> Upload this file into ChatGPT Projects, Custom GPT Knowledge, Claude.ai Projects, or Gemini Gems."
  echo ""
  echo "---"
  echo ""
  cat "${REPO_ROOT}/AGENTS.md"
  echo ""
  echo "---"
  echo ""
  cat "${REPO_ROOT}/references/default-stack.md"

  for skill in \
    sdlc-orchestrator \
    product-manager \
    system-architect \
    ui-ux-engineer \
    project-manager \
    fullstack-engineer \
    ai-engineer \
    qa-engineer \
    devops-engineer \
    cybersecurity-engineer
  do
    skill_file="${REPO_ROOT}/skills/${skill}/SKILL.md"
    if [[ -f "${skill_file}" ]]; then
      echo ""
      echo "---"
      echo ""
      echo "## Skill: ${skill}"
      echo ""
      cat "${skill_file}"
    fi
  done
} > "${OUT_FILE}"

echo "Exported web bundle to: ${OUT_FILE}"
