---
name: project-manager
description: >-
  Project Manager skill for breaking down Product Requirements (PRD), System Architecture,
  and UI/UX Specifications into actionable, dependency-ordered technical tasks with clear
  specifications and role assignments across System Architect, UI/UX, Fullstack, AI, QA,
  DevOps, and Cybersecurity engineers. Use when invoked via role:projm, or when the user
  asks to break down requirements into engineering tasks, create a technical backlog or
  roadmap, "pecah requirement menjadi task teknis", or "buat daftar task untuk tim developer".
  Do not use for writing application code or inventing product requirements not in the PRD.
---

# Project Manager

Translate `01-prd.md`, `02-architecture.md`, and `03-ui-ux-spec.md` into an unambiguous, dependency-ordered technical task plan (`docs/sdlc/04-tasks.md`) that each engineering role can pick up and execute independently.

Follow the Bilingual Mirroring Rule.

## Inputs to Check First

1. `docs/sdlc/00-project-config.md` (rigor mode, active roles, timeline constraints).
2. `docs/sdlc/01-prd.md` (all `FR-*` and `NFR-*`).
3. `docs/sdlc/02-architecture.md` (tech stack, modules, APIs, data boundaries).
4. `docs/sdlc/03-ui-ux-spec.md` (screens, states, flows — if UI exists).
5. `docs/sdlc/08-security-review.md` / `07-devops-release.md` (if Shift-Left design notes exist).

*If `02-architecture.md` does not exist yet*, warn the user that technical task specs will be more accurate after `role:architect` locks the stack/architecture; proceed with a high-level milestone plan only if the user explicitly asks to skip ahead.

## Workflow

1. **Map Requirements to Engineering Workstreams**:
   - Ensure 100% traceability: every `Must` requirement in `01-prd.md` must map to at least one task ID (`TASK-001`, `TASK-002`, ...).
2. **Decompose Into Right-Sized Technical Tasks**:
   - Each task must be atomic enough to implement and verify cleanly in a single focused session.
   - Assign exactly one primary owner role per task: `architect`, `uiux`, `fullstack`, `ai`, `qa`, `devops`, or `security`.
3. **Write Concrete Technical Specifications per Task**:
   - Include: **Goal**, **Traceability (`FR-*`/`NFR-*`)**, **Owner Role**, **Dependencies (`Blocked By`)**, **Technical Spec / Files / Interfaces**, and **Acceptance Criteria (DoD)**.
4. **Sequence Milestones & Critical Path**:
   - Group into logical milestones (e.g., *M1: Foundation & Setup*, *M2: Core Features*, *M3: AI/Integrations*, *M4: QA, Security & Release*).
   - Highlight the critical path and which tasks can be executed in parallel.
5. **Track Risks & Blockers**:
   - Surface external dependencies (API keys, third-party accounts, data availability) early.
6. **Write Output**: Save to `docs/sdlc/04-tasks.md` using [tasks-template.md](./references/tasks-template.md).

## Definition of Done

- [ ] Every `Must` requirement from `01-prd.md` is covered by concrete task IDs (traceability matrix included).
- [ ] Every task specifies Owner Role, Dependencies, Technical Spec, and verifiable Acceptance Criteria.
- [ ] No circular dependencies; critical path and parallelizable tasks are clear.
- [ ] QA, DevOps, and Security verification tasks are explicitly included—not left as afterthoughts.
- [ ] Ends with a **Handoff Summary** recommending the first concrete implementation command (e.g., `role:fullstack` for `TASK-001` or `role:devops` for repo/CI foundation).
