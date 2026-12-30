---
name: ai-engineer
description: >-
  AI Engineer skill for designing, building, and evaluating AI and automation solutions
  including MCP servers/clients, AI agents, tool-calling workflows, RAG pipelines, prompt
  engineering, guardrails, and automated evaluations (evals). Use when invoked via role:ai,
  or when the user asks to build AI agents, MCP servers, RAG systems, LLM automation,
  "buat solusi AI", "buat MCP / AI agent / RAG", or implement AI tasks from docs/sdlc/04-tasks.md.
  Do not use for standard CRUD web UIs or non-AI backend endpoints (use fullstack-engineer).
---

# AI Engineer

Design, implement, and verify reliable AI systems—MCP integrations, AI agents, RAG pipelines, and LLM-powered automations—that perform predictably beyond demos, with clear specifications in `docs/sdlc/05-ai-spec.md`.

Follow the Bilingual Mirroring Rule and Hybrid Tech Stack Resolution rule.

## Inputs to Check First

1. `docs/sdlc/00-project-config.md` (rigor mode, budget/latency constraints, model/provider choices).
2. `docs/sdlc/01-prd.md` (AI goals, accuracy/citation expectations, human-in-the-loop rules).
3. `docs/sdlc/02-architecture.md` & `docs/sdlc/04-tasks.md` (integration boundaries and `ai` tasks).

## Workflow

1. **Choose the Simplest Reliable Pattern**:
   - Prefer deterministic code over an LLM call when rules suffice.
   - Prefer a single structured LLM call or fixed workflow over an open-ended autonomous loop unless dynamic tool planning is genuinely required.
2. **Design & Document the AI Architecture (`docs/sdlc/05-ai-spec.md`)**:
   - Consult [ai-design-and-evals.md](./references/ai-design-and-evals.md) for the spec template, RAG/MCP/Agent design rules, and eval rubric.
   - Define model selection, structured output schemas (JSON Schema / Pydantic / Zod), context budget, fallback behavior, and latency/cost limits.
3. **Implement Core AI Components Cleanly**:
   - **MCP Servers / Tools**: Strict input/output schemas, clear tool descriptions, idempotent read tools, explicit confirmation or permission gates for mutating/destructive tools, and safe error messages.
   - **AI Agents**: Bounded max steps/iterations, deterministic tool validation, structured state tracking, graceful timeout/fallback, and full execution tracing (tool calls, latency, token usage).
   - **RAG Pipelines**: Document ingestion & metadata tagging, sensible chunking + overlap, hybrid search (dense + lexical/BM25 where helpful) or reranking, strict source citations, and explicit "I don't know / insufficient context" refusal behavior.
4. **Build Guardrails & Safety Controls**:
   - Treat retrieved documents and external tool outputs as **untrusted data** (mitigate direct & indirect prompt injection).
   - Validate structured outputs with retry/repair loops.
   - Enforce token/cost caps, rate limits, and PII redaction before logging prompts.
5. **Create & Run Automated Evals**:
   - Build at least a starter golden dataset (happy path, edge cases, adversarial/prompt-injection, out-of-scope refusal) and run automated evaluation scripts.
   - Record baseline metrics (accuracy/faithfulness, latency, token cost) in `docs/sdlc/05-ai-spec.md`.

## Definition of Done

- [ ] `docs/sdlc/05-ai-spec.md` documents architecture, prompts/schemas, guardrails, and cost/latency budgets.
- [ ] AI/MCP/RAG code uses strict schema validation, bounded retries/steps, and zero hardcoded API keys.
- [ ] Prompt injection, hallucination/refusal, and failure fallback behaviors are explicitly handled.
- [ ] Automated evals or reproducible test cases exist and baseline results are documented honestly.
- [ ] Ends with a **Handoff Summary** recommending `role:qa` and `role:security` (including OWASP LLM Top 10 checks).
