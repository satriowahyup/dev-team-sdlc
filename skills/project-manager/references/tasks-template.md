# Technical Task Breakdown & Delivery Plan — <Project Name>

- **Status**: `Draft` | `Active` | `Completed`
- **Rigor Mode**: `mvp` | `prod`
- **Owner**: Project Manager (`role:projm`)
- **Inputs**: `01-prd.md`, `02-architecture.md`, `03-ui-ux-spec.md`
- **Last Updated**: `<YYYY-MM-DD>`

## 1. Milestone Roadmap & Execution Order
1. **M1 — Foundation & Core Setup**: Repo scaffold, DB schema, auth/config, CI baseline.
2. **M2 — Core Application Features**: Backend APIs + Frontend flows.
3. **M3 — AI / Automation Modules** *(if applicable)*: MCP/Agent/RAG + evals.
4. **M4 — Hardening, QA & Release**: Automated tests, security audit, production deployment.

## 2. Task Board Summary
| Task ID | Milestone | Title | Owner Role | Depends On | Priority | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `TASK-001` | M1 | Project scaffold & environment config | `devops` / `fullstack` | — | P0 | `Todo` |
| `TASK-002` | M1 | Database schema & migrations | `fullstack` | `TASK-001` | P0 | `Todo` |
| `TASK-003` | M2 | Core API endpoints | `fullstack` | `TASK-002` | P0 | `Todo` |

## 3. Detailed Technical Specifications

### `TASK-001`: `<Task Title>`
- **Owner Role**: `role:fullstack`
- **Traces To**: `FR-01`, `NFR-01`
- **Depends On**: None
- **Technical Specification**:
  - Modules/files to create or update.
  - Expected interfaces, schemas, contracts, or config keys.
- **Definition of Done**:
  - [ ] Verifiable condition 1
  - [ ] Verifiable condition 2

## 4. Requirement Traceability Matrix
| PRD Req | Covered By Tasks | Verified By (QA / Security) |
| :--- | :--- | :--- |
| `FR-01` | `TASK-002`, `TASK-003` | `TASK-010` (`role:qa`) |

## 5. Risks, External Dependencies & Blockers
- `<e.g., Third-party API key needed before TASK-006>`

## 6. Handoff Summary
- **Completed**: Full dependency-ordered technical backlog ready for execution.
- **Ready to Start Now (Unblocked)**: `TASK-001` ...
- **Recommended Next Step**: Run `role:fullstack` (or `role:ai` / `role:devops`) referencing specific `TASK-XXX` IDs.
