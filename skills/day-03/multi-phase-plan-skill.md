# Skill: Write a multi-phase plan

## Trigger
When a PRD is approved and the work needs to be sequenced across context windows.

## Steps
1. Read the approved PRD
2. Read the codebase structure — what modules are in scope?
3. Identify the riskiest assumption in the plan ^(this becomes the tracer bullet^)
4. Split work into 2-4 phases, each fitting one context window
5. For each phase: define inputs, outputs, success criteria
6. Place the tracer bullet as Phase 1 ^(or Phase 0 if truly exploratory^)
7. Save to `project/docs/plan-[feature-name].md`

## Output
A phased plan file with tracer bullet identified.

## Notes
- Each phase must be independently testable
- Phase N's inputs = Phase N-1's outputs
- If you can't define outputs clearly, the phase boundary is wrong
