# Technical Task Breakdown — AI Expense Tracker

- **Status**: `Active`
- **Rigor Mode**: `mvp`
- **Owner**: Project Manager (`role:projm`)
- **Inputs**: `01-prd.md`, `02-architecture.md`, `08-security-review.md`
- **Last Updated**: `2026-12-30`

## 1. Task Board Summary
| Task ID | Milestone | Title | Owner Role | Depends On | Priority | Status |
| :--- | :--- | :--- | :--- | :--- | :---: | :--- |
| `TASK-001` | M1 | Next.js scaffold, Tailwind, Zod, `.env.example` & CI lint | `devops` / `fullstack` | — | P0 | `Todo` |
| `TASK-002` | M1 | Prisma schema (`users`, `expenses` with `BIGINT` minor units) & migration | `fullstack` | `TASK-001` | P0 | `Todo` |
| `TASK-003` | M2 | Auth + Expense CRUD APIs with strict anti-IDOR ownership checks | `fullstack` | `TASK-002` | P0 | `Todo` |
| `TASK-004` | M2 | `ExpenseExtractor` AI service, rate limiter, Zod guardrails & golden evals | `ai` | `TASK-001` | P0 | `Todo` |
| `TASK-005` | M2 | Dashboard UI (all 5 UI states), monthly summary & safe CSV export | `fullstack` | `TASK-003`, `TASK-004` | P0 | `Todo` |
| `TASK-006` | M3 | Functional + reliability test suite (unit, API IDOR test, LLM fallback test) | `qa` | `TASK-005` | P0 | `Todo` |
| `TASK-007` | M3 | Post-build security audit & production deploy pipeline | `security` / `devops` | `TASK-006` | P0 | `Todo` |

## 2. Selected Detailed Specifications

### `TASK-004`: `ExpenseExtractor` AI Service & Guardrails
- **Owner Role**: `role:ai`
- **Traces To**: `FR-01`, `NFR-01`, `NFR-03`, Security Threat Model (Prompt Injection + Cost Exhaustion)
- **Depends On**: `TASK-001`
- **Technical Specification**:
  - Implement `POST /api/expenses/parse` accepting `{ text: string }` (max 300 chars).
  - Enforce rate limit (30 req/min, 200 req/day per user) before calling external LLM API.
  - Validate LLM response via Zod (`amountMinor`, `currency`, `category`, `merchant`, `occurredAt`, `confidence`); set 8s timeout returning structured `FALLBACK_MANUAL` error on timeout.
  - Add 12-case golden eval script (5 IDR/USD happy paths, 3 ambiguous inputs, 2 non-expense refusals, 2 prompt-injection attempts).
- **Definition of Done**:
  - [ ] Eval suite passes ≥ 90% on happy paths and 100% on prompt-injection/refusal cases.
  - [ ] Unit test verifies graceful fallback when LLM times out.

## 3. Requirement Traceability Matrix
| PRD Req | Covered By Tasks | Verified By |
| :--- | :--- | :--- |
| `FR-01` | `TASK-004`, `TASK-005` | `TASK-006` (`role:qa`) |
| `FR-02` | `TASK-002`, `TASK-003`, `TASK-005` | `TASK-006` (`role:qa`) + `TASK-007` (`role:security`) |
| `FR-03` | `TASK-002`, `TASK-003`, `TASK-005` | `TASK-006` (`role:qa`) |
| `FR-04` | `TASK-005` | `TASK-006` (`role:qa`) + `TASK-007` (`role:security`) |

## 4. Handoff Summary
- **Completed**: Full dependency-ordered backlog integrating Shift-Left security mitigations.
- **Ready to Start Now (Unblocked)**: `TASK-001` (`role:fullstack` / `role:devops`).
- **Recommended Next Step**: Run `role:fullstack Implement TASK-001 and TASK-002`.
