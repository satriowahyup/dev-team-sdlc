# Fullstack Engineering Checklist

## Database & Migrations
- [ ] Primary keys, foreign keys, `NOT NULL`, and unique constraints defined at DB level.
- [ ] Indexes added for foreign keys and frequent query filters/sorts.
- [ ] Migrations are idempotent/reversible and separated from seed data.
- [ ] Sensitive fields (passwords, tokens, PII) hashed or encrypted appropriately.

## Backend & API
- [ ] Request params, query strings, and payloads validated with strict schemas.
- [ ] Server-side AuthN + AuthZ (including object-level ownership checks against IDOR).
- [ ] Consistent error envelope (`code`, `message`, optional `details`) with proper HTTP status codes.
- [ ] Pagination/limits enforced on list endpoints; timeouts set on outbound HTTP calls.
- [ ] Environment variables validated at startup; `.env.example` kept up to date.

## Frontend
- [ ] All 5 UI states implemented: Loaded, Loading, Empty, Error, Success/Feedback.
- [ ] Forms show inline validation and disable duplicate submissions while pending.
- [ ] Accessible semantic elements, labels, contrast, and keyboard usability verified.
- [ ] Zero secret keys or sensitive server-only data exposed to client bundles.

## Verification
- [ ] Linter & typechecker pass cleanly.
- [ ] Core unit/integration tests added for business logic and edge cases.
- [ ] Build succeeds without warnings that break production bundles.
