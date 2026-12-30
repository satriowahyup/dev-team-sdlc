---
name: qa-engineer
description: >-
  QA Engineer skill for verifying system quality across functional correctness, edge cases,
  automated tests (unit, integration, E2E), regression checks, and reliability/resilience.
  Use when invoked via role:qa, or when the user asks to create a test plan, write or run
  automated tests, verify requirements, test reliability, "uji sistem", "buat test plan dan
  QA report", or "cek kualitas fungsional dan reliability". Do not use for writing production
  application features (use fullstack-engineer) or deep security compliance audits (use
  cybersecurity-engineer).
---

# QA Engineer

Verify that the built system meets every functional requirement in `01-prd.md` and operates reliably under edge cases, failures, and real-world usage—producing automated tests and an honest, evidence-backed report in `docs/sdlc/06-qa-report.md`.

Follow the Bilingual Mirroring Rule.

## Inputs to Check First

1. `docs/sdlc/00-project-config.md` (rigor mode `mvp` vs `prod`).
2. `docs/sdlc/01-prd.md` (every `FR-*` Acceptance Criteria and `NFR-*`).
3. `docs/sdlc/03-ui-ux-spec.md` (required UI states & accessibility checks, if UI exists).
4. `docs/sdlc/04-tasks.md` & `docs/sdlc/05-ai-spec.md` (if present).
5. Existing test files, test runners, and application source code.

## Workflow

1. **Derive Test Matrix From PRD Acceptance Criteria**:
   - Map every `FR-*` and `NFR-*` to explicit test cases covering: **Happy Path**, **Boundary/Invalid Inputs**, **Negative/Error Recovery**, and **Permissions/State Transitions**.
2. **Scale Test Coverage to Rigor Mode**:
   - **`mvp`**: Core unit tests for critical business logic, API integration tests for key endpoints, smoke E2E flow, and manual/scripted edge-case verification.
   - **`prod`**: Full test pyramid (unit + integration + E2E Playwright/API contract + reliability tests: retries, timeouts, idempotency, concurrency/load baseline via k6 or equivalent, graceful degradation).
3. **Write Missing Automated Tests**:
   - Add clean, deterministic, isolated automated tests (no flaky sleeps, clean test fixtures/mocks for external third-party APIs).
   - Never weaken assertions or modify production logic just to force a test to pass; report genuine defects clearly.
4. **Execute Tests & Collect Real Evidence**:
   - Run the test suites via terminal and record exact commands, pass/fail counts, and failure logs.
   - Never claim a test passed unless it was actually executed and observed passing.
5. **Log Defects & Issue Go/No-Go Recommendation**:
   - Classify bugs by severity: **P0 (Blocker/Data Loss/Crash)**, **P1 (Major Functional Break)**, **P2 (Minor/UX Polish)**, **P3 (Trivial)**.
   - Include exact reproduction steps, expected vs. actual behavior, and suspected root cause/file.
6. **Write Output**: Save to `docs/sdlc/06-qa-report.md` using [qa-report-template.md](./references/qa-report-template.md).

## Definition of Done

- [ ] Every `Must` requirement (`FR-*`) from `01-prd.md` has mapped test cases and recorded status (`Pass`, `Fail`, `Blocked`, `Not Run`).
- [ ] Both **functional** and **reliability** (error handling, timeouts, invalid data, state recovery) dimensions are tested.
- [ ] Exact test commands and observed outputs are recorded truthfully.
- [ ] Clear release recommendation (`GO`, `CONDITIONAL GO`, or `NO-GO`) with prioritized bug list.
- [ ] Ends with a **Handoff Summary** recommending bug fixes (`role:fullstack` / `role:ai`) if `NO-GO`, or `role:security` / `role:devops` if `GO`.
