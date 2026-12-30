# System Architecture — <Project Name>

- **Status**: `Draft` | `Approved`
- **Rigor Mode**: `mvp` | `prod`
- **Owner**: System Architect (`role:architect`)
- **Based On**: `docs/sdlc/01-prd.md`
- **Last Updated**: `<YYYY-MM-DD>`

## 1. Architecture Overview & Principles
- Architectural style (e.g., Modular Monolith, Event-Driven, Agentic Service) and why it fits the rigor mode.

## 2. System Context & Component Diagram
```mermaid
flowchart LR
    User["User / Client"] --> Edge["Edge / WAF / CDN"]
    Edge --> App["Application Core"]
    App --> DB[("Primary Database")]
```

## 3. Tech Stack & Tooling Selection
| Layer | Technology | Rationale | Alternatives Considered |
| :--- | :--- | :--- | :--- |
| Frontend | ... | ... | ... |
| Backend | ... | ... | ... |
| Database / Storage | ... | ... | ... |
| AI / Automation *(if any)* | ... | ... | ... |
| Infrastructure & CI/CD | ... | ... | ... |

## 4. Core Data Flows & Key Sequences
```mermaid
sequenceDiagram
    participant U as User
    participant API as Backend API
    participant DB as Database
    U->>API: Request
    API->>DB: Query / Persist
    DB-->>API: Result
    API-->>U: Response
```

## 5. Data Architecture & Domain Boundaries
- Core entities, ownership boundaries, caching/indexing strategy, and data retention expectations.

## 6. Interface & Integration Contracts
- API conventions (versioning, error envelope, pagination, idempotency).
- External APIs, webhooks, or MCP tool boundaries.

## 7. Security, Reliability & Infrastructure Topology
- Trust boundaries, authentication/authorization architecture, rate limiting, and failure modes.
- Environments (`local`, `staging`, `prod`), observability pillars, and cost profile.

## 8. Key Architecture Decisions (ADRs)
- Link to `docs/sdlc/adr/ADR-001-*.md` (or summarize key trade-offs in `mvp` mode).

## 9. Handoff Summary
- **Completed**: Architecture, tech stack, and system boundaries defined.
- **Open Risks / Dependencies**: ...
- **Recommended Next Step**: Complete `role:uiux` (if UI exists), optional Shift-Left `role:security --phase design`, then run `role:projm` to generate technical tasks.
