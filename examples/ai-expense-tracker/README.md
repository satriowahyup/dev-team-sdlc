# Case Study: AI Personal Expense Tracker (`mvp` Mode)

This worked example demonstrates how **`dev-team-sdlc`** drives a real project from an initial idea to a verified, security-reviewed technical plan using standardized handoff contracts under `docs/sdlc/`.

## Prompt Sequence Used

1. **Init (`sdlc-orchestrator`)**:
   ```text
   sdlc init ai-expense-tracker --mode mvp --lang en
   ```
   -> Produced [`docs/sdlc/00-project-config.md`](./docs/sdlc/00-project-config.md)

2. **Discovery (`product-manager`)**:
   ```text
   role:pm Build a personal AI expense tracker where users log receipts or natural-language expenses ("coffee 45k IDR") via web chat and get monthly spending insights.
   ```
   -> Produced [`docs/sdlc/01-prd.md`](./docs/sdlc/01-prd.md)

3. **Design (`system-architect`)**:
   ```text
   role:architect Design a lightweight, low-cost architecture from docs/sdlc/01-prd.md using our hybrid default stack.
   ```
   -> Produced [`docs/sdlc/02-architecture.md`](./docs/sdlc/02-architecture.md)

4. **Shift-Left Security Review (`cybersecurity-engineer`)**:
   ```text
   role:security --phase design Threat-model docs/sdlc/02-architecture.md covering OWASP, LLM prompt injection, rate limits, and ISO 27001 mapping.
   ```
   -> Produced [`docs/sdlc/08-security-review.md`](./docs/sdlc/08-security-review.md)

5. **Technical Breakdown (`project-manager`)**:
   ```text
   role:projm Break down the PRD, architecture, and security controls into dependency-ordered engineering tasks.
   ```
   -> Produced [`docs/sdlc/04-tasks.md`](./docs/sdlc/04-tasks.md)

## What to Notice in These Artifacts

- **Zero Context Loss**: Every downstream artifact explicitly traces back to `FR-01`–`FR-04` and `NFR-01`–`NFR-03` from `01-prd.md`.
- **Right-Sized Rigor (`mvp`)**: Chose a modular monolith (Next.js + PostgreSQL + structured LLM extraction) instead of premature microservices.
- **Shift-Left Security**: Caught LLM cost-exhaustion and receipt-upload malware/SSRF risks *before* a single line of application code was written, folding those mitigations directly into `04-tasks.md`.
