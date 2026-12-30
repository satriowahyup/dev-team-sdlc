# System Architecture — AI Expense Tracker

- **Status**: `Approved`
- **Rigor Mode**: `mvp`
- **Owner**: System Architect (`role:architect`)
- **Based On**: `docs/sdlc/01-prd.md`
- **Last Updated**: `2026-12-30`

## 1. Architecture Overview & Principles
- **Style**: Modular Monolith (Next.js App Router) backed by managed PostgreSQL. Chosen for zero microservice overhead, single deployment unit, and sub-$15/month MVP hosting cost.
- **AI Boundary**: Isolated server-side `ExpenseExtractor` service using strict Zod schema validation and bounded timeout (8s) with manual-form fallback (`NFR-01`, `NFR-03`).

## 2. System Context & Component Diagram
```mermaid
flowchart LR
    User["User Browser"] --> Edge["Edge CDN + Rate Limit"]
    Edge --> Web["Next.js App Router (UI + API Routes)"]
    Web --> Auth["Auth Middleware (Session / JWT)"]
    Web --> DB[("PostgreSQL + Prisma")]
    Web --> AI["ExpenseExtractor Service"]
    AI --> LLM["External LLM API (Structured JSON)"]
```

## 3. Tech Stack & Tooling Selection
| Layer | Technology | Rationale | Alternatives Considered |
| :--- | :--- | :--- | :--- |
| Frontend & BFF | Next.js (App Router) + TypeScript + Tailwind | Single codebase, strong typing, fast MVP iteration | Separate Vite + FastAPI |
| Database & ORM | PostgreSQL (Neon/Supabase) + Prisma | Strong relational aggregations (`FR-03`), safe parameterized queries | SQLite (harder serverless scaling) |
| Validation | Zod | Shared schemas across API routes and LLM output parsing | Manual checks |
| AI Extraction | Official LLM SDK with JSON Schema output | Deterministic structured fields, low latency/cost | Full autonomous agent (overkill for MVP) |
| CI/CD & Hosting | GitHub Actions + Vercel | Zero-config HTTPS, preview deploys, automated lint/test gates | Self-hosted VPS |

## 4. Core Data Flow (Natural-Language Expense Parse)
```mermaid
sequenceDiagram
    participant U as User
    participant API as POST /api/expenses/parse
    participant RL as Rate Limiter
    participant LLM as LLM Structured API
    U->>API: { text: "coffee 45k" }
    API->>RL: Check user quota (30 req/min)
    RL-->>API: Allowed
    API->>LLM: Extract JSON schema (timeout 8s)
    LLM-->>API: Structured candidate
    API->>API: Validate with Zod schema
    API-->>U: Draft preview (user confirms before DB insert)
```

## 5. Data Model Summary
- `users (id, email, default_currency, created_at)`
- `expenses (id, user_id FK, amount_minor BIGINT, currency, category, merchant, occurred_at, raw_input, created_at)`
  - Composite index on `(user_id, occurred_at DESC)` for fast monthly summaries (`FR-03`).
  - Store monetary amounts as integer minor units (`BIGINT`) to eliminate floating-point rounding bugs.

## 6. Key Trade-offs (Inline MVP ADRs)
- **Human-in-the-loop Confirm**: `/api/expenses/parse` returns a draft instead of writing directly to PostgreSQL, preventing hallucinated entries from polluting financial totals.
- **No Vector DB**: Monthly summaries are exact SQL aggregations (`GROUP BY category`), avoiding unnecessary RAG complexity in v1.

## 7. Handoff Summary
- **Completed**: Modular monolith topology, Prisma schema design, and bounded AI extraction contract locked.
- **Recommended Next Step**: Run `role:security --phase design` for Shift-Left threat modeling, then `role:projm` to build `docs/sdlc/04-tasks.md`.
