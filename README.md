<div align="center">
  <img src="./assets/logo.svg" alt="Dev Team SDLC Logo" width="84" height="84" />
  <h1>Dev Team SDLC (<code>dev-team-sdlc</code>)</h1>
  <p>
    <strong>An end-to-end, cross-tool AI agent skill suite simulating a 9-role software engineering team + SDLC Orchestrator.</strong>
  </p>
  <p>
    <a href="#included-skills-1-orchestrator--9-roles"><img src="https://img.shields.io/badge/Skills-10%20Modular%20Roles-38BDF8?style=flat-square" alt="10 Skills" /></a>
    <a href="#cross-tool-compatibility"><img src="https://img.shields.io/badge/Standard-SKILL.md%20%2B%20AGENTS.md-818CF8?style=flat-square" alt="Agent Skills Standard" /></a>
    <a href="#why-this-architecture-design-philosophy"><img src="https://img.shields.io/badge/Languages-English%20%26%20Bahasa%20Indonesia-34D399?style=flat-square" alt="Bilingual EN/ID" /></a>
    <a href="https://github.com/satriowahyup/dev-team-sdlc/actions/workflows/validate.yml"><img src="https://github.com/satriowahyup/dev-team-sdlc/actions/workflows/validate.yml/badge.svg" alt="Validate Plugin" /></a>
    <a href="https://github.com/satriowahyup/dev-team-sdlc/releases/latest"><img src="https://img.shields.io/github/v/release/satriowahyup/dev-team-sdlc?style=flat-square&color=F59E0B" alt="Latest Release" /></a>
    <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-slate?style=flat-square" alt="MIT License" /></a>
  </p>
</div>

---

## Overview

**Dev Team SDLC** turns any modern AI coding agent into a structured, end-to-end engineering organization—taking projects from **Product Discovery (PRD)**, **System Architecture**, **UI/UX Specification**, and **Technical Task Breakdown** through **Fullstack & AI Engineering**, **QA Verification**, **Cybersecurity Auditing (OWASP + ISO 27001)**, and **CI/CD Delivery**.

Built around the open `SKILL.md` + `AGENTS.md` agent customization standard, it works seamlessly across **Antigravity, OpenAI Codex, Claude Code, Cursor, Gemini CLI**, and web chat platforms (**ChatGPT Projects, Custom GPT, Claude.ai Projects, Gemini Gems**).

---

## Why This Architecture? (Design Philosophy)

Most role-based AI prompts fall into the **"Persona Trap"** (*"Act as a Senior Architect..."*), leading to generic output, inconsistent formats, and lost context between sessions. `dev-team-sdlc` solves this with five deliberate engineering choices:

1. **Contract-Driven Handoffs (`docs/sdlc/`)**: Every role reads and writes standardized Markdown artifacts inside the target project (`00-project-config.md` → `08-security-review.md`). Even if you switch chats, days, or AI tools, the next role picks up with zero context loss.
2. **Progressive Disclosure**: Each `SKILL.md` stays concise and operational; templates and checklists live under `references/` and are loaded only when needed—preserving token context.
3. **Shift-Left Security & DevOps**: `cybersecurity-engineer` and `devops-engineer` support both **Design Mode (`--phase design`)** during architecture review and **Audit/Release Mode** before deployment.
4. **Scalable Rigor (`mvp` vs `prod`)**: Avoids over-engineering solo prototypes while unlocking full ADRs, STRIDE threat models, DDoS/malware resiliency, ISO/IEC 27001:2022 Annex A control mapping, reliability tests, and staged CI/CD for production builds.
5. **Bilingual Mirroring & Hybrid Stack**: Instructions are written in crisp English with bilingual EN/ID triggers; outputs automatically mirror your prompt language (`id` or `en`). Tech stack resolution strictly prioritizes: *Existing Codebase → Explicit Prompt → Editable Personal Defaults* ([`references/default-stack.md`](./references/default-stack.md)).

---

## End-to-End SDLC Workflow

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

