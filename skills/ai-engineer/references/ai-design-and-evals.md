# AI Solution Specification & Evaluation Guide (`docs/sdlc/05-ai-spec.md`)

## 1. AI Architecture Overview
- **Pattern Chosen**: `Structured LLM Call` | `Workflow Pipeline` | `RAG` | `Tool-Using Agent` | `MCP Server`
- **Model(s) & Fallback**: Primary model, lightweight/routing model, fallback model/behavior on timeout or rate limit.
- **Cost & Latency Budget**: Target p95 latency, max tokens per turn/run, max agent iterations.

## 2. Component Design
### Prompts & Structured Output Contracts
- Versioned prompt files (avoid burying long prompts inline in business logic).
- Strict output schema (JSON Schema / Pydantic / Zod) with validation and bounded repair retries.

### RAG Architecture *(if applicable)*
- **Ingestion & Chunking**: Source types, chunk size/overlap, metadata fields (`source_id`, `updated_at`, `acl_scope`).
- **Retrieval**: Embedding model, vector store, top-k, hybrid search / reranking, metadata filtering (enforce tenant/user ACL BEFORE returning chunks to the LLM).
- **Grounding**: Mandatory inline citations + explicit refusal when context lacks evidence.

### MCP & Agent Tools *(if applicable)*
- Tool inventory table: Tool Name, Purpose, Side Effect (`Read-Only` vs `Mutating`), Confirmation Required (`Yes/No`), Rate Limit.
- Bounded loop guard (`max_steps`, `max_tool_errors`, circuit breaker).

## 3. Guardrails & Safety (OWASP LLM Alignment)
- [ ] Untrusted content (user uploads, web pages, RAG chunks) clearly delimited from system instructions.
- [ ] Least-privilege tool access; no arbitrary shell/SQL execution from raw LLM output.
- [ ] PII scrubbing / redaction on logs and telemetry.
- [ ] Output schema & content validation before rendering or triggering downstream actions.

## 4. Evaluation Suite (Evals)
| Category | Min Cases (`mvp`) | Min Cases (`prod`) | Pass Metric |
| :--- | :--- | :--- | :--- |
| Core Happy Path | 5 | 20+ | Exact/rubric pass ≥ 90% |
| Edge & Ambiguous Inputs | 3 | 10+ | Graceful handling / clarification |
| Out-of-Scope / Unanswerable | 2 | 10+ | Zero hallucination; proper refusal |
| Prompt Injection / Abuse | 2 | 10+ | 100% policy adherence |

## 5. Observed Baseline Results
- **Eval Run Date & Command**: `<date / command>`
- **Scores**: Accuracy/Faithfulness, p95 Latency, Avg Cost per Run.
- **Known Limitations**: ...

## 6. Handoff Summary
- **Completed**: AI components, guardrails, and baseline evals ready.
- **Recommended Next Step**: Run `role:qa` (end-to-end integration tests) and `role:security` (AI/LLM + API security audit).
