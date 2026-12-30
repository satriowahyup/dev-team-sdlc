# QA Test Plan & Verification Report — <Project Name>

- **Release Recommendation**: `GO` | `CONDITIONAL GO` | `NO-GO`
- **Rigor Mode**: `mvp` | `prod`
- **Owner**: QA Engineer (`role:qa`)
- **Inputs**: `01-prd.md`, `03-ui-ux-spec.md`, `04-tasks.md`
- **Executed On**: `<YYYY-MM-DD>`

## 1. Execution Summary
| Test Layer | Command Executed | Passed | Failed | Skipped | Notes |
| :--- | :--- | :---: | :---: | :---: | :--- |
| Unit Tests | `<cmd>` | 0 | 0 | 0 | ... |
| Integration / API | `<cmd>` | 0 | 0 | 0 | ... |
| E2E / UI | `<cmd>` | 0 | 0 | 0 | ... |
| Reliability / Load *(prod)* | `<cmd>` | 0 | 0 | 0 | ... |

## 2. Functional Requirement Verification Matrix
| Test ID | PRD Req | Scenario | Type | Result | Evidence / Notes |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `TC-001` | `FR-01` | Happy path ... | Auto / Manual | `Pass` | ... |
| `TC-002` | `FR-01` | Invalid input handling ... | Auto / Manual | `Pass` | ... |

## 3. Reliability & Non-Functional Checks
- [ ] Graceful error handling on downstream/API failure or timeout
- [ ] Idempotency / duplicate submission protection verified
- [ ] Boundary values, empty states, and concurrency behavior checked
- [ ] No unhandled promise rejections, uncaught exceptions, or console errors

## 4. Defect Log
| Bug ID | Severity | Title | Repro Steps | Expected vs. Actual | Owner |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `BUG-001` | `P0/P1/P2` | ... | 1. ... 2. ... | Expected ... / Got ... | `fullstack` / `ai` |

## 5. Gaps & Manual Verification Needed
- List any checks that could not run in this environment (e.g., live third-party webhook, production load test).

## 6. Handoff Summary
- **Verdict**: `GO` / `NO-GO` — `<1-sentence rationale>`
- **Blockers to Fix**: `BUG-XXX` (if any)
- **Recommended Next Step**: Fix blockers via `role:fullstack` / `role:ai`, or proceed to `role:security` and `role:devops`.
