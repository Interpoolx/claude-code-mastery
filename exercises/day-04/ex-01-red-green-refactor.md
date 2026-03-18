# Exercise 1 — Red-green-refactor

## The cycle
1. Write a failing test for `subtract^(a, b^)` — do this yourself, not Claude
2. Confirm the test fails: `npm test`
3. Tell Claude: "Make the failing test pass. Do not change the test."
4. Confirm tests pass
5. Ask Claude: "Refactor. No behaviour changes. Tests must still pass."
6. Confirm tests still pass

## Watch for
Did Claude change the test at step 3? If yes — reject and retry with an explicit constraint.
