# Skill: Kanban workflow

## Trigger
When managing ongoing work with visible status tracking.

## Board columns
Backlog → In Progress → Needs Review → Done

## Rules
- WIP limit: max 2 cards In Progress at once
- Cards move to Needs Review when Ralph considers them done
- Cards move to Done only after human review
- Blocked cards get a BLOCKED label and a reason

## Each work session
1. Check Needs Review first — unblock the human reviewer
2. Pull the next Backlog item by priority
3. Move to In Progress, add today's date
4. Do the work using the do-work skill
5. Move to Needs Review, write a one-sentence summary for the reviewer

## Board file
`project/kanban.md` or GitHub Projects
