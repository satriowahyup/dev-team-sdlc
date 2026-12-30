# Dev Team SDLC (`dev-team-sdlc`)

End-to-end SDLC agent skill suite simulating a 9-role software engineering team plus an SDLC Orchestrator—from Product Requirements, System Architecture, UI/UX, and Technical Task Breakdown to Fullstack, AI Engineering, QA, DevOps, and Cybersecurity.

Designed as a **cross-tool, bilingual-aware (English & Bahasa Indonesia), hybrid-stack** skill plugin for **Antigravity, OpenAI Codex, Claude Code, Cursor, Gemini CLI**, and web chat platforms (**ChatGPT Projects / Custom GPT / Claude.ai / Gemini Gems**).

---

## End-to-End Team Workflow

```mermaid
flowchart LR
    Init["Phase 0: Init<br/>sdlc-orchestrator"] --> PM["Phase 1: Discovery<br/>product-manager"]
    PM --> Arch["Phase 2: Design<br/>system-architect"]
    PM --> UIUX["Phase 2: Design<br/>ui-ux-engineer"]
    Arch -. "Shift-Left Review" .-> SecDesign["cybersecurity-engineer<br/>& devops-engineer"]
    Arch --> ProjM["Phase 3: Planning<br/>project-manager"]
    UIUX --> ProjM
    ProjM --> FS["Phase 4: Build<br/>fullstack-engineer"]
    ProjM --> AI["Phase 4: Build<br/>ai-engineer"]
    FS --> QA["Phase 5: Verify<br/>qa-engineer"]
    AI --> QA
    FS --> SecAudit["Phase 5: Audit<br/>cybersecurity-engineer"]
    AI --> SecAudit
    QA --> DevOps["Phase 6: Deliver<br/>devops-engineer"]
    SecAudit --> DevOps
```

---

## Included Skills (1 Orchestrator + 9 Roles)

| Skill | Command Directive | Core Responsibility | Output Artifact |
| :--- | :--- | :--- | :--- |
| `sdlc-orchestrator` | `sdlc init / status / next / review` | Coordinates phases, tracks gates, scales `mvp` vs `prod` rigor | `docs/sdlc/00-project-config.md` |
| `product-manager` | `role:pm` | General requirements, personas, scope boundaries, testable acceptance criteria | `docs/sdlc/01-prd.md` |
| `system-architect` | `role:architect` | System topology, tech stack & tools, data flow, ADRs | `docs/sdlc/02-architecture.md`, `adr/` |
| `ui-ux-engineer` | `role:uiux` | User flows, wireframes, all 5 UI states, design tokens, WCAG 2.1 AA | `docs/sdlc/03-ui-ux-spec.md` |
| `project-manager` | `role:projm` | Dependency-ordered technical task breakdown & role assignments | `docs/sdlc/04-tasks.md` |
| `fullstack-engineer` | `role:fullstack` | Frontend, backend, DB schemas/migrations, APIs, unit tests | Source code |
| `ai-engineer` | `role:ai` | MCP servers, AI agents, RAG pipelines, guardrails, automated evals | `docs/sdlc/05-ai-spec.md` + AI code |
| `qa-engineer` | `role:qa` | Functional & reliability testing, automated test suites, bug triage | `docs/sdlc/06-qa-report.md` + tests |
| `devops-engineer` | `role:devops` | Shift-Left infra design + Docker, CI/CD pipelines, deployment & rollback | `docs/sdlc/07-devops-release.md` + CI/CD |
| `cybersecurity-engineer` | `role:security` | Threat modeling, OWASP/LLM audit, DDoS/malware resiliency, ISO 27001 Annex A mapping | `docs/sdlc/08-security-review.md` |

---

## Key Features

- **Bilingual Mirroring (EN & ID)**: Skills are authored in concise English for optimal LLM adherence with bilingual trigger keywords. Responses and project docs automatically mirror your prompt language (Indonesian or English), keeping standard engineering terms in English. Override anytime with `--lang id` or `--lang en`.
- **Scalable Rigor (`mvp` vs `prod`)**: Lightweight and fast for personal MVPs; full ADRs, threat models, ISO 27001 Annex A mapping, reliability testing, and staged CI/CD for production systems.
- **Hybrid Tech Stack**: Always respects an existing codebase or explicit user prompt first; falls back to your customizable personal defaults in [`references/default-stack.md`](./references/default-stack.md) for greenfield projects.
- **Shared Cross-Session Memory**: Every role reads and writes standardized Markdown artifacts under `docs/sdlc/` inside your target project.

---

## Installation (Global or Per-Project)

Clone this repository once on your machine:

```bash
git clone https://github.com/satriowahyup/dev-team-sdlc.git
cd dev-team-sdlc
```

### Windows (PowerShell)

The Windows installer uses Directory Junctions by default (no Administrator privilege required), so updating this repo with `git pull` immediately updates all installed tools. Add `-Copy` if you prefer standalone copies.

