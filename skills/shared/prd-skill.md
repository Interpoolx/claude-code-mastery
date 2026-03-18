# Skill: Write a PRD

## Trigger
When asked to plan, spec, or define a feature or project.

## Steps
1. Ask: what problem does this solve? Who has it?
2. Ask: what does success look like? How will it be measured?
3. Ask: what is explicitly out of scope?
4. Read the codebase structure — what modules will this touch?
5. Draft the PRD using the template at `project/templates/prd-template.md`
6. Present draft. Ask: "Does this capture what you want to build?"
7. Refine until approved. Save to `project/docs/prd-[feature-name].md`

## Output
An approved PRD file saved to `project/docs/`.

## Notes
- Push back on vague goals — "make it better" is not a goal
- Acceptance criteria must be testable, not aspirational
- If scope is unclear, default to the smallest useful thing
