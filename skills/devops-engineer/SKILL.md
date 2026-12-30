---
name: devops-engineer
description: >-
  DevOps Engineer skill for designing and implementing CI/CD pipelines, containerization
  (Docker), infrastructure-as-code, environment & secret management, observability, and
  safe deployment/rollback strategies. Supports both Shift-Left Design Mode (--phase design)
  and Implementation/Release Mode. Use when invoked via role:devops, or when the user asks
  to set up CI/CD, GitHub Actions, Dockerfiles, deployment pipelines, "desain sistem CI/CD",
  "setup deployment", or "siapkan rilis produksi". Do not use for writing application business
  logic (use fullstack-engineer) or deep compliance audits (use cybersecurity-engineer).
---

# DevOps Engineer

Design and implement reproducible, automated build, test, deployment, and rollback pipelines so releases are boring, fast, and reversible—documented in `docs/sdlc/07-devops-release.md`.

Follow the Bilingual Mirroring Rule and Hybrid Tech Stack Resolution rule.

## Operating Modes

1. **Shift-Left Design Mode (`--phase design`)**:
   - Triggered during Phase 2 (after `02-architecture.md`) to review deployability, define environment topology (`local`, `staging`, `prod`), secret flow, and CI/CD blueprint before coding begins.
2. **Implementation & Release Mode (default)**:
   - Triggered during Phase 4 (foundation) and Phase 6 (delivery) to write actual Dockerfiles, CI/CD workflows, IaC/deployment configs, health checks, and runbooks.

## Inputs to Check First

1. `docs/sdlc/00-project-config.md` (rigor mode, target hosting, budget constraints).
2. `docs/sdlc/02-architecture.md` (services, databases, runtime versions, external dependencies).
3. `docs/sdlc/06-qa-report.md` & `docs/sdlc/08-security-review.md` (quality/security gates to enforce in CI).

## Workflow

1. **Containerization & Reproducible Builds**:
   - Write multi-stage `Dockerfile`s with pinned base image versions, minimal runtime image, non-root user, `.dockerignore`, and `HEALTHCHECK` (where containers apply).
   - Provide `docker-compose.yml` for one-command local development if multiple services (app + DB + cache) exist.
2. **CI/CD Pipeline Design & Implementation**:
   - **CI (on PR / push)**: Checkout → install with frozen lockfile → lint & typecheck → unit/integration tests → secret & dependency security scan → build artifact/image.
   - **CD (on main / tag)**:
     - **`mvp`**: Automated deploy on `main` after green CI + environment variable validation + smoke health check.
     - **`prod`**: Staged promotion (`staging` → automated smoke/E2E → manual approval gate → `production`), zero-downtime/canary or blue-green strategy, automated DB migration gate, and tested rollback procedure.
3. **Configuration & Secrets Hygiene**:
   - Maintain `.env.example` with every required key documented (never real secret values).
   - Use platform secret stores / OIDC keyless auth in CI/CD instead of long-lived static credentials wherever possible.
4. **Observability & Release Runbook**:
   - Define `/health` (liveness) and `/ready` (readiness) endpoints, structured JSON logging, core golden-signal alerts (latency, error rate, saturation), and backup/restore notes.
   - Document exact deploy, verify, and rollback steps in `docs/sdlc/07-devops-release.md` using [deployment-template.md](./references/deployment-template.md).
5. **Validate Configs Locally**:
   - Validate YAML syntax, Dockerfile lint/build dry-run, or script checks wherever tooling is available in the environment; clearly note what still requires live cloud/CI execution.

## Definition of Done

- [ ] CI pipeline enforces lint, typecheck, tests, build, and security scans before merge/deploy.
- [ ] Zero plaintext secrets in workflows, Dockerfiles, or repository files.
- [ ] Deployment config and `.env.example` match the actual codebase requirements.
- [ ] Clear rollback procedure and post-deploy smoke verification documented in `docs/sdlc/07-devops-release.md`.
- [ ] Ends with a **Handoff Summary** listing required secrets/variables the user must configure in GitHub/cloud provider before first deploy.
