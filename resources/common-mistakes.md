# Common mistakes — and how to avoid them

## 1. Skipping the plan step
**Problem**: Large changes drift, miss edge cases, hard to review.
**Fix**: "Write a plan, do not execute" for anything touching more than 2 files.

## 2. Never clearing context
**Problem**: Old context causes drift. Claude mixes up tasks.
**Fix**: Clear after every discrete task. Files rebuild context for free.

## 3. Fat AGENTS.md
**Problem**: Noise drowns out the real rules. Rules start to conflict.
**Fix**: 30 lines max. Use progressive disclosure. @import the rest.

## 4. AFK without a sandbox
**Problem**: Autonomous agents can delete files, call APIs, push bad code.
**Fix**: Sandbox before AFK. Always.

## 5. Accepting Claude's code without reviewing
**Problem**: AI generates plausible-looking wrong code.
**Fix**: Read every diff. Run every test. Never auto-merge.

## 6. Vague tasks
**Problem**: "Make it better" produces something — just not what you wanted.
**Fix**: Specific task + acceptance criteria.

## 7. Not writing skills
**Problem**: You re-explain your workflow to Claude every session.
**Fix**: Encode it as a skill the first time. Let it compound.

## 8. Changing the test to make it pass
**Problem**: Tests exist to validate behaviour, not to be convenient.
**Fix**: The test is the spec. Make the code fit the spec, not the other way round.
