# Personal Default Tech Stack Profile (Hybrid Mode)

> Edit this file anytime to update your personal default preferences across all greenfield projects.
> Existing codebases and explicit user instructions ALWAYS take precedence over this file.

## Web & Fullstack Defaults

- **Language**: TypeScript (frontend & Node backend) / Python 3.12+ (AI, data, automation backends)
- **Frontend**: Next.js (App Router) + React + Tailwind CSS (or Vite + React for lightweight SPAs)
- **Backend API**:
  - TypeScript apps: Next.js Route Handlers / Fastify / Hono
  - Python & AI apps: FastAPI + Pydantic v2
- **Database**: PostgreSQL (managed via Supabase / Neon / Cloud SQL) with Prisma (TS) or SQLAlchemy + Alembic (Python)
- **Cache / Queue** *(when needed)*: Redis / Upstash
- **Auth**: Better Auth / NextAuth / Supabase Auth (JWT + RBAC)

## AI Engineering Defaults

- **LLM Integration**: Official provider SDKs (`google-genai`, `openai`, `anthropic`) with structured JSON outputs
- **Agent / Tool Protocol**: Model Context Protocol (MCP) — TypeScript or Python (`fastmcp`)
- **RAG / Vector Store**: PostgreSQL `pgvector` (default for simplicity) or Qdrant (for dedicated high-scale retrieval)
- **Orchestration & Evals**: Lightweight explicit state machines first; LangGraph/workflow frameworks only when branching complexity justifies it; golden dataset + automated rubric evals

## Testing & Quality Defaults

- **Unit & Integration**: Vitest (TS/JS) or pytest (Python)
- **E2E & Browser**: Playwright
- **API Contract / Load**: OpenAPI schema validation + k6 (in `prod` mode)
- **Linting & Formatting**: ESLint + Prettier (or Biome) for TS; Ruff + mypy/pyright for Python

## DevOps & Security Defaults

- **Containerization**: Docker (multi-stage builds, non-root user) + Docker Compose for local dev
- **CI/CD**: GitHub Actions (lint -> typecheck -> test -> security scan -> build -> deploy)
- **Hosting (MVP)**: Vercel / Cloud Run / Fly.io / Railway
- **Hosting (Prod)**: Google Cloud Run / GKE / AWS ECS + Cloudflare WAF & DDoS protection + Terraform/OpenTofu IaC
- **Security Tooling**: Gitleaks/TruffleHog (secrets), Dependabot/Renovate + `npm audit`/`pip-audit` (SCA), Semgrep/CodeQL (SAST), Trivy (container scan)
