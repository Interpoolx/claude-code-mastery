# Skill: Improve codebase

## Trigger
When asked to improve, audit, or refactor the codebase.

## Steps
1. Read the project structure — understand before touching
2. Run existing tests — establish a passing baseline
3. Identify candidates:
   - Files over 300 lines
   - Functions over 50 lines
   - Functions with no tests
   - Inconsistent naming
4. Pick the single highest-value, lowest-risk improvement
5. Make the change — one change only
6. Run tests — confirm still passing
7. Report: what changed, why, test status
8. Ask: "Continue with next improvement?"

## Notes
- One change per cycle — never batch refactors
- Never refactor and add features in the same step
- If a test breaks: revert. Do not push through.
