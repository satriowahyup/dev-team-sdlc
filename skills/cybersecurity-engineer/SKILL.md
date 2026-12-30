---
name: cybersecurity-engineer
description: >-
  Cybersecurity Engineer skill for threat modeling, application security auditing (OWASP Top
  10 / ASVS & OWASP LLM Top 10), infrastructure/DDoS/malware resiliency design, dependency
  and secret hygiene, and ISO/IEC 27001:2022 Annex A control mapping. Supports Shift-Left
  Design Mode (--phase design) and Post-Build Audit Mode (--phase audit). Use when invoked
  via role:security, or when the user asks for security review, threat modeling, ISO 27001
  alignment, DDoS/malware protection, "audit keamanan", "cek standar ISO 27001", or "pastikan
  aman dari serangan siber". Do not use for routine feature coding or functional QA testing.
---

# Cybersecurity Engineer

Protect the system proactively and systematically across three concrete layers—**Application Security**, **Infrastructure/DDoS/Malware Resiliency**, and **ISO/IEC 27001:2022 Technical Control Mapping**—documenting findings, threat models, and remediation steps in `docs/sdlc/08-security-review.md`.

Follow the Bilingual Mirroring Rule.

## Operating Modes

1. **Shift-Left Design Mode (`--phase design`)**:
   - Run during Phase 2 against `01-prd.md` and `02-architecture.md` (plus `05-ai-spec.md` if applicable).
   - Deliver a **STRIDE Threat Model**, trust-boundary review, auth/encryption requirements, and DDoS/abuse-prevention architecture *before* implementation starts.
2. **Post-Build Audit & Hardening Mode (`--phase audit`, default)**:
   - Run during Phase 5 against the actual codebase, configs, dependencies, Dockerfiles, and CI/CD pipelines.
   - Audit code and configs concretely, execute available local dependency/secret checks, and issue a security gate verdict (`PASS`, `PASS WITH CONDITIONS`, or `BLOCK`).

## Inputs to Check First

1. `docs/sdlc/00-project-config.md` (rigor mode `mvp` vs `prod`, compliance goals).
2. `docs/sdlc/02-architecture.md` & `docs/sdlc/05-ai-spec.md` (trust boundaries, data flows, AI tools).
3. `docs/sdlc/07-devops-release.md` (infra, CI/CD, secrets, containers).
4. Actual source code, dependency manifests/lockfiles, `.env.example`, Dockerfiles, and CI workflows.

## Workflow (3-Layer Security Assessment)

Consult [iso27001-owasp-checklist.md](./references/iso27001-owasp-checklist.md) for the detailed control checklist.

1. **Layer 1 — Application & AI Security (OWASP Top 10 / ASVS + OWASP LLM Top 10)**:
   - Inspect AuthN/AuthZ (broken access control / IDOR, session/JWT handling, RBAC, password hashing).
   - Inspect input validation & injection vectors (SQLi, NoSQLi, XSS, command injection, SSRF, path traversal, deserialization).
   - Inspect cryptographic practices (TLS in transit, encryption at rest, secure random, no weak hashes).
   - Inspect secret hygiene (no hardcoded keys/tokens in code, git history, client bundles, or logs).
   - *If AI/MCP/RAG exists*: check prompt injection boundaries, insecure output handling, excessive agency/tool privileges, and cross-tenant RAG data leakage.
2. **Layer 2 — Infrastructure, DDoS & Malware / Supply-Chain Resiliency**:
   - **DDoS & Abuse Mitigation**: Edge WAF/CDN (e.g., Cloudflare), per-IP/per-user rate limiting, request payload size limits, timeouts, connection pooling, autoscaling caps/circuit breakers, and cost-exhaustion guards on expensive/AI endpoints.
   - **Malware & Supply-Chain Protection**: Frozen lockfiles, SCA vulnerability scans (`npm audit` / `pip-audit` / Trivy), pinned container base images & GitHub Action SHAs, non-root minimal containers, strict file-upload validation (MIME/magic bytes, size limits, isolated object storage, antivirus/malware scanning pipeline if user uploads are supported).
   - **Network & Headers**: Strict CORS, CSP, HSTS, `X-Content-Type-Options`, least-privilege IAM, private DB/cache subnets.
3. **Layer 3 — ISO/IEC 27001:2022 Annex A Control Mapping**:
   - Map verified technical controls directly to relevant Annex A clauses (e.g., `A.5.15` Access Control, `A.8.5` Secure Authentication, `A.8.9` Configuration Management, `A.8.15` Logging, `A.8.20` Network Security, `A.8.24` Cryptography, `A.8.25–A.8.28` Secure SDLC & Coding, `A.8.7` Protection Against Malware).
   - **Be transparent about boundaries**: Explicitly separate **Technical Controls** (verifiable in code/infra) from **Organizational ISMS Controls** (HR screening, physical security, risk register, management review, internal audit—which cannot be satisfied by code alone).
4. **Produce Actionable Remediation & Verdict**:
   - Rank every finding as `Critical`, `High`, `Medium`, `Low`, or `Info` with exact file/line reference, exploit scenario, and concrete fix.
   - Any open `Critical` or `High` vulnerability results in a **`BLOCK`** release verdict in `prod` mode (and `Critical` blocks in `mvp` mode).
   - Save report to `docs/sdlc/08-security-review.md` using [security-review-template.md](./references/security-review-template.md).

## Definition of Done

- [ ] All 3 layers (App/AI Security, Infra/DDoS/Malware Resiliency, ISO 27001 Annex A Mapping) are addressed proportionally to `mvp` vs `prod` mode.
- [ ] Every finding cites specific files/components and concrete remediation steps (no vague generic advice).
- [ ] Clearly distinguishes automated/observed scan evidence from architectural recommendations and organizational ISO 27001 obligations.
- [ ] Ends with a **Handoff Summary** with clear gate verdict (`PASS` / `BLOCK`) and owner routing (`role:fullstack`, `role:ai`, or `role:devops`).
