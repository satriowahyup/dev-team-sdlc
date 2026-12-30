# Security Audit Checklist — OWASP, DDoS, Malware & ISO 27001:2022

## A. Application Security (OWASP Top 10 / ASVS)
- [ ] **A01 Broken Access Control**: Server-side AuthZ on every endpoint; object ownership checked (anti-IDOR); deny-by-default.
- [ ] **A02 Cryptographic Failures**: TLS enforced everywhere; passwords hashed with Argon2id/bcrypt/scrypt; no hardcoded keys or weak hashes (MD5/SHA1 for security).
- [ ] **A03 Injection**: Parameterized SQL/ORM queries; safe shell/subprocess invocation (no string interpolation); output encoding against XSS.
- [ ] **A04 Insecure Design**: Abuse cases modeled (rate limits on login/OTP/expensive ops, anti-enumeration).
- [ ] **A05 Security Misconfiguration**: Debug mode off in prod; security headers (CSP, HSTS, `X-Content-Type-Options`, `X-Frame-Options`); strict CORS origins (no `*` with credentials).
- [ ] **A06 Vulnerable & Outdated Components**: Lockfiles present; SCA scan run (`npm audit`, `pip-audit`, Trivy).
- [ ] **A07 Identification & Authentication**: Short-lived tokens / secure `HttpOnly; Secure; SameSite` cookies; brute-force throttling.
- [ ] **A08 Software & Data Integrity**: Signed/pinned CI actions & container images; webhook signature verification (HMAC + timestamp replay guard).
- [ ] **A09 Logging & Monitoring**: Security events logged (auth failures, privilege changes) without logging passwords, tokens, or raw PII.
- [ ] **A10 SSRF**: Outbound URLs fetched on user input validated against allowlists and blocked from private/metadata IPs (`169.254.169.254`, RFC1918).

## B. AI / LLM Security (OWASP LLM Top 10 — if AI exists)
- [ ] **Prompt Injection**: System instructions isolated from untrusted user/RAG/web data.
- [ ] **Insecure Output Handling**: LLM output validated/sanitized before rendering HTML, executing queries, or calling APIs.
- [ ] **Excessive Agency**: Agent tools follow least privilege; destructive actions require explicit human confirmation.
- [ ] **Data Leakage**: RAG retrieval filters by tenant/user ACL *before* injecting chunks into context.
- [ ] **Model DoS / Cost Exhaustion**: Token caps, per-user quotas, and max agent loop iterations enforced.

## C. DDoS & Malware / Supply-Chain Protection
- [ ] **Network / L7 DDoS**: Edge WAF/CDN (Cloudflare/Cloud Armor), per-IP & per-token rate limiting, request size limits, server & upstream timeouts, autoscaling caps.
- [ ] **Malware Defense (Uploads)**: Validate magic bytes + extension allowlist, rename files randomly, store outside webroot/exec path, scan uploads (e.g., ClamAV / cloud malware scanner) in `prod` mode.
- [ ] **Supply Chain**: Pinned dependency versions, non-root minimal Docker images, secret scanning in CI (Gitleaks/TruffleHog).

## D. Key ISO/IEC 27001:2022 Annex A Technical Controls
- `A.5.15` Access control · `A.5.17` Authentication information · `A.8.3` Information access restriction
- `A.8.5` Secure authentication · `A.8.7` Protection against malware · `A.8.8` Management of technical vulnerabilities
- `A.8.9` Configuration management · `A.8.12` Data leakage prevention · `A.8.13` Information backup
- `A.8.15` Logging · `A.8.20` Networks security · `A.8.24` Use of cryptography
- `A.8.25` Secure development life cycle · `A.8.26` Application security requirements · `A.8.28` Secure coding
