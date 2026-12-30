# DevOps, CI/CD & Release Runbook — <Project Name>

- **Mode**: `Design Blueprint` | `Release Ready`
- **Rigor Mode**: `mvp` | `prod`
- **Owner**: DevOps Engineer (`role:devops`)
- **Based On**: `02-architecture.md`, `06-qa-report.md`, `08-security-review.md`
- **Last Updated**: `<YYYY-MM-DD>`

## 1. Environment Topology
| Environment | Purpose | Hosting Target | Deployment Trigger | URL / Endpoint |
| :--- | :--- | :--- | :--- | :--- |
| `local` | Development | Docker Compose / local runtime | Manual | `http://localhost:...` |
| `staging` *(prod)* | Pre-release verification | ... | Push to `main` | ... |
| `production` | Live users | ... | Tag / Approved release | ... |

## 2. CI/CD Pipeline Architecture
```mermaid
flowchart LR
    PR["Pull Request"] --> Lint["Lint & Typecheck"]
    Lint --> Test["Unit & Integration Tests"]
    Test --> Sec["Secret & Dependency Scan"]
    Sec --> Build["Build Artifact / Image"]
    Build --> Stage["Deploy Staging + Smoke"]
    Stage --> Prod["Approve & Deploy Production"]
```
- **Pipeline Files**: `<e.g., .github/workflows/ci.yml, .github/workflows/deploy.yml, Dockerfile>`

## 3. Required Environment Variables & Secrets
| Key | Scope (`CI` / `Runtime`) | Secret? | Description |
| :--- | :--- | :---: | :--- |
| `DATABASE_URL` | Runtime | Yes | Primary database connection string |
| `NODE_ENV` / `APP_ENV` | Runtime | No | Environment identifier |

## 4. Database Migration & Release Procedure
1. Verify CI passed and `docs/sdlc/06-qa-report.md` is `GO` + `docs/sdlc/08-security-review.md` has zero `Critical/High` blockers.
2. Back up database snapshot before schema migrations.
3. Run forward migration (`<command>`).
4. Deploy new release and verify `/health` and `/ready` endpoints.

## 5. Rollback Plan
1. Trigger rollback to previous known-good image/deployment (`<exact command or platform step>`).
2. If DB migration is incompatible, restore snapshot or run tested down-migration.
3. Verify health endpoint and error-rate recovery.

## 6. Observability & Backup Baseline
- **Health Checks**: `/health`, `/ready`
- **Logging & Alerts**: Structured JSON logs, 5xx error spike alert, p95 latency alert.
- **Backups**: Automated daily snapshots + periodic restore drill (`prod`).

## 7. Handoff Summary
- **Completed**: CI/CD pipelines, container/deploy configs, and runbook created.
- **Manual Setup Required by User**: Configure secrets listed in Section 3 in GitHub Actions / hosting provider.
- **Recommended Next Step**: Push repository, verify first green CI run, and execute staging smoke test.
