# Skill: Do work

## Trigger
Default execution skill for any coding task.

## Steps
1. Read the task. Ask for clarification on anything ambiguous before starting.
2. Read the relevant existing code — do not assume.
3. Check what tests already cover the area being changed.
4. Write or update tests BEFORE writing implementation.
5. Implement the feature or fix.
6. Run the tests. Do not proceed if they fail — fix them first.
7. Run the linter/formatter.
8. Review your own diff: anything unexpected? Anything unrelated to the task?
9. Report: what was built, what tests cover it, decisions made, anything flagged.

## Output
Working code + passing tests + a brief completion report.

## Notes
- If tests fail at step 6, fix them. Never skip.
- If scope grew during implementation, stop and ask before continuing.
- If you changed something not in the task description, flag it in the report.
