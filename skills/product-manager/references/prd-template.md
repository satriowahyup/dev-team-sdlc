# Product Requirements Document (PRD) — <Project / Feature Name>

- **Status**: `Draft` | `Approved`
- **Rigor Mode**: `mvp` | `prod`
- **Owner**: Product Manager (`role:pm`)
- **Last Updated**: `<YYYY-MM-DD>`

## 1. Executive Summary & Problem Statement
- **Problem**: What pain point or opportunity are we solving?
- **Goal**: What outcome defines success?
- **Success Metrics**: Concrete KPIs or verifiable outcomes.

## 2. Target Users & Personas
| Persona | Description | Primary Goal | Key Pain Point |
| :--- | :--- | :--- | :--- |
| `<User Type>` | `<Role/context>` | `<What they want>` | `<Current friction>` |

## 3. Scope Boundaries
### In Scope
- ...

### Out of Scope (Non-Goals)
- ...

## 4. Functional Requirements
| ID | Priority | User Story / Requirement | Acceptance Criteria (Testable) |
| :--- | :--- | :--- | :--- |
| `FR-01` | Must | As a `<user>`, I want `<capability>` so that `<benefit>`. | - Given ..., When ..., Then ... |
| `FR-02` | Must | ... | ... |

## 5. Non-Functional Requirements (NFR)
- **Performance & Scale**: `<e.g., p95 < 500ms, expected concurrent users>`
- **Security & Privacy**: `<e.g., user data isolation, PII handling, ISO 27001 / GDPR needs>`
- **Reliability & Availability**: `<e.g., graceful degradation, backup expectations>`
- **AI / Automation Expectations** *(if applicable)*: `<e.g., citation requirement, human-in-the-loop, max cost per request>`

## 6. Assumptions, Risks & Open Questions
- **Assumptions**: ...
- **Open Questions**: ...

## 7. Handoff Summary
- **Completed**: Requirements & testable acceptance criteria locked in `docs/sdlc/01-prd.md`.
- **Open Decisions**: ...
- **Recommended Next Step**: Run `role:architect` (system architecture) and `role:uiux` (user flows & UX spec).
