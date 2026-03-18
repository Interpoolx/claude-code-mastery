# Example AGENTS.md — advanced

## Role
Production web API. Treat all changes as production-bound.

## Always read before starting any task
@docs/architecture.md
@docs/api-conventions.md

## Coding rules
- All new endpoints: input validation required
- All database queries: go through the repository layer
- Error responses: use the standard shape in `src/errors.ts`

## Testing
- Every new function: unit test required
- New API endpoints: integration test required
- Run `npm test` before marking any task complete

## Progressive context — load only when relevant
- Auth changes: @docs/auth-design.md
- Database changes: @docs/db-schema.md
- Deployment: @docs/deploy-runbook.md