```powershell
# Antigravity (global plugin — recommended)
.\scripts\install.ps1 -Target antigravity

# OpenAI Codex (global ~/.agents/skills)
.\scripts\install.ps1 -Target codex

# Claude Code (global ~/.claude/skills)
.\scripts\install.ps1 -Target claude

# Cursor (global ~/.cursor/skills)
.\scripts\install.ps1 -Target cursor

# Install across ALL supported global tools at once
.\scripts\install.ps1 -Target all

# Install per-project (into <project>/.agents/skills + AGENTS.md)
.\scripts\install.ps1 -Target project -ProjectPath "D:\Projects\my-app"
```

### macOS / Linux (Bash)

```bash
chmod +x scripts/install.sh

./scripts/install.sh --target antigravity
./scripts/install.sh --target codex
./scripts/install.sh --target claude
./scripts/install.sh --target cursor
./scripts/install.sh --target all
./scripts/install.sh --target project --project /path/to/my-app
```

### ChatGPT Projects / Custom GPT / Claude.ai / Gemini Gems

Generate a single combined knowledge file:

```powershell
.\scripts\export-web-bundle.ps1
```

Upload the generated `dist/dev-team-sdlc-web-bundle.md` into your **Project Files / Knowledge** and paste this into **Custom Instructions**:

> Follow the `dev-team-sdlc` operating protocol in the uploaded knowledge bundle. Respect the Bilingual Mirroring Rule (respond in my language) and route commands like `sdlc init`, `sdlc status`, `sdlc next`, `sdlc review`, and `role:<name>` to the corresponding skill procedure.

---

## Command Cheat Sheet (Panduan Perintah)

### Lifecycle Commands (Orchestrator)

| Command | Bahasa Indonesia Example | English Example |
| :--- | :--- | :--- |
| `sdlc init` | `sdlc init aplikasi-kasir --mode mvp --lang id` | `sdlc init invoice-ai --mode prod --lang en` |
| `sdlc status` | `sdlc status — cek progres proyek sekarang` | `sdlc status — show current phase and blockers` |
| `sdlc next` | `sdlc next — lanjut ke fase berikutnya` | `sdlc next — advance to the next phase gate` |
| `sdlc review` | `sdlc review --roles architect,security,qa` | `sdlc review --roles architect,security,qa` |

### Role Commands (Panggil Role Spesifik)

- **`role:pm`**
  - ID: `role:pm Saya ingin membuat aplikasi AI pencatat keuangan pribadi via chat & web. Buatkan PRD lengkapnya.`
  - EN: `role:pm Draft a PRD for a personal AI expense tracker supporting chat and web.`
- **`role:architect`**
  - ID: `role:architect Susun arsitektur sistem, diagram Mermaid, dan pilihan tech stack dari docs/sdlc/01-prd.md.`
  - EN: `role:architect Design the system architecture, tech stack, and ADRs from docs/sdlc/01-prd.md.`
- **`role:uiux`**
  - ID: `role:uiux Buat user flow, wireframe, semua UI states, dan design tokens dari PRD.`
  - EN: `role:uiux Create user flows, screen wireframes, UI states, and design tokens from the PRD.`
- **`role:projm`**
  - ID: `role:projm Pecah PRD, arsitektur, dan UI/UX menjadi daftar task teknis berurutan untuk semua role.`
  - EN: `role:projm Break down the PRD, architecture, and UI/UX into dependency-ordered technical tasks.`
- **`role:fullstack`**
  - ID: `role:fullstack Kerjakan TASK-001 sampai TASK-003 (schema database, migration, dan core API).`
  - EN: `role:fullstack Implement TASK-001 through TASK-003 including DB migrations and core APIs.`
- **`role:ai`**
  - ID: `role:ai Bangun MCP server dan pipeline RAG dengan guardrails serta evals sesuai TASK-005.`
  - EN: `role:ai Build the MCP server and RAG pipeline with guardrails and automated evals per TASK-005.`
- **`role:qa`**
  - ID: `role:qa Buat test plan, tulis automated tests, jalankan uji fungsional & reliability, lalu buat QA report.`
  - EN: `role:qa Create the test plan, add automated tests, run functional & reliability checks, and publish the QA report.`
- **`role:security`**
  - Design (Shift-Left): `role:security --phase design Lakukan threat modeling dan review arsitektur sebelum coding.`
  - Audit (Post-Build): `role:security --phase audit Audit OWASP, mitigasi DDoS/malware, dan pemetaan kontrol ISO 27001.`
- **`role:devops`**
  - Design (Shift-Left): `role:devops --phase design Rancang strategi environment dan blueprint CI/CD.`
  - Implementation: `role:devops Buat Dockerfile, GitHub Actions CI/CD, dan release/rollback runbook.`

---

## Customization

- **Change your default tech stack**: Edit [`references/default-stack.md`](./references/default-stack.md).
- **Adjust shared rules or artifact paths**: Edit [`rules/AGENTS.md`](./rules/AGENTS.md) and keep [`AGENTS.md`](./AGENTS.md) in sync.
- **Customize a single role**: Edit `skills/<role-name>/SKILL.md` or its templates in `skills/<role-name>/references/`.

---

## License

MIT — see [LICENSE](./LICENSE).
