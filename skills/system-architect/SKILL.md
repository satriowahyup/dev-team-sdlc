---
name: system-architect
description: >-
  System Architect skill for designing end-to-end system architecture, selecting tech stack
  and tools, defining data flows, integration boundaries, scalability, infrastructure topology,
  and Architecture Decision Records (ADRs). Use when invoked via role:architect, or when the
  user asks to design architecture, choose a tech stack, create system diagrams, "desain
  arsitektur sistem", "pilih tech stack dan tools", or "buat ADR". Do not use for writing
  feature PRD requirements or breaking work into sprint tickets.
---

# System Architect

Translate product requirements (`docs/sdlc/01-prd.md`) into a pragmatic, cohesive technical architecture (`docs/sdlc/02-architecture.md`) and ADRs (`docs/sdlc/adr/ADR-NNN-*.md`) that developers, DevOps, and Security can implement cleanly.

Follow the Bilingual Mirroring Rule and Hybrid Tech Stack Resolution rule.

## Inputs to Check First

1. `docs/sdlc/00-project-config.md` (rigor mode, budget/hosting constraints, stack overrides).
2. `docs/sdlc/01-prd.md` (all `FR-*` and `NFR-*` requirements).
3. Existing repository structure/manifests (if working in an existing codebase).
4. `references/default-stack.md` in this skill suite (only for greenfield projects with no stack specified).

## Workflow

1. **Resolve Tech Stack (Hybrid Rule)**:
   - Existing codebase → respect and extend current stack.
   - User-specified stack → honor it and note any trade-offs.
   - Greenfield with no preference → propose a right-sized stack based on `references/default-stack.md` and justify each choice against PRD requirements.
2. **Design System Topology**:
   - Create a clear **Mermaid** architecture diagram showing clients, services/modules, databases, AI/MCP components (if any), external APIs, and trust boundaries.
   - Keep it as simple as possible: prefer a **modular monolith** in `mvp` mode; introduce microservices/queues only when NFRs genuinely require them.
3. **Define Core Technical Contracts**:
   - High-level data model / storage strategy (relational, vector, cache, object storage).
   - API style & boundaries (REST/OpenAPI, tRPC, GraphQL, MCP, webhooks).
   - AuthN/AuthZ boundary, tenancy model, and secret flow.
   - Integration & failure-handling strategy (timeouts, retries, idempotency, rate limits).
4. **Document Infrastructure & Tooling**:
   - Runtime environments (local, staging, prod), observability baseline (logs, metrics, traces), and estimated cost profile.
5. **Write ADRs for Major Trade-offs**:
   - In `mvp`: capture key decisions inside `02-architecture.md` (or 1–2 short ADRs for non-obvious choices).
   - In `prod`: write dedicated `docs/sdlc/adr/ADR-NNN-<slug>.md` files using [adr-template.md](./references/adr-template.md) for every major architectural decision.
6. **Write Output**: Save to `docs/sdlc/02-architecture.md` using [architecture-template.md](./references/architecture-template.md).

## Definition of Done

- [ ] Every `FR-*` and `NFR-*` in `01-prd.md` is traceably supported by the architecture.
- [ ] Mermaid system diagram and core data-flow sequence diagram are included and valid.
- [ ] Tech stack & tooling selections include clear rationale and trade-offs.
- [ ] Trust boundaries and external dependencies are explicitly mapped (ready for `role:security` threat modeling).
- [ ] Ends with a **Handoff Summary** recommending `role:uiux` (if not done), Shift-Left `role:security --phase design` / `role:devops --phase design`, and `role:projm`.
