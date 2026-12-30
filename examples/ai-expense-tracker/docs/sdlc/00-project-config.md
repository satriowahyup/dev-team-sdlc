# Project Configuration — AI Expense Tracker

- **Project Name**: `ai-expense-tracker`
- **Rigor Mode**: `mvp`
- **Preferred Language**: `en`
- **Codebase Type**: `greenfield`
- **Tech Stack Override**: Use `references/default-stack.md` (Next.js App Router + PostgreSQL/Prisma + structured LLM API)
- **Last Updated**: `2026-12-30`

## Active Roles & Phase Tracker

| Phase | Role | Artifact | Status |
| :--- | :--- | :--- | :--- |
| 1. Discovery | `product-manager` | `docs/sdlc/01-prd.md` | `Approved` |
| 2. Design | `system-architect` | `docs/sdlc/02-architecture.md` | `Approved` |
| 2. Design | `ui-ux-engineer` | `docs/sdlc/03-ui-ux-spec.md` | `Skipped (Minimal MVP UI)` |
| 2. Design (Shift-Left) | `cybersecurity-engineer` | `docs/sdlc/08-security-review.md` | `Approved (Design)` |
| 3. Planning | `project-manager` | `docs/sdlc/04-tasks.md` | `Active` |
| 4. Build | `fullstack-engineer` | Source code | `Ready` |
| 4. Build | `ai-engineer` | `docs/sdlc/05-ai-spec.md` + AI extraction | `Ready` |
| 5. Verify | `qa-engineer` | `docs/sdlc/06-qa-report.md` | `Pending` |
| 6. Deliver | `devops-engineer` | `docs/sdlc/07-devops-release.md` | `Pending` |

## Constraints & Non-Negotiables

- **Timeline / Budget**: Solo personal MVP; keep monthly cloud & LLM spend under $15/month.
- **Compliance / Security Needs**: OWASP Top 10 + LLM prompt-injection & token-cap guardrails.
- **Target Deployment**: Vercel (app) + managed PostgreSQL (Supabase/Neon).
