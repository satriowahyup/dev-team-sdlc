# Security Review, Threat Model & ISO 27001 Mapping — <Project Name>

- **Security Gate Verdict**: `PASS` | `PASS WITH CONDITIONS` | `BLOCK`
- **Review Phase**: `Shift-Left Design` | `Post-Build Audit`
- **Rigor Mode**: `mvp` | `prod`
- **Owner**: Cybersecurity Engineer (`role:security`)
- **Last Updated**: `<YYYY-MM-DD>`

## 1. Executive Summary
- Overall risk posture, count of findings (`Critical`, `High`, `Medium`, `Low`), and gate decision rationale.

## 2. STRIDE Threat Model (Key Attack Surfaces)
| Asset / Trust Boundary | Threat (STRIDE) | Potential Impact | Planned / Implemented Mitigation | Status |
| :--- | :--- | :--- | :--- | :--- |
| Public API Edge | Denial of Service / Spoofing | Service outage / account takeover | WAF + rate limiting + strict JWT verification | `Open` / `Mitigated` |
| Database / Storage | Information Disclosure / Tampering | Data breach | Parameterized queries + RBAC + encryption at rest | `Open` / `Mitigated` |

## 3. Concrete Security Findings
| ID | Severity | Category | Location / Component | Issue & Exploit Scenario | Recommended Fix | Owner |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `SEC-001` | `Critical/High/Med/Low` | OWASP / DDoS / Supply Chain / LLM | `path/to/file` | ... | ... | `fullstack` / `devops` / `ai` |

## 4. DDoS & Malware / Supply-Chain Resiliency Assessment
- **DDoS Mitigation**: Edge CDN/WAF, rate limits, body-size limits, timeouts, resource/cost caps.
- **Malware & Supply Chain**: Lockfile integrity, dependency vulnerability scan results, container hardening, file-upload sanitization/scanning (if applicable).

## 5. ISO/IEC 27001:2022 Annex A Technical Control Mapping
| Annex A Control | Control Title | Implementation Evidence / Gap | Status |
| :--- | :--- | :--- | :--- |
| `A.5.15` / `A.8.3` | Access Control & Restriction | RBAC + server-side ownership checks | `Met` / `Partial` / `Gap` |
| `A.8.7` | Protection Against Malware | SCA scans, pinned images, upload scanning | `Met` / `Partial` / `Gap` |
| `A.8.15` | Logging | Structured security/audit logs without PII | `Met` / `Partial` / `Gap` |
| `A.8.20` | Networks Security | TLS 1.2+, WAF, private DB subnet, strict CORS | `Met` / `Partial` / `Gap` |
| `A.8.24` | Use of Cryptography | HTTPS/TLS, strong password hashing, KMS/secrets | `Met` / `Partial` / `Gap` |
| `A.8.25–A.8.28` | Secure Development & Coding | PR reviews, SAST/SCA in CI, input validation | `Met` / `Partial` / `Gap` |

> **Organizational ISMS Note**: Achieving formal ISO 27001 certification also requires non-code organizational controls (ISMS scope, risk treatment plan, HR policies, incident response drills, physical security, and accredited external audits).

## 6. Checks Executed vs. Manual Recommendations
- **Executed Commands / Scans**: `<e.g., npm audit, gitleaks, manual code review of auth middleware>`
- **Requires External/Live Tooling**: `<e.g., DAST via OWASP ZAP against staging, Cloudflare WAF rule verification>`

## 7. Handoff Summary
- **Verdict**: `PASS` / `BLOCK`
- **Mandatory Fixes Before Release**: `SEC-XXX`
- **Recommended Next Step**: Fix blockers with `role:fullstack` / `role:devops` / `role:ai`, then re-run `role:security --phase audit` or proceed to `role:devops`.