| Skill | Command Directive | Core Responsibility | Output Artifact (in target project) |
| :--- | :--- | :--- | :--- |
| [`sdlc-orchestrator`](./skills/sdlc-orchestrator/SKILL.md) | `sdlc init / status / next / review` | Coordinates phases, checks gates, scales `mvp` vs `prod` rigor | `docs/sdlc/00-project-config.md` |
| [`product-manager`](./skills/product-manager/SKILL.md) | `role:pm` | General requirements, personas, scope boundaries, testable acceptance criteria | `docs/sdlc/01-prd.md` |
| [`system-architect`](./skills/system-architect/SKILL.md) | `role:architect` | System topology, tech stack & tools, data flow, ADRs | `docs/sdlc/02-architecture.md`, `adr/` |
| [`ui-ux-engineer`](./skills/ui-ux-engineer/SKILL.md) | `role:uiux` | User flows, wireframes, all 5 UI states, design tokens, WCAG 2.1 AA | `docs/sdlc/03-ui-ux-spec.md` |
| [`project-manager`](./skills/project-manager/SKILL.md) | `role:projm` | Dependency-ordered technical task specs & role assignments | `docs/sdlc/04-tasks.md` |
| [`fullstack-engineer`](./skills/fullstack-engineer/SKILL.md) | `role:fullstack` | Frontend, backend, DB schemas/migrations, APIs, unit tests | Application source code |
| [`ai-engineer`](./skills/ai-engineer/SKILL.md) | `role:ai` | MCP servers, AI agents, RAG pipelines, guardrails, automated evals | `docs/sdlc/05-ai-spec.md` + AI code |
| [`qa-engineer`](./skills/qa-engineer/SKILL.md) | `role:qa` | Functional & reliability testing, automated test suites, bug triage | `docs/sdlc/06-qa-report.md` + tests |
| [`devops-engineer`](./skills/devops-engineer/SKILL.md) | `role:devops` | Shift-Left infra design + Docker, CI/CD pipelines, deployment & rollback | `docs/sdlc/07-devops-release.md` + CI/CD |
| [`cybersecurity-engineer`](./skills/cybersecurity-engineer/SKILL.md) | `role:security` | STRIDE threat modeling, OWASP/LLM audit, DDoS/malware resiliency, ISO 27001 Annex A mapping | `docs/sdlc/08-security-review.md` |

---

## Global vs. Per-Project Installation (How They Work Together)

You can install `dev-team-sdlc` **globally**, **per-project**, or **both at the same time**:

| Aspect | Global Install *(Recommended for Personal Use)* | Per-Project Install *(Team Repos / Project Overrides)* |
| :--- | :--- | :--- |
| **Scope** | Installed once on your machine; automatically active in **every project**. | Installed inside a specific repository (`.agents/skills/` + `AGENTS.md`). |
| **Where Artifacts Go** | Still saved inside each project's own `docs/sdlc/` folder (isolated per project). | Saved inside that project's `docs/sdlc/` folder. |
| **Coexistence & Priority** | Acts as your default baseline across all workspaces. | **Higher precedence**: automatically overrides the global copy *only inside that project* (no conflict or duplication). |
| **Chat Commands** | **100% identical** (`sdlc init`, `role:pm`, etc.). | **100% identical** (`sdlc init`, `role:pm`, etc.). |
| **Link vs. Copy** | Default **Link/Junction** keeps all tools synced whenever you `git pull` this repo. | Use default **Link** for personal sync, or pass **`-Copy` / `--copy`** if you want to commit the skills to Git for teammates or customize rules specifically for that project. |

> **Rule of Thumb**: Install **globally once** for all your personal projects. Only add a **per-project** install (with `-Copy` / `--copy`) when sharing a repo with teammates who don't have the global plugin, or when a specific project needs custom overrides.

---

## Cross-Tool Compatibility

| Platform | Support Type | Default Install Target |
| :--- | :--- | :--- |
| **Antigravity** | Native Plugin (`plugin.json` + `skills/` + `rules/AGENTS.md`) | `~/.gemini/config/plugins/dev-team-sdlc` |
| **OpenAI Codex** | Native Skills + `AGENTS.md` | `~/.agents/skills/<skill>` |
| **Claude Code** | Native Skills | `~/.claude/skills/<skill>` |
| **Cursor** | Native Skills + `AGENTS.md` | `~/.cursor/skills/<skill>` |
| **Any Repo (Cross-Tool / Gemini CLI)** | Workspace Skills + `AGENTS.md` | `<project>/.agents/skills/<skill>` |
| **ChatGPT / Claude.ai / Gemini Gems** | Combined Knowledge Bundle | Exported `dist/dev-team-sdlc-web-bundle.md` |

---

## Installation

### 1. Clone This Repository

```bash
git clone https://github.com/satriowahyup/dev-team-sdlc.git
cd dev-team-sdlc
```

### 2. Run the Installer

#### Windows (PowerShell)

Uses Windows Directory Junctions by default (no Administrator rights needed). Pass `-Copy` to copy standalone files instead of linking.

