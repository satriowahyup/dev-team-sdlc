# Product Requirements Document (PRD) — AI Expense Tracker

- **Status**: `Approved`
- **Rigor Mode**: `mvp`
- **Owner**: Product Manager (`role:pm`)
- **Last Updated**: `2026-12-30`

## 1. Executive Summary & Problem Statement
- **Problem**: Manual expense logging in spreadsheets takes too many clicks, causing users to abandon budgeting after a few days.
- **Goal**: Let users log expenses in under 5 seconds via natural language or receipt photo, with automatic categorization and monthly budget summaries.
- **Success Metrics**: ≥ 90% accurate category & amount extraction on test entries; < 3s p95 log confirmation.

## 2. Target Users & Personas
| Persona | Description | Primary Goal | Key Pain Point |
| :--- | :--- | :--- | :--- |
| Solo Professional | Tracks personal daily expenses in IDR/USD | Log spending effortlessly and see monthly totals | Filling multi-field forms on every coffee purchase |

## 3. Scope Boundaries
### In Scope
- Email/OAuth authentication with strict per-user data isolation.
- Natural-language expense entry (e.g., `"grab food 68k yesterday"`) parsed into structured fields (`amount`, `currency`, `category`, `merchant`, `date`).
- Editable expense list with manual correction before/after save.
- Monthly spending dashboard by category + CSV export.

### Out of Scope (Non-Goals)
- Direct bank account scraping / Open Banking sync.
- Multi-user shared household budgets or split bills.
- Automated tax filing or investment portfolio tracking.

## 4. Functional Requirements
| ID | Priority | User Story / Requirement | Acceptance Criteria (Testable) |
| :--- | :--- | :--- | :--- |
| `FR-01` | Must | As a user, I can type a free-text expense and get a parsed structured draft. | - Given `"coffee 45k"`, When submitted, Then system returns `{amount: 45000, currency: "IDR", category: "Food & Drink"}` with one-click Confirm/Edit. |
| `FR-02` | Must | As a user, I can edit or delete any of my saved expenses. | - Given an existing expense owned by User A, When User A edits amount and saves, Then dashboard totals update immediately; User B receives `403/404`. |
| `FR-03` | Must | As a user, I can view monthly spending totals grouped by category. | - Given expenses across 2 months, When filtering by `2026-12`, Then only December expenses are summed per category. |
| `FR-04` | Should | As a user, I can export filtered expenses to CSV. | - Given filtered expenses, When clicking Export CSV, Then downloaded CSV properly escapes formula-injection characters (`=`, `+`, `-`, `@`). |

## 5. Non-Functional Requirements (NFR)
- **Performance (`NFR-01`)**: Standard CRUD APIs < 300ms p95; AI extraction < 3s p95 with graceful fallback to manual form on LLM timeout.
- **Security & Privacy (`NFR-02`)**: Strict row/owner isolation per user; zero secrets in client bundles; rate limit AI endpoint to prevent cost exhaustion.
- **AI Quality (`NFR-03`)**: Structured JSON schema validation with zero silent hallucinations—ambiguous amounts must ask for confirmation.

## 6. Handoff Summary
- **Completed**: Scope boundaries, `FR-01`–`FR-04`, and `NFR-01`–`NFR-03` locked with testable acceptance criteria.
- **Open Decisions**: Default currency preference (`IDR` vs `USD`) stored in user settings.
- **Recommended Next Step**: Run `role:architect` to lock the system topology and data model.
