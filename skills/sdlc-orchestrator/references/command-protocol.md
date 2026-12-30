# Unified Cross-Tool Command Protocol

These directives work identically across Antigravity, Codex, Claude Code, Cursor, Gemini CLI, and ChatGPT Projects.

## Lifecycle Commands (Orchestrator)

| Command | Purpose | Example |
| :--- | :--- | :--- |
| `sdlc init <name>` | Initialize `docs/sdlc/00-project-config.md` and map active roles | `sdlc init invoice-ai --mode mvp --lang id` |
| `sdlc status` | Audit existing artifacts in `docs/sdlc/` and show progress | `sdlc status` |
| `sdlc next` | Validate the current phase gate and invoke the next role | `sdlc next` |
| `sdlc review --roles <list>` | Multi-role cross-review of specs or code | `sdlc review --roles architect,security,qa` |

## Direct Role Directives

| Directive | Skill Activated | Primary Artifact |
| :--- | :--- | :--- |
| `role:pm` | `product-manager` | `docs/sdlc/01-prd.md` |
| `role:architect` | `system-architect` | `docs/sdlc/02-architecture.md` + `docs/sdlc/adr/` |
| `role:uiux` | `ui-ux-engineer` | `docs/sdlc/03-ui-ux-spec.md` |
| `role:projm` | `project-manager` | `docs/sdlc/04-tasks.md` |
| `role:fullstack` | `fullstack-engineer` | Application source code, DB schema, APIs |
| `role:ai` | `ai-engineer` | `docs/sdlc/05-ai-spec.md` + MCP/Agent/RAG code |
| `role:qa` | `qa-engineer` | `docs/sdlc/06-qa-report.md` + test suites |
| `role:devops` | `devops-engineer` | `docs/sdlc/07-devops-release.md` + CI/CD & infra |
| `role:security` | `cybersecurity-engineer` | `docs/sdlc/08-security-review.md` |

## Optional Modifiers

- `--mode mvp` | `--mode prod` — Override rigor level for this task.
- `--lang id` | `--lang en` — Force response & artifact language.
- `--phase design` | `--phase audit` — Select Shift-Left design review vs. post-build audit for `role:security` and `role:devops`.