```powershell
# Global: Antigravity plugin (recommended)
.\scripts\install.ps1 -Target antigravity

# Global: OpenAI Codex / Claude Code / Cursor individually
.\scripts\install.ps1 -Target codex
.\scripts\install.ps1 -Target claude
.\scripts\install.ps1 -Target cursor

# Global: Install across ALL supported AI coding tools at once
.\scripts\install.ps1 -Target all

# Per-Project: Link into a specific project repo
.\scripts\install.ps1 -Target project -ProjectPath "D:\Projects\my-app"

# Per-Project: Copy files (recommended if committing to Git for a team or customizing per project)
.\scripts\install.ps1 -Target project -ProjectPath "D:\Projects\my-app" -Copy
```

#### macOS / Linux (Bash)

```bash
chmod +x scripts/install.sh

# Global install
./scripts/install.sh --target antigravity
./scripts/install.sh --target codex
./scripts/install.sh --target claude
./scripts/install.sh --target cursor
./scripts/install.sh --target all

# Per-project install (add --copy to commit to Git or customize per project)
./scripts/install.sh --target project --project /path/to/my-app
./scripts/install.sh --target project --project /path/to/my-app --copy
```

#### ChatGPT Projects / Custom GPT / Claude.ai / Gemini Gems

Download the pre-built `dev-team-sdlc-web-bundle.md` directly from the **[Latest GitHub Release](https://github.com/satriowahyup/dev-team-sdlc/releases/latest)**, or generate it locally:

```powershell
# Windows (PowerShell)
.\scripts\export-web-bundle.ps1
```

```bash
# macOS / Linux (Bash)
./scripts/export-web-bundle.sh
```

Upload the generated `dist/dev-team-sdlc-web-bundle.md` to your **Project Files / Knowledge** and paste this into **Custom Instructions**:

> Follow the `dev-team-sdlc` operating protocol in the uploaded knowledge bundle. Respect the Bilingual Mirroring Rule (mirror my language; keep standard engineering terms in English) and route directives like `sdlc init`, `sdlc status`, `sdlc next`, `sdlc review`, and `role:<name>` to the matching skill procedure.

---

## Quick Start (60-Second Walkthrough)

Open any empty or existing project folder in your AI coding tool and run:

```text
1. sdlc init smart-notes --mode mvp --lang id
   -> Creates docs/sdlc/00-project-config.md and sets active roles & rigor mode.

2. role:pm Saya ingin buat aplikasi catatan pribadi dengan pencarian AI (RAG) berbasis web.
   -> Generates docs/sdlc/01-prd.md with testable Acceptance Criteria.

3. sdlc next
   -> Routes to System Architect + UI/UX Engineer (02-architecture.md & 03-ui-ux-spec.md).

4. sdlc next
   -> Routes to Project Manager (04-tasks.md) -> Fullstack & AI build -> QA & Security verify -> DevOps release.
```

You can either follow `sdlc next` step-by-step or jump directly to any specialist using `role:<name>` at any time.

---

## Using on Existing Projects (Brownfield)

`dev-team-sdlc` works natively on **existing codebases** that were not originally built with this skill suite:

- **Respects Your Current Stack First**: Per the Hybrid Tech Stack rule, existing codebases always take priority #1—agents adapt to your current language, framework, and conventions rather than forcing `default-stack.md`.
- **No Need to Start from Phase 1**: Jump straight into any specialist role (`role:qa`, `role:security`, `role:devops`, `role:ai`, etc.) without writing a full PRD first.
- **Zero Per-Repo Setup Needed**: If installed globally, just open any existing repository and run commands immediately.

### Three Practical Brownfield Workflows

1. **Targeted Audit or Upgrade (Single Role)**:
   - `role:security --phase audit Audit this codebase for OWASP Top 10, secret leaks, and DDoS resiliency.`
   - `role:qa Identify critical untested flows, add automated tests, and write a QA report.`
   - `role:devops Add a hardened multi-stage Dockerfile and GitHub Actions CI/CD pipeline.`
   - `role:ai Integrate an MCP server or RAG workflow into the existing backend.`
2. **Multi-Role Codebase Health Check**:
   - `sdlc review --roles architect,security,qa Review this existing codebase and prioritize technical debt, security gaps, and test coverage.`
3. **Structured Mini-SDLC for a New Feature**:
   - Run `sdlc init <project-name> --mode mvp` once (marks `Codebase Type: existing` without touching source code), then run `role:pm` → `role:architect` → `role:projm` → `role:fullstack` / `role:ai` scoped strictly to the new feature.

> **Team Repo Tip**: Using `dev-team-sdlc` privately inside a shared/company repo and don't want to commit `docs/sdlc/`? Add `docs/sdlc/` to `.git/info/exclude` locally so it stays untracked without modifying the team's `.gitignore`.

---

## Worked Case Study (Example Output)

See how the roles collaborate end-to-end with zero context loss in [`examples/ai-expense-tracker/`](./examples/ai-expense-tracker/README.md):

- [`00-project-config.md`](./examples/ai-expense-tracker/docs/sdlc/00-project-config.md) — `sdlc-orchestrator` rigor mode (`mvp`) & role tracker
- [`01-prd.md`](./examples/ai-expense-tracker/docs/sdlc/01-prd.md) — `product-manager` scope boundaries & testable `FR-01`–`FR-04`
- [`02-architecture.md`](./examples/ai-expense-tracker/docs/sdlc/02-architecture.md) — `system-architect` Mermaid topology, sequence flow & inline ADRs
- [`08-security-review.md`](./examples/ai-expense-tracker/docs/sdlc/08-security-review.md) — `cybersecurity-engineer` Shift-Left STRIDE threat model & ISO 27001 mapping
- [`04-tasks.md`](./examples/ai-expense-tracker/docs/sdlc/04-tasks.md) — `project-manager` dependency-ordered backlog incorporating security mitigations

---

## Command Cheat Sheet (Panduan Perintah)

All commands work identically across **global** and **per-project** installations, and in both **English** and **Bahasa Indonesia**.

### Lifecycle Commands (`sdlc-orchestrator`)

| Command | Bahasa Indonesia Example | English Example |
| :--- | :--- | :--- |
| `sdlc init` | `sdlc init aplikasi-kasir --mode mvp --lang id` | `sdlc init invoice-ai --mode prod --lang en` |
| `sdlc status` | `sdlc status — cek progres proyek sekarang` | `sdlc status — show current phase and blockers` |
| `sdlc next` | `sdlc next — lanjut ke fase berikutnya` | `sdlc next — advance to the next phase gate` |
| `sdlc review` | `sdlc review --roles architect,security,qa` | `sdlc review --roles architect,security,qa` |

### Direct Role Directives

| Directive | Bahasa Indonesia Prompt Example | English Prompt Example |
| :--- | :--- | :--- |
| **`role:pm`** | `role:pm Buat PRD lengkap untuk aplikasi AI pencatat keuangan pribadi.` | `role:pm Draft a PRD for a personal AI expense tracker.` |
| **`role:architect`** | `role:architect Susun arsitektur sistem, diagram Mermaid, dan tech stack dari PRD.` | `role:architect Design the system architecture, tech stack, and ADRs from the PRD.` |
| **`role:uiux`** | `role:uiux Buat user flow, wireframe, semua UI states, dan design tokens.` | `role:uiux Create user flows, screen wireframes, UI states, and design tokens.` |
| **`role:projm`** | `role:projm Pecah PRD, arsitektur, dan UI/UX menjadi task teknis berurutan.` | `role:projm Break down the PRD, architecture, and UI/UX into technical tasks.` |
| **`role:fullstack`** | `role:fullstack Kerjakan TASK-001 sampai TASK-003 (DB schema, migration, core API).` | `role:fullstack Implement TASK-001 through TASK-003 (DB schema, migrations, APIs).` |
| **`role:ai`** | `role:ai Bangun MCP server dan pipeline RAG lengkap dengan guardrails & evals.` | `role:ai Build the MCP server and RAG pipeline with guardrails and evals.` |
| **`role:qa`** | `role:qa Buat test plan, tulis automated tests, uji fungsional & reliability.` | `role:qa Create the test plan, add automated tests, and publish the QA report.` |
| **`role:security`** | `role:security --phase design Threat modeling arsitektur sebelum coding.`<br>`role:security --phase audit Audit OWASP, DDoS/malware, dan kontrol ISO 27001.` | `role:security --phase design Run STRIDE threat modeling on the architecture.`<br>`role:security --phase audit Audit OWASP, DDoS/malware, and ISO 27001 controls.` |
| **`role:devops`** | `role:devops --phase design Rancang strategi environment & blueprint CI/CD.`<br>`role:devops Buat Dockerfile, GitHub Actions CI/CD, dan release runbook.` | `role:devops --phase design Design environment topology and CI/CD blueprint.`<br>`role:devops Implement Dockerfiles, GitHub Actions CI/CD, and rollback runbook.` |

---

## Repository Structure

```text
dev-team-sdlc/
├── .github/
│   ├── release.yml                    # Categorized GitHub Release notes configuration
│   └── workflows/
│       ├── validate.yml               # CI validation for manifest, skills, links & scripts
│       └── auto-release.yml           # Automatic SemVer tagging, plugin.json sync & GitHub Release
├── plugin.json                        # Native Antigravity plugin manifest
├── AGENTS.md                          # Cross-tool shared operating protocol
├── rules/
│   └── AGENTS.md                      # Plugin-scoped rules (synced with root AGENTS.md)
├── references/
│   └── default-stack.md               # Customizable personal default tech stack (Hybrid mode)
├── assets/
│   └── logo.svg                       # Plugin icon
├── examples/
│   └── ai-expense-tracker/            # End-to-end worked case study (PRD -> Arch -> Security -> Tasks)
├── scripts/
│   ├── install.ps1                    # Windows installer (global & per-project, Junction or Copy)
│   ├── install.sh                     # macOS/Linux installer (global & per-project, Symlink or Copy)
│   ├── export-web-bundle.ps1          # Windows exporter for ChatGPT / Claude.ai / Gemini Gems
│   ├── export-web-bundle.sh           # macOS/Linux exporter (also used by Release CI)
│   ├── validate.py                    # Cross-platform manifest, skill & link validator
│   └── compute-next-version.py        # Conventional Commits SemVer calculator
└── skills/
    ├── sdlc-orchestrator/             # SKILL.md + command protocol & config template
    ├── product-manager/               # SKILL.md + PRD template
    ├── system-architect/              # SKILL.md + Architecture & ADR templates
    ├── ui-ux-engineer/                # SKILL.md + UI/UX spec template
    ├── project-manager/               # SKILL.md + Technical tasks template
    ├── fullstack-engineer/            # SKILL.md + Engineering checklist
    ├── ai-engineer/                   # SKILL.md + AI spec & eval rubric
    ├── qa-engineer/                   # SKILL.md + QA test plan & report template
    ├── devops-engineer/               # SKILL.md + Deployment & rollback runbook template
    └── cybersecurity-engineer/        # SKILL.md + Security review & ISO 27001/OWASP checklist
```

---

## Automated CI & Releases

Every push to `main` automatically runs two GitHub Actions workflows:

1. **Validate Plugin** ([`.github/workflows/validate.yml`](./.github/workflows/validate.yml)): Validates `plugin.json`, all 10 `SKILL.md` frontmatters & relative links, `README.md` links, Bash syntax, and web bundle export.
2. **Auto Release** ([`.github/workflows/auto-release.yml`](./.github/workflows/auto-release.yml)): Automatically tags and publishes a new GitHub Release with generated release notes and attaches `dev-team-sdlc-web-bundle.md` as a downloadable asset, using **Conventional Commits**:
   - `feat!:` or `BREAKING CHANGE:` → **Major** bump (`v2.0.0`)
   - `feat:` → **Minor** bump (`v1.1.0`)
   - `fix:`, `refactor:`, `perf:` → **Patch** bump (`v1.0.1`)
   - `docs:`, `chore:`, `ci:`, `style:`, `test:` → **No automatic release** (keeps GitHub Releases clean and meaningful).
   - Include `[skip release]` in any commit message to suppress a release, or trigger a manual release (`patch` / `minor` / `major`) anytime via **Actions → Auto Release → Run workflow**.
   - Automatically syncs `plugin.json`'s `"version"` field (`chore(release): vX.Y.Z [skip ci]`). Run `git pull` before making new local edits after a release so your local branch stays in sync with the bot's version bump.

---

## Customization, Updating & Uninstalling

- **Update your default tech stack**: Edit [`references/default-stack.md`](./references/default-stack.md).
- **Adjust shared rules or artifact conventions**: Edit [`rules/AGENTS.md`](./rules/AGENTS.md) and keep [`AGENTS.md`](./AGENTS.md) in sync.
- **Customize any specialist role**: Edit `skills/<role-name>/SKILL.md` or its templates under `skills/<role-name>/references/`.
- **Pull latest updates**: If installed via default Link/Junction mode, run `git pull` inside your cloned `dev-team-sdlc` folder—every linked tool receives updates immediately.
- **Uninstall**:
  - **Antigravity (Windows)**: `cmd /c rmdir "%USERPROFILE%\.gemini\config\plugins\dev-team-sdlc"` *(or delete the folder if installed with `-Copy`)*.
  - **Antigravity (macOS / Linux)**: `rm -rf ~/.gemini/config/plugins/dev-team-sdlc`.
  - **Codex / Claude Code / Cursor / Project**: Remove the linked/copied skill directories from `~/.agents/skills/`, `~/.claude/skills/`, `~/.cursor/skills/`, or `<project>/.agents/skills/`.

---

## Author & License

Created and maintained by **[satriowahyup](https://github.com/satriowahyup)**.
Licensed under the **MIT License** — see [LICENSE](./LICENSE).
