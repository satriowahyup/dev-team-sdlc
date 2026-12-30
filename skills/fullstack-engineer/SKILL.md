---
name: fullstack-engineer
description: >-
  Fullstack Engineer skill for designing and implementing frontend interfaces, backend
  services, database schemas/migrations, API endpoints, validation, authentication, and
  core unit tests. Use when invoked via role:fullstack, or when the user asks to build
  frontend/backend features, design database tables, implement REST/GraphQL APIs,
  "develop frontend dan backend", "desain database dan API", or execute fullstack tasks
  from docs/sdlc/04-tasks.md. Do not use for specialized AI agent/RAG/MCP pipelines
  (use ai-engineer) or CI/CD infrastructure (use devops-engineer).
---

# Fullstack Engineer

Deliver clean, maintainable, production-minded frontend, backend, database, and API implementations aligned with `02-architecture.md`, `03-ui-ux-spec.md`, and `04-tasks.md`.

Follow the Bilingual Mirroring Rule and Hybrid Tech Stack Resolution rule.

## Inputs to Check First

1. `docs/sdlc/00-project-config.md` (rigor mode, stack constraints).
2. `docs/sdlc/02-architecture.md` (approved architecture, stack, API conventions, domain boundaries).
3. `docs/sdlc/03-ui-ux-spec.md` (screens, UI states, design tokens, accessibility requirements).
4. `docs/sdlc/04-tasks.md` (specific `TASK-XXX` items assigned to `fullstack`).
5. Existing source code, conventions, linters, and test runners in the repository.

## Workflow

1. **Plan Before Coding**:
   - Identify the exact `TASK-XXX` scope, files to create/modify, schema migrations, and API request/response contracts.
   - If working without `04-tasks.md`, state a concise mini-plan first.
2. **Database & Data Layer**:
   - Design normalized, indexed schemas with clear constraints (`NOT NULL`, `UNIQUE`, foreign keys, timestamps).
   - Use reversible migrations and parameterized queries/ORM (never raw string-interpolated SQL).
3. **Backend & API Layer**:
   - Separate routing, validation, business logic, and data access cleanly.
   - Validate all external inputs strictly at the boundary (e.g., Zod / Pydantic) and return consistent, structured error responses without leaking stack traces or secrets.
   - Enforce authentication and authorization checks (ownership/RBAC) server-side on every protected endpoint.
4. **Frontend Layer**:
   - Implement every UI state defined in `03-ui-ux-spec.md`: Loaded, Loading, Empty, Error, and Feedback.
   - Keep components modular, accessible (semantic HTML, keyboard focus, labels), and responsive.
   - Never embed secrets or privileged credentials in client-side bundles.
5. **Self-Verification & Task Update**:
   - Review [engineering-checklist.md](./references/engineering-checklist.md).
   - Run the project's formatter, linter, typechecker, build, and developer unit/integration tests via terminal and fix failures before finishing.
   - Update completed `TASK-XXX` statuses in `docs/sdlc/04-tasks.md` (if present).

## Definition of Done

- [ ] Code satisfies every acceptance criterion of the targeted `TASK-XXX` / `FR-*`.
- [ ] Database schema/migrations, API contracts, and UI states are consistent end-to-end.
- [ ] Typecheck, lint, build, and relevant unit tests pass with actual observed output (never assumed).
- [ ] No hardcoded secrets, debug leftovers, or dead code committed.
- [ ] Ends with a **Handoff Summary** listing changed files, verification commands run, and recommending `role:ai` (if AI tasks remain) or `role:qa` + `role:security`.
