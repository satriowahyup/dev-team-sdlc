# Security Review & Shift-Left Threat Model — AI Expense Tracker

- **Security Gate Verdict**: `PASS WITH CONDITIONS` (Design Controls Assigned to `04-tasks.md`)
- **Review Phase**: `Shift-Left Design`
- **Rigor Mode**: `mvp`
- **Owner**: Cybersecurity Engineer (`role:security`)
- **Last Updated**: `2026-12-30`

## 1. Executive Summary
Architecture is clean and low-surface (modular monolith, server-only LLM calls, human-in-the-loop save). Four concrete security controls must be built into implementation tasks before release: anti-IDOR ownership scoping, AI endpoint rate limiting/token caps, prompt-injection isolation, and CSV formula sanitization.

## 2. STRIDE Threat Model
| Asset / Trust Boundary | Threat (STRIDE) | Potential Impact | Required Mitigation | Status |
| :--- | :--- | :--- | :--- | :--- |
| `/api/expenses/:id` | Information Disclosure / Tampering (IDOR) | User B reads/edits User A's finances | Enforce `where: { id, userId: session.user.id }` on every query | `Planned (TASK-003)` |
| `/api/expenses/parse` | Denial of Service (Wallet Exhaustion) | Attacker spams LLM API, blowing $15 budget | Per-user + per-IP rate limit (30/min, 200/day) + max input length 300 chars | `Planned (TASK-004)` |
| LLM Extraction Prompt | Prompt Injection | Crafted input overrides schema or leaks system prompt | Delimit raw user text in XML/JSON data block + strict Zod output validation + human confirm | `Planned (TASK-004)` |
| CSV Export (`FR-04`) | Formula Injection | Malicious merchant name (`=CMD(...)`) executes in Excel | Prefix cells starting with `=`, `+`, `-`, `@` with `'` | `Planned (TASK-005)` |

## 3. ISO/IEC 27001:2022 Annex A Technical Alignment (MVP Baseline)
| Control | Area | Design Requirement |
| :--- | :--- | :--- |
| `A.5.15` / `A.8.3` | Access Control | Authenticated session required on all `/api/*` routes; tenant/owner query scoping |
| `A.8.20` | Network Security | HTTPS enforced via Edge, strict CORS, security headers (CSP, `X-Content-Type-Options`) |
| `A.8.24` | Cryptography | Managed TLS to DB & LLM; secrets stored exclusively in server environment variables |
| `A.8.28` | Secure Coding | Zod input validation, Prisma parameterized queries, CSV formula neutralization |

> **Organizational Note**: Full ISO 27001 certification additionally requires organizational ISMS policies outside code scope.

## 4. Handoff Summary
- **Verdict**: `PASS WITH CONDITIONS` — architecture approved once all 4 mitigations above are tracked in `04-tasks.md`.
- **Recommended Next Step**: Run `role:projm` to incorporate these controls directly into implementation tasks.
