# Claude Code cheat sheet

## Daily commands
^^| Command ^^| What it does ^^|
^^|---------|-------------|
^^| `claude` ^^| Start a session ^^|
^^| `/help` ^^| All commands ^^|
^^| `/clear` ^^| Reset context window ^^|
^^| `/status` ^^| Session info ^^|
^^| `/compact` ^^| Compress old context ^^|
^^| `Ctrl+C` ^^| Stop current operation ^^|
^^| `Ctrl+D` ^^| End session ^^|

## Prompt patterns

**Orient in a new codebase**
`Summarise this codebase. What does it do and how is it structured?`

**Plan before executing**
`Write a plan for [task]. Do not execute yet.`

**Constrained execution**
`Implement [task]. Only touch files in src/. Run tests when done.`

**Red-green constraint**
`Make the failing tests pass. Do not modify test files.`

**Self-review**
`Review your last change. What could go wrong? What did you assume?`

**Codebase question**
`Read [file] before answering. Where is X handled?`

## AGENTS.md quick reference
- Root: global rules for the repo
- Subfolder: scoped rules for that folder
- `@filepath`: load extra context on demand
- Keep under 30 lines. Progressive disclosure for the rest.

## Plan-execute-clear
Plan → Review → Execute → Check diff → Run tests → `/clear` → Repeat
