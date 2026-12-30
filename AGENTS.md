# Dev Team SDLC — Shared Operating Protocol

> Cross-tool entry point for Codex, Cursor, Claude Code, Gemini CLI, and workspace mounts. Kept in sync with `rules/AGENTS.md`.

These rules govern the `dev-team-sdlc` skill suite (1 Orchestrator + 9 Engineering Roles). Follow them whenever any `dev-team-sdlc` skill or command is active in a project.

## 1. Bilingual Mirroring Rule (EN / ID)

- **Mirror the user's language**: If the user writes in Indonesian, respond and author SDLC artifacts (`docs/sdlc/*.md`) in natural, clear Indonesian. If the user writes in English, respond and author artifacts in English.
- **Keep standard engineering terms in English** even when writing in Indonesian (e.g., `PRD`, `ADR`, `API`, `RBAC`, `CI/CD`, `OWASP`, `DDoS`, `RAG`, `MCP`, `Acceptance Criteria`, `Definition of Done`, `Threat Model`).
- **Explicit override**: Honor `--lang id` / `lang:id` or `--lang en` / `lang:en` whenever specified by the user.

## 2. Shared Project Artifact Workspace

Store all SDLC handoff documents inside the target project's `docs/sdlc/` directory so every role can collaborate across sessions:

| File | Primary Owner | Consumed By |
| :--- | :--- | :--- |
| `docs/sdlc/00-project-config.md` | `sdlc-orchestrator` | All roles |
| `docs/sdlc/01-prd.md` | `product-manager` | Architect, UI/UX, Project Manager, QA |
| `docs/sdlc/02-architecture.md` | `system-architect` | Project Manager, Fullstack, AI, DevOps, Security |
| `docs/sdlc/adr/ADR-NNN-*.md` | `system-architect` | All engineering roles |
| `docs/sdlc/03-ui-ux-spec.md` | `ui-ux-engineer` | Project Manager, Fullstack, QA |
| `docs/sdlc/04-tasks.md` | `project-manager` | Fullstack, AI, QA, DevOps, Security |
| `docs/sdlc/05-ai-spec.md` | `ai-engineer` | Fullstack, QA, Security, DevOps |
| `docs/sdlc/06-qa-report.md` | `qa-engineer` | Project Manager, Fullstack, AI, DevOps |
| `docs/sdlc/07-devops-release.md` | `devops-engineer` | Architect, Security, QA |
| `docs/sdlc/08-security-review.md` | `cybersecurity-engineer` | Architect, Fullstack, AI, DevOps, QA |

## 3. Standard End-to-End Flow

```text
Phase 0: Init          -> sdlc-orchestrator (00-project-config.md)
Phase 1: Discovery     -> product-manager (01-prd.md)
Phase 2: Design        -> system-architect (02-architecture.md) + ui-ux-engineer (03-ui-ux-spec.md)
                          [Shift-Left Review: cybersecurity-engineer & devops-engineer in Design Mode]
Phase 3: Planning      -> project-manager (04-tasks.md — technical specs & dependency graph)
Phase 4: Build         -> fullstack-engineer + ai-engineer (code, DB, API, MCP/Agent/RAG)
Phase 5: Verify        -> qa-engineer (06-qa-report.md) + cybersecurity-engineer (08-security-review.md)
Phase 6: Deliver       -> devops-engineer (07-devops-release.md, CI/CD, deployment)
```

## 4. Scalable Rigor (`mvp` vs `prod`)

Read the project's rigor mode from `docs/sdlc/00-project-config.md` (default to `mvp` for personal prototypes if unspecified, and confirm with the user):

- **`mvp` mode**: Keep documents concise, favor monoliths/managed services, cover critical OWASP basics, unit + core smoke tests, and simple CI/CD. Avoid premature enterprise ceremony.
- **`prod` mode**: Full architecture diagrams, ADRs for key trade-offs, comprehensive test pyramid (unit, integration, E2E, reliability), full threat model, DDoS resiliency design, ISO 27001 Annex A control mapping, observability, and staged CI/CD with rollback plan.

## 5. Hybrid Tech Stack Resolution

Follow this strict precedence order when selecting technologies:

1. **Existing codebase**: Inspect the current workspace first; never replace an existing stack unless explicitly requested.
2. **Explicit user prompt or `docs/sdlc/00-project-config.md`**: Always honor explicit stack choices.
3. **Personal default profile**: For greenfield projects with no stack specified, consult `references/default-stack.md` in this skill suite, propose the fit, and confirm briefly before locking it in `02-architecture.md`.

## 6. Unified Cross-Tool Command Directives

Recognize these prompt directives across any AI tool (Antigravity, Codex, Claude Code, Cursor, Gemini CLI, ChatGPT):

- `sdlc init <project> [--mode mvp|prod] [--lang id|en]` → Activate `sdlc-orchestrator`
- `sdlc status` / `sdlc next` → Activate `sdlc-orchestrator`
- `sdlc review --roles <r1,r2,...>` → Run multi-role review sequentially or in parallel
- `role:pm` → `product-manager`
- `role:architect` → `system-architect`
- `role:uiux` → `ui-ux-engineer`
- `role:projm` → `project-manager`
- `role:fullstack` → `fullstack-engineer`
- `role:ai` → `ai-engineer`
- `role:qa` → `qa-engineer`
- `role:devops` → `devops-engineer`
- `role:security` → `cybersecurity-engineer`

## 7. Handoff & Evidence Discipline

- Never fabricate test results, security scan outputs, or file paths. State clearly what was executed vs. what remains a manual recommendation.
- Every artifact must end with a **Handoff Summary** listing: completed items, open decisions/blockers, and the recommended next role command.
- Keep work scoped to the active role unless the user explicitly asks to execute multiple phases in one go.
