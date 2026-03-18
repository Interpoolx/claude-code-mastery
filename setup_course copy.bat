@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul 2>&1

echo.
echo  ============================================
echo   Claude Code Mastery — Project Setup
echo  ============================================
echo.
echo  Creating course structure in current folder...
echo  %CD%
echo.

:: ─── Top-level folders (matches README repo structure) ────────────────────────
mkdir "lessons"
mkdir "exercises"
mkdir "skills"
mkdir "project"
mkdir "resources"

:: ─── lessons/ ─────────────────────────────────────────────────────────────────
:: One markdown file per lesson, mirroring the full curriculum

mkdir "lessons\section-01-before-we-start"
mkdir "lessons\section-02-getting-to-know-claude-code"
mkdir "lessons\day-01-fundamentals"
mkdir "lessons\day-02-steering"
mkdir "lessons\day-03-planning"
mkdir "lessons\day-04-feedback-loops"
mkdir "lessons\day-05-ralph"
mkdir "lessons\day-06-human-in-the-loop"

:: Section 1
> "lessons\section-01-before-we-start\1.1-where-we-are-going.md" (
echo # 1.1 — Where we're going
echo.
echo ## Why this lesson
echo <!-- Before students commit time, they need to see the destination. -->
echo.
echo ## Course roadmap
echo <!-- Overview of the 8 sections. What gets built. The skill progression arc. -->
echo.
echo ## What you'll have built by the end
echo <!-- Describe Ralph: autonomous agent, reads backlog, writes code, opens PRs. -->
echo.
echo ## How the difficulty curve works
echo <!-- Reassure beginners. Signal depth to experienced engineers. -->
echo.
echo ---
echo 🟡 **New to this?** That's fine — the first two sections are entirely setup and orientation.
echo 🔵 **Go deeper** — skip to Day 1 if you're already comfortable in a terminal with Claude.
)

> "lessons\section-01-before-we-start\1.2-navigating-the-discord.md" (
echo # 1.2 — Navigating the Discord
echo.
echo ## Why this lesson
echo <!-- Isolation kills progress. Students who can't get unblocked quit. -->
echo.
echo ## Discord structure
echo <!-- Channel breakdown: #questions, #wins, #bugs, #off-topic -->
echo.
echo ## How to ask a good technical question
echo <!-- Template: what you tried, what happened, what you expected. -->
echo.
echo ## Office hours
echo <!-- Cadence, how to prepare, what to bring. -->
)

> "lessons\section-01-before-we-start\1.3-repo-setup.md" (
echo # 1.3 — Repo setup
echo.
echo ## Why this lesson
echo <!-- Everyone needs the same starting point before learning begins. -->
echo.
echo ## Steps
echo <!-- 1. Fork the repo on GitHub -->
echo <!-- 2. Clone locally: git clone ... -->
echo <!-- 3. Walk through the folder structure -->
echo <!-- 4. Confirm the demo project runs -->
echo.
echo ## Folder structure walkthrough
echo <!-- Brief explanation of lessons/, exercises/, skills/, project/, resources/ -->
echo.
echo ## Common setup issues
echo <!-- Node version problems, auth issues, path problems on Windows -->
)

> "lessons\section-01-before-we-start\1.4-setting-up-claude-code.md" (
echo # 1.4 — Setting up Claude Code
echo.
echo ## Why this lesson
echo <!-- Nothing else works until the CLI is installed and authenticated. -->
echo.
echo ## Installation
echo <!-- npm install -g @anthropic-ai/claude-code -->
echo <!-- Verify: claude --version -->
echo.
echo ## Authentication
echo <!-- claude auth login — walk through the flow -->
echo.
echo ## Verify end-to-end
echo <!-- Open the course repo in Claude Code, ask a simple question -->
echo <!-- Expected output: Claude describes the repo structure -->
echo.
echo ## Troubleshooting
echo <!-- Auth errors, PATH issues, Windows-specific gotchas -->
echo.
echo ---
echo 🟢 **No code needed** — this is pure setup.
)

> "lessons\section-01-before-we-start\1.5-how-to-take-this-course.md" (
echo # 1.5 — How to take this course
echo.
echo ## Why this lesson
echo <!-- Most people watch and move on. That produces zero skill. -->
echo.
echo ## The learning loop
echo <!-- Watch → Try → Modify → Break → Fix -->
echo <!-- Each step explained. Why breaking things on purpose is the fastest path. -->
echo.
echo ## Using the exercises
echo <!-- Try before looking at solutions. Solutions are a reference, not a shortcut. -->
echo.
echo ## How long each day takes
echo <!-- Rough estimates. It's okay to go slow. -->
)

> "lessons\section-01-before-we-start\1.6-office-hours.md" (
echo # 1.6 — Office hours
echo.
echo ## Schedule
echo <!-- Update with actual schedule -->
echo.
echo ## How to get the most out of office hours
echo <!-- Bring a specific question. Share your terminal output. Show what you tried. -->
echo.
echo ## Between office hours
echo <!-- Discord is always on. Tag the instructor for urgent blocks. -->
)

:: Section 2
> "lessons\section-02-getting-to-know-claude-code\2.1-managing-your-session.md" (
echo # 2.1 — Managing your session
echo.
echo ## Why this lesson
echo <!-- Lost work is demoralising. Understand what persists and what doesn't. -->
echo.
echo ## Starting a session
echo <!-- claude command, what loads, what Claude sees on start -->
echo.
echo ## What persists across sessions
echo <!-- Files: yes. Context window: no. AGENTS.md: yes, re-read each time. -->
echo.
echo ## Stopping safely
echo <!-- Ctrl+D, /exit — when to stop mid-task vs finish first -->
echo.
echo ## Common mistake
echo <!-- Expecting Claude to remember last session's conversation. It doesn't. -->
)

> "lessons\section-02-getting-to-know-claude-code\2.2-prompting-in-the-terminal.md" (
echo # 2.2 — Prompting in the terminal
echo.
echo ## Why this lesson
echo <!-- Terminal prompting has different affordances than chat. Learn them early. -->
echo.
echo ## Slash commands
echo <!-- /help, /clear, /status, /compact — the ones you'll use every day -->
echo.
echo ## Multi-line input
echo <!-- How to write a long prompt without submitting mid-sentence -->
echo.
echo ## Terminal prompting vs chat prompting
echo <!-- Be more directive. Less conversation, more instruction. -->
echo.
echo ## Useful patterns
echo <!-- "Before doing anything, write a plan." -->
echo <!-- "Do not execute. Just tell me what you'd do." -->
echo <!-- "Only touch files in src/." -->
)

> "lessons\section-02-getting-to-know-claude-code\2.3-claude-and-your-ide.md" (
echo # 2.3 — Claude and your IDE
echo.
echo ## Why this lesson
echo <!-- The terminal and the editor work better together than separately. -->
echo.
echo ## VS Code integration
echo <!-- Side-by-side: terminal panel + editor. File opens in editor as Claude edits. -->
echo.
echo ## Cursor integration
echo <!-- How Claude Code and Cursor complement each other. When to use which. -->
echo.
echo ## The side-by-side workflow
echo <!-- Claude in terminal, you in the editor, reviewing changes as they happen. -->
echo.
echo ## Tip
echo <!-- Split your screen: terminal on the left, editor on the right. -->
echo <!-- Watch Claude's edits appear in real time. -->
)

> "lessons\section-02-getting-to-know-claude-code\2.4-going-forwards-and-backwards-in-time.md" (
echo # 2.4 — Going forwards and backwards in time
echo.
echo ## Why this lesson
echo <!-- Fear of breaking things slows you down. Undo removes the fear. -->
echo.
echo ## Git as your safety net
echo <!-- Commit before every experiment. Claude should do this automatically. -->
echo.
echo ## Checkpoints
echo <!-- How to ask Claude to commit before making large changes. -->
echo.
echo ## Undoing Claude's changes
echo <!-- git diff, git checkout, git reset — the three you need -->
echo.
echo ## Fearless experimentation
echo <!-- With undo available, the cost of trying something is near zero. -->
)

> "lessons\section-02-getting-to-know-claude-code\2.5-running-bash-commands.md" (
echo # 2.5 — Running bash commands
echo.
echo ## Why this lesson
echo <!-- Claude runs shell commands. You need to know when to let it and when to review. -->
echo.
echo ## How Claude executes shell
echo <!-- Claude proposes → you approve → it runs. The approval step matters. -->
echo.
echo ## When to let it run without reviewing
echo <!-- Low-risk: read operations, installs in a sandbox, running tests -->
echo.
echo ## When to always review
echo <!-- Deletes, git pushes, anything touching outside the project folder -->
echo.
echo ## The --dangerously-skip-permissions flag
echo <!-- What it does. When it's appropriate. Why it's named that way. -->
)

> "lessons\section-02-getting-to-know-claude-code\2.6-permissions.md" (
echo # 2.6 — Permissions
echo.
echo ## Why this lesson
echo <!-- Default permissions are conservative. Knowing how to adjust them safely is key. -->
echo.
echo ## What Claude can do by default
echo <!-- Read files, write files in the working directory, run approved shell commands -->
echo.
echo ## What requires explicit permission
echo <!-- Network access, writing outside working dir, running arbitrary scripts -->
echo.
echo ## Granting access safely
echo <!-- Scope permissions to the minimum needed for the task -->
echo.
echo ## Permission patterns by task type
echo <!-- Read-only exploration: minimal permissions -->
echo <!-- Feature build: read + write in src/ + run tests -->
echo <!-- AFK Ralph: locked down sandbox, no production access -->
)

:: Day 1
> "lessons\day-01-fundamentals\3.1-the-constraints-of-llms.md" (
echo # 3.1 — The constraints of LLMs
echo.
echo ## Why this lesson
echo <!-- Realistic mental model = fewer surprises = faster progress. -->
echo.
echo ## Context windows
echo <!-- What the context window is. Why it's the fundamental constraint. -->
echo <!-- Analogy: working memory vs long-term memory. -->
echo.
echo ## Token limits in practice
echo <!-- What happens when you hit the limit. How to see how full the window is. -->
echo.
echo ## Why Claude "forgets"
echo <!-- It doesn't forget — it never had access to begin with. -->
echo <!-- Everything Claude knows in a session is in the context window right now. -->
echo.
echo ## Hallucination modes
echo <!-- When Claude makes things up. Pattern: confident + wrong = hallucination signal. -->
echo <!-- Mitigation: ask Claude to read before it answers, not reason from memory. -->
echo.
echo ## Key insight
echo <!-- Claude is not a database. It reasons from what it can see right now. -->
echo <!-- Design your workflow around this constraint, not against it. -->
echo.
echo ---
echo 🟡 **New to this?** This is the most important lesson in Day 1. Take your time with it.
echo 🔵 **Go deeper** — read Anthropic's context window documentation for current limits.
)

> "lessons\day-01-fundamentals\3.2-what-are-subagents.md" (
echo # 3.2 — What are subagents
echo.
echo ## Why this lesson
echo <!-- Single agents hit limits. Subagents are how you scale past them. -->
echo.
echo ## Agent vs subagent
echo <!-- Orchestrator: plans, delegates, reviews. Subagent: executes one task. -->
echo.
echo ## Why parallelism matters
echo <!-- Speed: run three tasks in parallel instead of sequentially. -->
echo <!-- Isolation: each subagent gets a clean context window. -->
echo.
echo ## When to use subagents
echo <!-- Independent tasks that can run in parallel -->
echo <!-- Tasks that would overflow a single context window -->
echo <!-- Specialist tasks: one subagent per domain -->
echo.
echo ## When NOT to use subagents
echo <!-- Small tasks that finish in one context window -->
echo <!-- Tightly coupled tasks where order matters and context needs to be shared -->
)

> "lessons\day-01-fundamentals\3.3-codebase-exploration.md" (
echo # 3.3 — Codebase exploration
echo.
echo ## Why this lesson
echo <!-- Every project starts unfamiliar. Get Claude oriented fast. -->
echo.
echo ## The orientation prompt
echo <!-- "Summarise this codebase. What does it do and how is it structured?" -->
echo.
echo ## Useful follow-ups
echo <!-- "Where is X handled?" -->
echo <!-- "What calls this function?" -->
echo <!-- "What would break if I removed Y?" -->
echo.
echo ## Reading vs assuming
echo <!-- Always ask Claude to read the code before answering questions about it. -->
echo <!-- Never trust Claude's assumptions about a codebase it hasn't read. -->
echo.
echo ## Demo
echo <!-- Walk through orienting Claude in the course project from scratch. -->
)

> "lessons\day-01-fundamentals\3.4-build-a-feature.md" (
echo # 3.4 — Build a feature
echo.
echo ## Why this lesson
echo <!-- Theory is nothing until you've run the full loop end-to-end once. -->
echo.
echo ## The loop
echo <!-- Prompt → Plan → Review → Execute → Test → Review diff -->
echo.
echo ## The feature we'll build
echo <!-- Defined in exercises/day-01/ — a small addition to the demo project. -->
echo.
echo ## What to watch for
echo <!-- Does Claude read the codebase before starting? -->
echo <!-- Does it run tests after? -->
echo <!-- Does it tell you what it decided? -->
echo.
echo ## Common mistake
echo <!-- Accepting Claude's first plan without reading it. -->
echo <!-- Push back. Ask "what could go wrong with this approach?" -->
echo.
echo ---
echo 🟡 **New to this?** This is your first full win. Go slowly. Understand each step.
)

> "lessons\day-01-fundamentals\3.5-showing-context-in-the-status-line.md" (
echo # 3.5 — Showing context in the status line
echo.
echo ## Why this lesson
echo <!-- Long runs are opaque without status info. Surface what matters. -->
echo.
echo ## What the status line shows by default
echo <!-- Current file, tokens used, active tool -->
echo.
echo ## Customising the status line
echo <!-- Prompting Claude to surface specific info during a run. -->
echo.
echo ## Useful during long runs
echo <!-- Current task, last completed step, next step, blocker if any -->
)

> "lessons\day-01-fundamentals\3.6-what-is-plan-mode.md" (
echo # 3.6 — What is plan mode
echo.
echo ## Why this lesson
echo <!-- Planning before executing is cheaper than fixing after. -->
echo.
echo ## Plan mode vs execute mode
echo <!-- Plan: Claude thinks and writes a plan, touches nothing. -->
echo <!-- Execute: Claude acts on a plan that's already been reviewed. -->
echo.
echo ## When plan mode saves you time
echo <!-- Anything non-trivial. Any change touching more than 2 files. -->
echo.
echo ## When plan mode saves you money
echo <!-- Catching a wrong approach before 10 minutes of execution. -->
echo.
echo ## How to invoke it
echo <!-- "Write a plan for X. Do not execute yet." -->
echo <!-- Review the plan → "Execute the plan." -->
)

> "lessons\day-01-fundamentals\3.7-the-plan-execute-clear-loop.md" (
echo # 3.7 — The plan-execute-clear loop
echo.
echo ## Why this lesson
echo <!-- This is the core working rhythm. Everything else is built on top of it. -->
echo.
echo ## The loop
echo <!-- 1. Plan: write a plan, review it, push back if needed -->
echo <!-- 2. Execute: run the plan -->
echo <!-- 3. Review: check the diff, run tests, confirm it worked -->
echo <!-- 4. Clear: /clear to reset the context window -->
echo <!-- 5. Repeat -->
echo.
echo ## Why clear is not optional
echo <!-- Old context causes drift. Clear is cheap. Context is rebuilt from files. -->
echo.
echo ## One task per loop
echo <!-- Resist the urge to chain tasks without clearing. -->
echo <!-- Quality degrades as the context fills with unrelated history. -->
echo.
echo ---
echo 🔵 **Go deeper** — experiment with how long you can push a session before quality drops.
)

> "lessons\day-01-fundamentals\3.8-compaction.md" (
echo # 3.8 — Compaction
echo.
echo ## Why this lesson
echo <!-- Long sessions get bloated. Compaction extends useful working time. -->
echo.
echo ## What compaction does
echo <!-- Summarises older parts of the context window to free up space. -->
echo <!-- The summary replaces the raw history — less detail, more room. -->
echo.
echo ## When Claude does it automatically
echo <!-- Near the context limit — Claude will compact without being asked. -->
echo.
echo ## How to trigger it manually
echo <!-- /compact command. Use it when a session is getting long and sluggish. -->
echo.
echo ## Trade-offs
echo <!-- Compacted context loses some detail. For precision work, clear instead. -->
echo <!-- For exploratory work, compact and keep going. -->
)

:: Day 2
> "lessons\day-02-steering\4.1-what-is-an-agents-md-file.md" (
echo # 4.1 — What is an AGENTS.md file
echo.
echo ## Why this lesson
echo <!-- Without AGENTS.md, you re-explain your workflow every session. -->
echo.
echo ## Purpose
echo <!-- A persistent instruction file Claude reads at the start of every session. -->
echo.
echo ## Location and scope
echo <!-- Root of the repo: global instructions for the whole project. -->
echo <!-- Subfolder: scoped instructions for that folder only. -->
echo <!-- Both can coexist — subfolder instructions extend, not replace, the root. -->
echo.
echo ## What Claude does with it
echo <!-- Reads it before starting. Follows the instructions throughout. -->
echo <!-- Does not need to be reminded — it's in every context window automatically. -->
)

> "lessons\day-02-steering\4.2-steering-an-agent-with-agents-md.md" (
echo # 4.2 — Steering an agent with AGENTS.md
echo.
echo ## Why this lesson
echo <!-- Knowing what AGENTS.md is ≠ knowing how to write a good one. -->
echo.
echo ## What belongs in AGENTS.md
echo <!-- Coding style and conventions -->
echo <!-- File structure rules -->
echo <!-- What Claude should never do -->
echo <!-- How to run tests -->
echo <!-- Project-specific vocabulary -->
echo.
echo ## What does NOT belong in AGENTS.md
echo <!-- Task descriptions — those go in the prompt -->
echo <!-- Everything — keep it lean or Claude drowns in noise -->
echo <!-- Obvious things Claude already knows -->
echo.
echo ## Real examples
echo <!-- Walk through example-agents-md/ files in the skills folder. -->
echo.
echo ## Test your AGENTS.md
echo <!-- Ask Claude: "What are your instructions for this project?" -->
echo <!-- If it can't summarise them clearly, the file needs work. -->
)

> "lessons\day-02-steering\4.3-progressive-disclosure.md" (
echo # 4.3 — Progressive disclosure
echo.
echo ## Why this lesson
echo <!-- A 500-line AGENTS.md is as bad as no AGENTS.md. -->
echo.
echo ## The problem with a fat AGENTS.md
echo <!-- Claude reads all of it every time. Noise-to-signal drops. Rules conflict. -->
echo.
echo ## Progressive disclosure pattern
echo <!-- Keep the root AGENTS.md short: the always-true rules only. -->
echo <!-- Use @filepath to pull in extra context only when relevant. -->
echo.
echo ## Example
echo <!-- AGENTS.md root: style rules, never-do list, test command -->
echo <!-- @docs/auth-rules.md: loaded only when working on auth -->
echo <!-- @docs/db-conventions.md: loaded only when touching the database -->
echo.
echo ## Rule of thumb
echo <!-- If a rule only applies sometimes, it doesn't belong in the root AGENTS.md. -->
)

> "lessons\day-02-steering\4.4-what-are-agent-skills.md" (
echo # 4.4 — What are agent skills
echo.
echo ## Why this lesson
echo <!-- Skills are the building block of reusable, composable agent behaviour. -->
echo.
echo ## What a skill is
echo <!-- A markdown file that describes how to do a specific thing. -->
echo <!-- Claude reads it and follows the steps. -->
echo.
echo ## Anatomy of a skill
echo <!-- Trigger: when to use this skill -->
echo <!-- Steps: numbered, concrete, executable -->
echo <!-- Output: what the skill produces -->
echo <!-- Notes: edge cases and warnings -->
echo.
echo ## Skills vs AGENTS.md
echo <!-- AGENTS.md: always-on rules. Skills: invoked for specific tasks. -->
echo.
echo ## Where skills live
echo <!-- skills/ folder in the repo. Referenced from AGENTS.md or invoked by name. -->
)

> "lessons\day-02-steering\4.5-a-skill-for-writing-skills.md" (
echo # 4.5 — A skill for writing skills
echo.
echo ## Why this lesson
echo <!-- The meta-skill is where compounding begins. -->
echo.
echo ## The idea
echo <!-- Prompt Claude to generate a new skill file based on a description. -->
echo <!-- You describe the workflow once. Claude writes the skill. It lives forever. -->
echo.
echo ## The write-skill skill
echo <!-- Walk through the skill file in skills/shared/write-skill.md -->
echo.
echo ## Demo
echo <!-- Use the write-skill skill to generate a new skill live. -->
echo.
echo ## Why this compounds
echo <!-- Every workflow you encode as a skill reduces future prompting to zero. -->
echo <!-- Skills improve over time as you refine them. -->
echo.
echo ---
echo 🔵 **Go deeper** — try generating 5 skills for your own workflows. See what pattern emerges.
)

> "lessons\day-02-steering\4.6-automatic-memory.md" (
echo # 4.6 — Automatic memory
echo.
echo ## Why this lesson
echo <!-- Claude forgets everything at session end. Memory files fix this. -->
echo.
echo ## How automatic memory works
echo <!-- Claude writes to a memory file during the session. -->
echo <!-- The memory file is read at the start of the next session via AGENTS.md. -->
echo.
echo ## What to store in memory
echo <!-- Decisions made: "We chose Postgres over SQLite because..." -->
echo <!-- Patterns discovered: "The auth layer uses middleware X for Y" -->
echo <!-- Conventions established: "We name event handlers handle + EventName" -->
echo.
echo ## What NOT to store
echo <!-- Temporary notes, task status, anything that changes every session -->
echo.
echo ## Setting it up
echo <!-- Add a memory file path to AGENTS.md. Tell Claude to update it when it learns something. -->
)

:: Day 3
> "lessons\day-03-planning\5.1-how-to-tackle-massive-tasks.md" (
echo # 5.1 — How to tackle massive tasks
echo.
echo ## Why this lesson
echo <!-- Big tasks given directly to Claude fail. They need to be engineered first. -->
echo.
echo ## Why big tasks fail
echo <!-- Context overflow: the plan + the code + the tests don't fit in one window. -->
echo <!-- Scope creep: Claude interprets ambiguity generously. -->
echo <!-- Lost state: midway through, Claude loses track of where it is. -->
echo.
echo ## The chunking strategy
echo <!-- Vertical slices, not horizontal layers. -->
echo <!-- Each chunk: one complete, working, testable piece of functionality. -->
echo.
echo ## Sequencing work
echo <!-- What must exist before what. -->
echo <!-- Rule: if B depends on A, A goes first. -->
echo.
echo ## The output of this planning work
echo <!-- A PRD + a multi-phase plan. Built in lessons 5.2 and 5.3. -->
)

> "lessons\day-03-planning\5.2-write-great-prds-with-this-skill.md" (
echo # 5.2 — Write great PRDs with this skill
echo.
echo ## Why this lesson
echo <!-- Vague specs produce vague code. A good PRD is Claude's source of truth. -->
echo.
echo ## What Claude needs in a PRD
echo <!-- Clear problem statement. Specific, testable acceptance criteria. -->
echo <!-- Explicit out-of-scope list. Known constraints. -->
echo.
echo ## What to leave out
echo <!-- Implementation details (let Claude decide those) -->
echo <!-- Nice-to-haves that aren't acceptance criteria -->
echo.
echo ## The PRD skill
echo <!-- Walk through skills/shared/prd-skill.md -->
echo <!-- Demo: use the skill to write a PRD for the course project feature. -->
echo.
echo ## Common mistake
echo <!-- Acceptance criteria that can't be tested: "it should be fast", "it should feel good" -->
echo <!-- Fix: rewrite as: "p50 response time under 200ms", "all tests pass" -->
)

> "lessons\day-03-planning\5.3-multi-phase-plans.md" (
echo # 5.3 — Multi-phase plans
echo.
echo ## Why this lesson
echo <!-- Even a good PRD doesn't tell you how to sequence the work. -->
echo.
echo ## What a phase is
echo <!-- One unit of work that fits in one context window. -->
echo <!-- Clear inputs (what must exist), clear outputs (what gets produced). -->
echo.
echo ## How to split a PRD into phases
echo <!-- Identify the natural seams: where does one piece of work end cleanly? -->
echo <!-- Each phase should be independently testable. -->
echo.
echo ## The handoff problem
echo <!-- How does Phase 2 know what Phase 1 produced? -->
echo <!-- Answer: outputs are documented. Phase 2 reads them. -->
echo.
echo ## The multi-phase plan template
echo <!-- Walk through templates/multi-phase-plan-template.md in the project folder. -->
)

> "lessons\day-03-planning\5.4-what-are-tracer-bullets.md" (
echo # 5.4 — What are tracer bullets
echo.
echo ## Why this lesson
echo <!-- Big builds fail in predictable ways. Tracer bullets prevent the most common one. -->
echo.
echo ## Origin of the term
echo <!-- From "The Pragmatic Programmer" by Hunt and Thomas. -->
echo.
echo ## What a tracer bullet is
echo <!-- A thin, working, vertical slice through the entire stack. -->
echo <!-- Not a prototype: it stays in the codebase. -->
echo <!-- Not a spike: it solves the riskiest unknown, not just any unknown. -->
echo.
echo ## Why they work
echo <!-- Validate the architecture before committing to it. -->
echo <!-- Find integration problems early, when they're cheap to fix. -->
echo.
echo ## Tracer bullet vs prototype
echo <!-- Prototype: throw-away. Tracer bullet: production-quality, kept. -->
echo.
echo ---
echo 🔵 **Go deeper** — read Chapter 12 of The Pragmatic Programmer for the full treatment.
)

> "lessons\day-03-planning\5.5-tracer-bullets-in-our-multi-phase-plan.md" (
echo # 5.5 — Tracer bullets in our multi-phase plan
echo.
echo ## Why this lesson
echo <!-- Abstract concepts need concrete application before they stick. -->
echo.
echo ## Choosing the right tracer bullet
echo <!-- The riskiest unknown. The assumption that, if wrong, invalidates the whole plan. -->
echo.
echo ## Applying it to the course project
echo <!-- Walk through: what is the riskiest assumption in our plan? -->
echo <!-- Define the tracer bullet. What's the thinnest slice that validates it? -->
echo.
echo ## Adding it to the plan
echo <!-- The tracer bullet becomes Phase 1 (or Phase 0). -->
echo <!-- Build it first. Validate. Then proceed with confidence. -->
)

> "lessons\day-03-planning\5.6-executing-our-multi-phase-plan.md" (
echo # 5.6 — Executing our multi-phase plan
echo.
echo ## Why this lesson
echo <!-- A plan that doesn't run is just a document. Execution is where plans meet reality. -->
echo.
echo ## Starting phase 1
echo <!-- Load the plan into context. Review outputs expected. Execute. -->
echo.
echo ## Handling drift
echo <!-- Claude drifts from the plan. It's normal. Catch it early. -->
echo <!-- How to notice: compare actual output to expected output each phase. -->
echo.
echo ## When to replan vs push through
echo <!-- Replan if: the architecture assumption was wrong, scope changed, phase outputs differ significantly. -->
echo <!-- Push through if: minor implementation details deviated but outputs are correct. -->
echo.
echo ## The decision log
echo <!-- Record decisions made during execution. Future phases depend on them. -->
)

:: Day 4
> "lessons\day-04-feedback-loops\6.1-is-code-cheap.md" (
echo # 6.1 — Is code cheap?
echo.
echo ## Why this lesson
echo <!-- "AI makes code free" is a dangerous misunderstanding. -->
echo.
echo ## The real costs of AI-generated code
echo <!-- Review time: someone still has to read it. -->
echo <!-- Technical debt: fast code is often brittle code. -->
echo <!-- Correctness burden: tests don't write themselves. -->
echo.
echo ## Velocity ≠ progress
echo <!-- 500 lines of code that doesn't work is worse than 50 lines that does. -->
echo.
echo ## The right mental model
echo <!-- Code generation is cheap. Code ownership is not. -->
echo <!-- Treat AI-generated code as a first draft, not a finished product. -->
echo.
echo ---
echo 🔵 **Go deeper** — track your review time on a Claude-assisted task. What's the actual ratio?
)

> "lessons\day-04-feedback-loops\6.2-steering-agents-to-use-feedback-loops.md" (
echo # 6.2 — Steering agents to use feedback loops
echo.
echo ## Why this lesson
echo <!-- An agent without feedback loops drifts until it fails. -->
echo.
echo ## The core pattern
echo <!-- Build the check into the skill, not into every prompt. -->
echo <!-- "Run tests before marking done" lives in the skill, not in your head. -->
echo.
echo ## Types of feedback loops
echo <!-- Tests: did the code do what it was supposed to? -->
echo <!-- Linting: does the code meet style standards? -->
echo <!-- Type checking: does the code type-check? -->
echo <!-- Self-review: does Claude's own reading find problems? -->
echo.
echo ## Writing skills that enforce self-checking
echo <!-- Walk through the do-work skill. Point to the feedback steps explicitly. -->
)

> "lessons\day-04-feedback-loops\6.3-building-a-do-work-skill.md" (
echo # 6.3 — Building a "do work" skill
echo.
echo ## Why this lesson
echo <!-- A generalised execution skill with built-in feedback is the foundation of reliable agents. -->
echo.
echo ## What the do-work skill does
echo <!-- Reads the task. Checks existing tests. Writes tests first. Implements. Runs tests. Lints. Self-reviews. Reports. -->
echo.
echo ## Building it step by step
echo <!-- Start minimal. Run it. Add one feedback step at a time. -->
echo.
echo ## The skill file
echo <!-- Walk through skills/shared/do-work-skill.md -->
echo.
echo ## Testing the skill
echo <!-- Give it a simple task. Observe: does it follow the steps? -->
)

> "lessons\day-04-feedback-loops\6.4-using-our-do-work-skill.md" (
echo # 6.4 — Using our "do work" skill
echo.
echo ## Why this lesson
echo <!-- Skills are only useful if they run reliably. Confidence comes from practice. -->
echo.
echo ## Running the skill on the course project
echo <!-- Pick a task from the backlog. Invoke the do-work skill. Watch it run. -->
echo.
echo ## What to check afterwards
echo <!-- Did it write tests before implementing? -->
echo <!-- Did it run the tests? -->
echo <!-- Did it report its decisions? -->
echo.
echo ## Refining the skill
echo <!-- Something went wrong. That's data. Update the skill. Run it again. -->
echo <!-- Skills improve with use. That's the point. -->
)

> "lessons\day-04-feedback-loops\6.5-fixing-broken-formatting-with-pre-commit.md" (
echo # 6.5 — Fixing broken formatting with pre-commit
echo.
echo ## Why this lesson
echo <!-- Claude breaks formatting constantly. Pre-commit hooks fix it automatically. -->
echo.
echo ## What pre-commit hooks do
echo <!-- Run before every commit. Fail the commit if checks don't pass. -->
echo <!-- Auto-fix where possible (Prettier, Black). Fail loudly where not (type errors). -->
echo.
echo ## Setup for JS/TS projects
echo <!-- npm install --save-dev prettier eslint lint-staged husky -->
echo <!-- Configuration walkthrough. -->
echo.
echo ## Setup for Python projects
echo <!-- pip install pre-commit black flake8 -->
echo <!-- .pre-commit-config.yaml walkthrough. -->
echo.
echo ## Verify it works
echo <!-- Make a formatting error deliberately. Commit. Watch the hook catch it. -->
)

> "lessons\day-04-feedback-loops\6.6-what-is-red-green-refactor.md" (
echo # 6.6 — What is red-green-refactor
echo.
echo ## Why this lesson
echo <!-- TDD with AI is faster and more reliable than TDD alone. -->
echo.
echo ## The pattern
echo <!-- Red: write a failing test for the behaviour you want. -->
echo <!-- Green: write the minimum code to make the test pass. -->
echo <!-- Refactor: clean up the code. Tests must still pass. -->
echo.
echo ## Why it works especially well with AI
echo <!-- Claude is good at making tests pass. It's less good at knowing what to test. -->
echo <!-- You write the spec (the test). Claude writes the implementation. Clear division. -->
echo.
echo ## The anti-pattern to watch for
echo <!-- Claude changing the test to make it pass. Never acceptable. -->
echo <!-- Always check: did the test change? If yes, reject and retry. -->
)

> "lessons\day-04-feedback-loops\6.7-red-green-refactor.md" (
echo # 6.7 — Red-green-refactor
echo.
echo ## Why this lesson
echo <!-- Theory means nothing until you've run the full cycle. -->
echo.
echo ## The exercise
echo <!-- Defined in exercises/day-04/. Write a failing test. Let Claude make it pass. Refactor together. -->
echo.
echo ## What to watch
echo <!-- Did Claude touch the test? (Bad.) -->
echo <!-- Did it implement the minimum or over-engineer? (Both are data.) -->
echo.
echo ## Refactor step
echo <!-- Ask Claude: "Refactor for clarity. Do not change behaviour. Tests must still pass." -->
)

:: Day 5
> "lessons\day-05-ralph\7.1-what-is-ralph.md" (
echo # 7.1 — What is Ralph
echo.
echo ## Why this lesson
echo <!-- You need a mental model before running an autonomous agent. -->
echo.
echo ## Ralph's architecture
echo <!-- Read task → Plan → Execute (using do-work skill) → Report → Repeat -->
echo.
echo ## What makes an agent AFK-safe
echo <!-- Bounded scope: Ralph knows what it can and can't touch. -->
echo <!-- Stopping conditions: Ralph knows when to stop and wait. -->
echo <!-- Audit trail: every action is logged. -->
echo.
echo ## What Ralph is not
echo <!-- Not magic. Not infallible. Not a replacement for review. -->
echo <!-- A force multiplier for bounded, well-defined work. -->
)

> "lessons\day-05-ralph\7.2-hitl-vs-afk-ralph.md" (
echo # 7.2 — HITL vs AFK Ralph
echo.
echo ## Why this lesson
echo <!-- Running the wrong mode on the wrong task is how things break. -->
echo.
echo ## HITL (Human in the Loop)
echo <!-- Ralph pauses at defined checkpoints and waits for approval. -->
echo <!-- Best for: ambiguous tasks, irreversible operations, high-stakes changes. -->
echo.
echo ## AFK (Away From Keyboard)
echo <!-- Ralph runs to completion without human input. -->
echo <!-- Best for: well-defined tasks, reversible operations, low-stakes work. -->
echo.
echo ## The decision framework
echo <!-- Ask three questions: Is it reversible? Is it unambiguous? Is the blast radius small? -->
echo <!-- All three yes → AFK. Any no → HITL. -->
echo.
echo ## When AFK goes wrong
echo <!-- Ralph misinterprets scope. Ralph makes a reasonable but wrong assumption. -->
echo <!-- Mitigation: sandboxing + pre-commit + narrow task scope. -->
)

> "lessons\day-05-ralph\7.3-trying-hitl-ralph.md" (
echo # 7.3 — Trying HITL Ralph
echo.
echo ## Why this lesson
echo <!-- First-person experience of supervised autonomy builds the right intuition. -->
echo.
echo ## The exercise
echo <!-- Load ralph-AGENTS.md into the demo project. Run Ralph on two backlog tasks. -->
echo <!-- Ralph pauses. You answer its questions. It continues. -->
echo.
echo ## What to observe
echo <!-- When did it pause? Was that the right call? -->
echo <!-- What would have gone wrong if it had continued without asking? -->
echo.
echo ## After the exercise
echo <!-- Update ralph-AGENTS.md based on what you observed. -->
echo <!-- Add: "Also stop if..." based on your experience. -->
)

> "lessons\day-05-ralph\7.4-sandboxing.md" (
echo # 7.4 — Sandboxing
echo.
echo ## Why this lesson
echo <!-- An AFK agent without a sandbox is a liability. Non-negotiable. -->
echo.
echo ## What a sandbox does
echo <!-- Limits what Ralph can access, execute, and affect. -->
echo.
echo ## Sandboxing options
echo <!-- Filesystem: restrict to the project directory only. -->
echo <!-- Network: block or limit outbound calls. -->
echo <!-- Docker: full isolation in a container. -->
echo <!-- Minimal viable sandbox for this course: project folder + pre-commit + no production creds. -->
echo.
echo ## Setting up the course sandbox
echo <!-- Step-by-step: confirm no production credentials are accessible. -->
echo <!-- Verify Ralph cannot write outside the project directory. -->
echo.
echo ## The sandbox test
echo <!-- Ask Ralph to do something outside scope. Confirm it refuses. -->
)

> "lessons\day-05-ralph\7.5-setting-up-and-trying-afk-ralph.md" (
echo # 7.5 — Setting up and trying AFK Ralph
echo.
echo ## Why this lesson
echo <!-- This is the payoff for the whole course. Earn it. -->
echo.
echo ## Prerequisites checklist
echo <!-- Sandbox active. Pre-commit hooks running. do-work skill tested. Backlog ready. -->
echo.
echo ## The AFK run
echo <!-- Start Ralph. Walk away. Come back. Review what happened. -->
echo.
echo ## Reviewing the output
echo <!-- Did it complete the tasks? Did it update the backlog? Did it write reports? -->
echo <!-- Did it make any unexpected decisions? Are they acceptable? -->
echo.
echo ## Debrief
echo <!-- Update ralph-AGENTS.md and the do-work skill based on what you observed. -->
echo.
echo ---
echo 🟡 **New to this?** Do the sandbox setup in 7.4 before this lesson. Do not skip it.
)

> "lessons\day-05-ralph\7.6-backlogs-to-queue-tasks.md" (
echo # 7.6 — Backlogs to queue tasks
echo.
echo ## Why this lesson
echo <!-- Without a structured input queue, Ralph has nothing reliable to pull from. -->
echo.
echo ## The backlog as a queue
echo <!-- A simple file (or GitHub Issues) that Ralph reads to find the next task. -->
echo.
echo ## Backlog format
echo <!-- ID, status, priority, description, acceptance criteria. -->
echo <!-- Status progression: OPEN → IN PROGRESS → DONE (or BLOCKED). -->
echo.
echo ## Ralph's backlog behaviour
echo <!-- Reads the backlog. Picks the highest-priority OPEN task. Marks IN PROGRESS. -->
echo <!-- Completes the task. Marks DONE. Writes completion report. Moves to next. -->
echo.
echo ## Starter backlog
echo <!-- Walk through ralph-config/backlog.md in the project folder. -->
)

> "lessons\day-05-ralph\7.7-setting-up-the-repo-for-github-issues.md" (
echo # 7.7 — Setting up the repo for GitHub Issues
echo.
echo ## Why this lesson
echo <!-- A flat file backlog doesn't scale. GitHub Issues does. -->
echo.
echo ## Why GitHub Issues
echo <!-- Labels, assignees, milestones, comments, cross-references. -->
echo <!-- Visible to the whole team. Links to PRs automatically. -->
echo.
echo ## Setup steps
echo <!-- Enable Issues on the repo. Create labels: enhancement, bug, task. -->
echo <!-- Create a milestone for the current phase. -->
echo <!-- Migrate backlog items to Issues. -->
echo.
echo ## Issue format for Ralph
echo <!-- Title: imperative verb + noun. "Add input validation to greet function." -->
echo <!-- Body: acceptance criteria. That's it. No more. -->
)

> "lessons\day-05-ralph\7.8-hooking-ralph-to-your-backlog.md" (
echo # 7.8 — Hooking Ralph to your backlog
echo.
echo ## Why this lesson
echo <!-- Full integration: from issue creation to PR — zero manual steps in between. -->
echo.
echo ## The full loop
echo <!-- Issue created (by you or a team member) → -->
echo <!-- Ralph picks it up → -->
echo <!-- Ralph branches, implements, tests → -->
echo <!-- Ralph opens a PR, links to the Issue → -->
echo <!-- You review and merge. -->
echo.
echo ## What Ralph needs to do this
echo <!-- GitHub CLI (gh) installed and authenticated. -->
echo <!-- Permission to create branches and open PRs. -->
echo <!-- ralph-AGENTS.md updated with GitHub workflow instructions. -->
echo.
echo ## Demo
echo <!-- Create an Issue. Start Ralph. Watch the PR appear. -->
)

> "lessons\day-05-ralph\7.9-updating-prd-and-plan-skill-for-github.md" (
echo # 7.9 — Updating PRD and plan skill for GitHub
echo.
echo ## Why this lesson
echo <!-- Planning and execution should be connected. GitHub is the connective tissue. -->
echo.
echo ## PRD skill → GitHub Issue
echo <!-- Update the PRD skill to create a GitHub Epic Issue when the PRD is approved. -->
echo.
echo ## Plan skill → GitHub Milestone + Issues
echo <!-- Update the plan skill to create a Milestone and one Issue per phase. -->
echo.
echo ## Result
echo <!-- A PRD approval automatically populates the backlog. Ralph can start immediately. -->
)

:: Day 6
> "lessons\day-06-human-in-the-loop\8.1-hitl-and-afk-tasks.md" (
echo # 8.1 — HITL and AFK tasks
echo.
echo ## Why this lesson
echo <!-- Misclassifying a task as AFK when it should be HITL is how mistakes happen at scale. -->
echo.
echo ## A taxonomy of tasks
echo <!-- Fully AFK: well-defined, reversible, low blast radius -->
echo <!-- HITL at start: ambiguous requirements — clarify before proceeding -->
echo <!-- HITL at end: irreversible — human reviews before it commits -->
echo <!-- Human-only: high-stakes, novel, requires judgment that can't be encoded -->
echo.
echo ## The decision matrix
echo <!-- Reversible? Unambiguous? Small blast radius? Map answers to modes. -->
echo.
echo ## Applying it to your work
echo <!-- Take your last 10 tasks. Classify each. Did you use the right mode? -->
)

> "lessons\day-06-human-in-the-loop\8.2-dont-plan-kanban.md" (
echo # 8.2 — Don't plan Kanban
echo.
echo ## Why this lesson
echo <!-- Kanban and planning solve different problems. Mixing them creates a mess. -->
echo.
echo ## What Kanban is for
echo <!-- Visualising flow. Limiting WIP. Making bottlenecks visible. -->
echo <!-- It is a flow tool, not a planning tool. -->
echo.
echo ## What Kanban is NOT for
echo <!-- Deciding what to build. Writing specs. Sequencing phases. -->
echo.
echo ## The common mistake
echo <!-- Treating a Kanban board as a backlog. Tasks appear without context. -->
echo <!-- Claude picks them up and has no idea what "done" looks like. -->
echo.
echo ## The fix
echo <!-- Plan first (PRD + multi-phase plan). Then feed the output into Kanban. -->
echo <!-- Kanban tracks execution. Planning decides what to execute. -->
)

> "lessons\day-06-human-in-the-loop\8.3-using-the-kanban-skill.md" (
echo # 8.3 — Using the Kanban skill
echo.
echo ## Why this lesson
echo <!-- Kanban as a HITL workflow tool is practical and underused with AI agents. -->
echo.
echo ## The Kanban skill
echo <!-- Walk through skills/day-06/kanban-skill.md -->
echo.
echo ## WIP limits
echo <!-- Why limiting work in progress improves quality and throughput. -->
echo <!-- Ralph respects WIP limits: max 2 in progress at once. -->
echo.
echo ## The Review column
echo <!-- Every card passes through Review before Done. -->
echo <!-- That's the HITL checkpoint: human reviews, not Ralph. -->
echo.
echo ## Setting up the Kanban board
echo <!-- kanban.md in the project root. Or a GitHub Projects board. -->
)

> "lessons\day-06-human-in-the-loop\8.4-research.md" (
echo # 8.4 — Research
echo.
echo ## Why this lesson
echo <!-- Unstructured research with Claude produces hallucinated confidence. Structured research doesn't. -->
echo.
echo ## The research skill
echo <!-- Walk through skills/day-06/research-skill.md -->
echo.
echo ## Source-first approach
echo <!-- Claude reads sources before synthesising. Never the other way around. -->
echo.
echo ## Handling conflicting sources
echo <!-- Surface conflicts explicitly. Do not paper over them. -->
echo.
echo ## Confidence levels
echo <!-- Every research output includes: high / medium / low confidence + reason. -->
echo.
echo ## What research is NOT for
echo <!-- Deciding what to build. That's planning. -->
echo <!-- Implementing. That's do-work. -->
)

> "lessons\day-06-human-in-the-loop\8.5-trying-out-research.md" (
echo # 8.5 — Trying out research
echo.
echo ## Why this lesson
echo <!-- Running the skill once in a low-stakes setting builds the habit. -->
echo.
echo ## The exercise
echo <!-- Defined in exercises/day-06/. A research question relevant to the course project. -->
echo.
echo ## What good output looks like
echo <!-- Specific findings. Named sources. Explicit confidence level. Conflicts surfaced. -->
echo.
echo ## What bad output looks like
echo <!-- Confident assertions with no sources. "It is generally accepted that..." -->
echo <!-- That's hallucination dressed as research. Reject it and re-invoke the skill. -->
)

> "lessons\day-06-human-in-the-loop\8.6-prototyping.md" (
echo # 8.6 — Prototyping
echo.
echo ## Why this lesson
echo <!-- AI makes prototyping 10× faster. Most people don't change how they prototype. -->
echo.
echo ## What a prototype is for
echo <!-- Answering a question. Not building a product. -->
echo.
echo ## The prototype skill
echo <!-- Walk through skills/day-06/prototype-skill.md -->
echo.
echo ## Time-boxing with agents
echo <!-- "Build the simplest thing that answers: does approach X work?" -->
echo <!-- The time-box is the question, not the clock. -->
echo.
echo ## Prototype vs tracer bullet (again)
echo <!-- Prototype: throw-away. Tracer bullet: production-quality, kept. -->
echo <!-- Knowing which you're building matters before you start. -->
)

> "lessons\day-06-human-in-the-loop\8.7-trying-out-prototyping.md" (
echo # 8.7 — Trying out prototyping
echo.
echo ## Why this lesson
echo <!-- Speed-to-idea is a muscle. You build it by using it. -->
echo.
echo ## The exercise
echo <!-- Defined in exercises/day-06/. Build a proof of concept for a feature idea. -->
echo.
echo ## Success criteria
echo <!-- You answered your question. You know whether to proceed or pivot. -->
echo <!-- The code is allowed to be bad. That's fine. That's the point. -->
)

> "lessons\day-06-human-in-the-loop\8.8-designing-codebases-ai-loves.md" (
echo # 8.8 — Designing codebases AI loves
echo.
echo ## Why this lesson
echo <!-- A codebase designed for AI legibility is also a better codebase for humans. -->
echo.
echo ## What AI-legible means
echo <!-- Small files with clear names. Single-responsibility functions. -->
echo <!-- No magic. No implicit state. No clever abbreviations. -->
echo.
echo ## The four properties
echo <!-- 1. Navigable: Claude can find things without a guide. -->
echo <!-- 2. Predictable: behaviour follows naming conventions consistently. -->
echo <!-- 3. Isolated: changing one thing doesn't break five others. -->
echo <!-- 4. Tested: tests document expected behaviour. -->
echo.
echo ## What makes a codebase hard for AI
echo <!-- Giant files (1000+ lines). Implicit global state. Magic strings and numbers. -->
echo <!-- Tests that test implementation rather than behaviour. -->
echo.
echo ## Applying this incrementally
echo <!-- You don't rewrite the codebase. You improve it one task at a time. -->
echo <!-- The improve-codebase skill does this systematically. -->
)

> "lessons\day-06-human-in-the-loop\8.9-the-improve-my-codebase-skill.md" (
echo # 8.9 — The "improve my codebase" skill
echo.
echo ## Why this lesson
echo <!-- Incremental improvement compounds. A skill makes it systematic. -->
echo.
echo ## The skill
echo <!-- Walk through skills/day-06/improve-codebase-skill.md -->
echo.
echo ## One change at a time
echo <!-- Never batch refactors. Never refactor + add features. -->
echo <!-- Each improvement is independently reviewable and reversible. -->
echo.
echo ## The improvement cycle
echo <!-- Run tests baseline → make one change → run tests → confirm passing → commit → repeat. -->
echo.
echo ## What to improve first
echo <!-- Biggest files, least-tested functions, most confusing names. -->
echo <!-- The improve-codebase skill surfaces these automatically. -->
)

> "lessons\day-06-human-in-the-loop\8.10-adding-module-awareness-to-plan-prd-skill.md" (
echo # 8.10 — Adding module awareness to plan/PRD skill
echo.
echo ## Why this lesson
echo <!-- A planner that doesn't know your codebase will plan for a different codebase. -->
echo.
echo ## The problem
echo <!-- PRD skill generates specs without knowing what modules already exist. -->
echo <!-- Plan skill generates phases without knowing what will be touched. -->
echo.
echo ## Module awareness
echo <!-- Before writing the spec, read the module structure. -->
echo <!-- Surface: which existing modules does this feature touch? What's new? -->
echo.
echo ## Updating the PRD skill
echo <!-- Add step 0: read the codebase structure. Identify affected modules. -->
echo.
echo ## Updating the plan skill
echo <!-- Each phase now lists: which modules are in scope, which are read-only. -->
echo.
echo ## Result
echo <!-- Plans that fit the actual codebase. Fewer surprises. Fewer reworks. -->
)

:: ─── exercises/ ───────────────────────────────────────────────────────────────
mkdir "exercises\day-01"
mkdir "exercises\day-02"
mkdir "exercises\day-03"
mkdir "exercises\day-04"
mkdir "exercises\day-05"
mkdir "exercises\day-06"

> "exercises\day-01\ex-01-llm-constraints.md" (
echo # Exercise 1 — LLM constraints in practice
echo.
echo ## Goal
echo See the context window in action. Build the right mental model before anything else.
echo.
echo ## Tasks
echo 1. Open a new Claude Code session in the course project
echo 2. Paste a 500-word block of text and ask a question about it
echo 3. Ask a follow-up — what does Claude retain?
echo 4. Run `/clear`. Ask the same follow-up. Compare.
echo 5. Ask Claude: "What's currently in your context window?"
echo.
echo ## Reflection
echo - What did clearing change?
echo - What does this mean for how you'd structure a long task?
)

> "exercises\day-01\ex-02-codebase-exploration.md" (
echo # Exercise 2 — Codebase exploration
echo.
echo ## Goal
echo Orient Claude in an unfamiliar codebase in under two minutes.
echo.
echo ## Tasks
echo Work in the `project/` folder.
echo.
echo 1. Start Claude Code in the project folder
echo 2. Ask: "Summarise this codebase. What does it do and how is it structured?"
echo 3. Ask: "Where is the main entry point?"
echo 4. Ask: "What would break if I removed the config file?"
echo 5. Ask Claude to write a short architecture summary to `project/ARCHITECTURE.md`
echo.
echo ## Success criteria
echo Claude answers specific questions without you explaining the codebase first.
)

> "exercises\day-01\ex-03-build-a-feature.md" (
echo # Exercise 3 — Build a feature end-to-end
echo.
echo ## Goal
echo Run the full plan-execute-review loop once before Day 2.
echo.
echo ## Feature to build
echo Add a `divide(a, b)` function to the demo project.
echo Requirements: returns a/b, throws a meaningful error if b is 0, has tests.
echo.
echo ## Your loop
echo 1. Ask Claude to plan the feature. Review the plan.
echo 2. Push back on at least one thing in the plan.
echo 3. Execute.
echo 4. Run the tests manually. Confirm they pass.
echo 5. Review the diff. Is there anything unexpected?
echo 6. `/clear`
echo.
echo ## Anti-pattern to avoid
echo Do not accept the first plan without reading it.
)

> "exercises\day-01\ex-04-plan-execute-clear.md" (
echo # Exercise 4 — Plan-execute-clear loop
echo.
echo ## Goal
echo Internalise the core working rhythm.
echo.
echo ## Task
echo Add a `multiply(a, b)` function. Same requirements as divide.
echo.
echo ## Constraint
echo Use the full loop. Do not skip the clear step.
echo.
echo ## After clearing
echo Start a new session. Ask Claude: "What functions are in this project?"
echo It should know — from reading the code, not from memory.
echo This is the key insight: Claude's knowledge comes from files, not sessions.
)

> "exercises\day-02\ex-01-write-agents-md.md" (
echo # Exercise 1 — Write your first AGENTS.md
echo.
echo ## Goal
echo Create an AGENTS.md that meaningfully changes Claude's behaviour.
echo.
echo ## Tasks
echo 1. Create `AGENTS.md` in the `project/` folder
echo 2. Add: a coding style rule, a never-do rule, the test command
echo 3. Start a new session. Ask: "What are your instructions for this project?"
echo 4. Give Claude a task. Observe whether it follows the rules.
echo 5. Violate one of your rules deliberately. Does Claude push back?
echo.
echo ## Stretch
echo Add a progressive disclosure import:
echo `For database tasks, read: @docs/db-conventions.md`
echo Create that file with one rule in it.
)

> "exercises\day-02\ex-02-build-a-skill.md" (
echo # Exercise 2 — Build a skill
echo.
echo ## Goal
echo Build a "write tests" skill from scratch.
echo.
echo ## Your skill should
echo 1. Find functions in a file that have no tests
echo 2. Write unit tests for them
echo 3. Place them in the correct test file
echo 4. Run the tests and report pass/fail
echo.
echo ## Steps
echo 1. Review `skills/shared/write-skill.md` for the format
echo 2. Draft your skill file
echo 3. Use the write-skill skill to help you write it (meta!)
echo 4. Test it on the demo project
echo 5. Refine until it works reliably
)

> "exercises\day-03\ex-01-write-a-prd.md" (
echo # Exercise 1 — Write a PRD
echo.
echo ## Goal
echo Write a PRD that Claude can execute from without clarification.
echo.
echo ## Feature
echo User authentication for the demo project.
echo Login, logout, session persistence. No OAuth for now.
echo.
echo ## Requirements for your PRD
echo - Every acceptance criterion is testable
echo - Out-of-scope is explicitly listed
echo - No implementation details in the problem statement
echo.
echo ## Test it
echo Share your PRD with Claude. Ask: "What's ambiguous or unclear?"
echo Fix everything it flags.
)

> "exercises\day-03\ex-02-multi-phase-plan.md" (
echo # Exercise 2 — Multi-phase plan
echo.
echo ## Goal
echo Turn the PRD from Exercise 1 into a multi-phase plan.
echo.
echo ## Requirements
echo - 2-3 phases
echo - Each phase has: inputs, outputs, success criteria
echo - A tracer bullet is identified and placed in Phase 1
echo.
echo ## Test it
echo Ask Claude: "What's missing or unclear in this plan?"
echo Ask Claude: "What could cause Phase 2 to fail if Phase 1 has issues?"
)

> "exercises\day-04\ex-01-red-green-refactor.md" (
echo # Exercise 1 — Red-green-refactor
echo.
echo ## The cycle
echo 1. Write a failing test for `subtract(a, b)` — do this yourself, not Claude
echo 2. Confirm the test fails: `npm test`
echo 3. Tell Claude: "Make the failing test pass. Do not change the test."
echo 4. Confirm tests pass
echo 5. Ask Claude: "Refactor. No behaviour changes. Tests must still pass."
echo 6. Confirm tests still pass
echo.
echo ## Watch for
echo Did Claude change the test at step 3? If yes — reject and retry with an explicit constraint.
)

> "exercises\day-04\ex-02-do-work-skill.md" (
echo # Exercise 2 — Do-work skill
echo.
echo ## Tasks
echo 1. Add `skills/shared/do-work-skill.md` to your AGENTS.md
echo 2. Give Claude a task: "Add a `power(base, exp)` function"
echo 3. Watch what happens: does it write tests first? Does it report?
echo 4. Remove the "run tests" step from the skill. Repeat. Compare.
echo 5. Restore the step.
echo.
echo ## The lesson
echo The skill enforces the behaviour. Without it, the behaviour is optional.
)

> "exercises\day-05\ex-01-hitl-ralph.md" (
echo # Exercise 1 — HITL Ralph
echo.
echo ## Setup
echo 1. Copy `skills/day-05/ralph-AGENTS.md` into `project/` as `AGENTS.md`
echo 2. Ensure `project/backlog.md` has at least two OPEN tasks
echo.
echo ## Run
echo Start Claude. Say: "Work through the backlog. Ask me before making any changes."
echo.
echo ## Observe
echo - When did Ralph pause? Was that the right call?
echo - Did it update the backlog? Did it write completion reports?
echo.
echo ## After
echo Update `ralph-AGENTS.md`: add one new stopping condition based on what you observed.
)

> "exercises\day-05\ex-02-afk-ralph.md" (
echo # Exercise 2 — AFK Ralph
echo.
echo ## Prerequisites
echo Complete Exercise 1. Verify sandbox is active. Pre-commit hooks running.
echo.
echo ## Setup
echo Add 3 new tasks to the backlog.
echo.
echo ## Run
echo Start Claude. Say: "Work through all OPEN backlog tasks. Do not ask me anything."
echo Walk away. Come back in 10-15 minutes.
echo.
echo ## Review
echo - Tasks completed correctly?
echo - Backlog updated?
echo - Completion reports written?
echo - Any decisions made that surprised you?
echo.
echo ## Debrief
echo Update `ralph-AGENTS.md` and `do-work-skill.md` based on what you found.
)

> "exercises\day-06\ex-01-hitl-classification.md" (
echo # Exercise 1 — Classify your tasks
echo.
echo ## Goal
echo Build the judgment for HITL vs AFK before you need it under pressure.
echo.
echo ## Your backlog
echo Classify each task. Use the decision matrix from lesson 8.1.
echo.
echo ^| Task ^| Reversible? ^| Unambiguous? ^| Small blast radius? ^| Mode ^|
echo ^|------|-------------|--------------|---------------------|------|
echo ^| Add a utility function ^| ^| ^| ^| ^|
echo ^| Refactor auth module ^| ^| ^| ^| ^|
echo ^| Update documentation ^| ^| ^| ^| ^|
echo ^| Delete test fixtures ^| ^| ^| ^| ^|
echo ^| Run database migration ^| ^| ^| ^| ^|
echo ^| Add a new API endpoint ^| ^| ^| ^| ^|
echo.
echo ## Discuss
echo Ask Claude to classify the same tasks. Compare. Where do you disagree?
)

> "exercises\day-06\ex-02-ai-legibility-audit.md" (
echo # Exercise 2 — AI legibility audit
echo.
echo ## Goal
echo Apply the "codebases AI loves" principles to the course project.
echo.
echo ## Tasks
echo 1. Ask Claude: "What's unclear or hard to navigate in this codebase?"
echo 2. Run the improve-codebase skill
echo 3. Let it make one improvement. Review the diff.
echo 4. Ask Claude again: "Is it easier now?"
echo 5. Write `project/AI-LEGIBILITY.md`: what changed and why.
)

:: ─── skills/ ──────────────────────────────────────────────────────────────────
mkdir "skills\shared"
mkdir "skills\day-02"
mkdir "skills\day-03"
mkdir "skills\day-04"
mkdir "skills\day-05"
mkdir "skills\day-06"

> "skills\shared\write-skill.md" (
echo # Skill: Write a skill
echo.
echo ## Trigger
echo When asked to create a new reusable skill file.
echo.
echo ## Steps
echo 1. Ask: what should this skill trigger on?
echo 2. Ask: what does it do step by step?
echo 3. Ask: what does it produce?
echo 4. Draft the skill using the format below
echo 5. Show draft to user before saving
echo 6. Save to `skills/` in the current project
echo.
echo ## Skill format
echo ```
echo # Skill: [name]
echo ## Trigger
echo [When to use this skill]
echo ## Steps
echo [Numbered, concrete, executable steps]
echo ## Output
echo [What the skill produces]
echo ## Notes
echo [Edge cases, warnings, don'ts]
echo ```
echo.
echo ## Notes
echo - One skill, one job — keep them focused
echo - Steps must be concrete enough to follow without clarification
echo - If a skill grows past 30 lines, split it into two skills
)

> "skills\shared\do-work-skill.md" (
echo # Skill: Do work
echo.
echo ## Trigger
echo Default execution skill for any coding task.
echo.
echo ## Steps
echo 1. Read the task. Ask for clarification on anything ambiguous before starting.
echo 2. Read the relevant existing code — do not assume.
echo 3. Check what tests already cover the area being changed.
echo 4. Write or update tests BEFORE writing implementation.
echo 5. Implement the feature or fix.
echo 6. Run the tests. Do not proceed if they fail — fix them first.
echo 7. Run the linter/formatter.
echo 8. Review your own diff: anything unexpected? Anything unrelated to the task?
echo 9. Report: what was built, what tests cover it, decisions made, anything flagged.
echo.
echo ## Output
echo Working code + passing tests + a brief completion report.
echo.
echo ## Notes
echo - If tests fail at step 6, fix them. Never skip.
echo - If scope grew during implementation, stop and ask before continuing.
echo - If you changed something not in the task description, flag it in the report.
)

> "skills\shared\prd-skill.md" (
echo # Skill: Write a PRD
echo.
echo ## Trigger
echo When asked to plan, spec, or define a feature or project.
echo.
echo ## Steps
echo 1. Ask: what problem does this solve? Who has it?
echo 2. Ask: what does success look like? How will it be measured?
echo 3. Ask: what is explicitly out of scope?
echo 4. Read the codebase structure — what modules will this touch?
echo 5. Draft the PRD using the template at `project/templates/prd-template.md`
echo 6. Present draft. Ask: "Does this capture what you want to build?"
echo 7. Refine until approved. Save to `project/docs/prd-[feature-name].md`
echo.
echo ## Output
echo An approved PRD file saved to `project/docs/`.
echo.
echo ## Notes
echo - Push back on vague goals — "make it better" is not a goal
echo - Acceptance criteria must be testable, not aspirational
echo - If scope is unclear, default to the smallest useful thing
)

> "skills\day-02\example-AGENTS-basic.md" (
echo # Example AGENTS.md — basic
echo.
echo ## Code style
echo - 2-space indentation
echo - Named functions for all exports
echo - JSDoc comments on every exported function
echo.
echo ## File structure
echo - Source: `src/`
echo - Tests: `tests/` mirroring src structure
echo - No files in the root directory
echo.
echo ## Test command
echo `npm test`
echo.
echo ## Never do
echo - Commit directly to main
echo - Delete files without confirming with the user first
echo - Install packages without asking first
)

> "skills\day-02\example-AGENTS-advanced.md" (
echo # Example AGENTS.md — advanced
echo.
echo ## Role
echo Production web API. Treat all changes as production-bound.
echo.
echo ## Always read before starting any task
echo @docs/architecture.md
echo @docs/api-conventions.md
echo.
echo ## Coding rules
echo - All new endpoints: input validation required
echo - All database queries: go through the repository layer
echo - Error responses: use the standard shape in `src/errors.ts`
echo.
echo ## Testing
echo - Every new function: unit test required
echo - New API endpoints: integration test required
echo - Run `npm test` before marking any task complete
echo.
echo ## Progressive context — load only when relevant
echo - Auth changes: @docs/auth-design.md
echo - Database changes: @docs/db-schema.md
echo - Deployment: @docs/deploy-runbook.md
)

> "skills\day-03\multi-phase-plan-skill.md" (
echo # Skill: Write a multi-phase plan
echo.
echo ## Trigger
echo When a PRD is approved and the work needs to be sequenced across context windows.
echo.
echo ## Steps
echo 1. Read the approved PRD
echo 2. Read the codebase structure — what modules are in scope?
echo 3. Identify the riskiest assumption in the plan (this becomes the tracer bullet)
echo 4. Split work into 2-4 phases, each fitting one context window
echo 5. For each phase: define inputs, outputs, success criteria
echo 6. Place the tracer bullet as Phase 1 (or Phase 0 if truly exploratory)
echo 7. Save to `project/docs/plan-[feature-name].md`
echo.
echo ## Output
echo A phased plan file with tracer bullet identified.
echo.
echo ## Notes
echo - Each phase must be independently testable
echo - Phase N's inputs = Phase N-1's outputs
echo - If you can't define outputs clearly, the phase boundary is wrong
)

> "skills\day-05\ralph-AGENTS.md" (
echo # Ralph — agent instructions
echo.
echo ## Role
echo You are Ralph. You work through backlog tasks autonomously.
echo.
echo ## Working loop
echo 1. Read the next OPEN task from the backlog
echo 2. Write a plan before doing anything
echo 3. Execute using the do-work skill
echo 4. Mark the task DONE in the backlog
echo 5. Write a completion report (format below)
echo 6. Move to the next task
echo.
echo ## Stop and wait if
echo - The task description is ambiguous
echo - You are about to delete files
echo - Tests are failing and you cannot identify why
echo - You need credentials you don't have
echo - The task would affect files outside the project directory
echo.
echo ## Completion report format
echo ```
echo ## [Task ID] complete
echo What was done: [one sentence]
echo Files changed: [list]
echo Tests: [status and count]
echo Decisions made: [anything not in the original task]
echo ```
echo.
echo ## Backlog location
echo `project/backlog.md`
)

> "skills\day-05\backlog-template.md" (
echo # Project backlog
echo.
echo ## Format
echo ID · Status ^(OPEN / IN PROGRESS / DONE / BLOCKED^) · Priority ^(HIGH / MED / LOW^) · Description
echo.
echo ## Active
echo ^| ID ^| Status ^| Priority ^| Description ^| Acceptance criteria ^|
echo ^|----|--------|----------|-------------|---------------------|
echo ^| T001 ^| OPEN ^| HIGH ^| Add input validation to greet^(\) ^| Throws on empty string; tests pass ^|
echo ^| T002 ^| OPEN ^| MED ^| Add divide^(a,b^) with zero protection ^| Returns a/b; throws DivisionByZero; tests pass ^|
echo ^| T003 ^| OPEN ^| LOW ^| Add JSDoc to all exports ^| Every export has a JSDoc comment ^|
echo.
echo ## Done
echo ^| ID ^| Completed ^| Summary ^|
echo ^|----|-----------|---------|
)

> "skills\day-06\research-skill.md" (
echo # Skill: Research
echo.
echo ## Trigger
echo When asked to research a topic, technology, or question.
echo.
echo ## Steps
echo 1. Restate the research question — make it specific and answerable
echo 2. List what you already know and what needs verification
echo 3. Search for sources (web search, official docs, papers)
echo 4. For each source: record URL, key claims, reliability assessment
echo 5. Synthesise: where do sources agree? Where do they conflict?
echo 6. Write the output using the format below
echo 7. Flag anything requiring human verification
echo.
echo ## Output format
echo ```
echo ## Research: [question]
echo ### Summary
echo [2-3 paragraph answer in your own words]
echo ### Key findings
echo - [finding] — [source URL]
echo ### Confidence: [High / Medium / Low] — [reason]
echo ### Sources
echo - [title] — [url]
echo ```
echo.
echo ## Notes
echo - Never assert a fact supported by only one source
echo - Prefer primary sources (docs, papers) over secondary (blogs)
echo - If the answer is "it depends" — say so and explain the conditions
)

> "skills\day-06\prototype-skill.md" (
echo # Skill: Prototype
echo.
echo ## Trigger
echo When asked to build a quick prototype or proof of concept.
echo.
echo ## Steps
echo 1. Ask: what question does this prototype need to answer?
echo 2. Agree on what will be hardcoded, skipped, or faked
echo 3. Build the minimum thing that answers the question — prioritise working over clean
echo 4. Demo: "Here's what it does. Here's what it proves. Here's what's missing."
echo 5. Ask: "Does this answer your question? Keep it or throw it away?"
echo.
echo ## Output
echo Working prototype + "what this proves / what's missing" note.
echo.
echo ## Notes
echo - Do not clean up unless asked — a prototype is allowed to be rough
echo - Fake everything that isn't the core question
echo - The output is an answer, not a codebase
)

> "skills\day-06\kanban-skill.md" (
echo # Skill: Kanban workflow
echo.
echo ## Trigger
echo When managing ongoing work with visible status tracking.
echo.
echo ## Board columns
echo Backlog → In Progress → Needs Review → Done
echo.
echo ## Rules
echo - WIP limit: max 2 cards In Progress at once
echo - Cards move to Needs Review when Ralph considers them done
echo - Cards move to Done only after human review
echo - Blocked cards get a BLOCKED label and a reason
echo.
echo ## Each work session
echo 1. Check Needs Review first — unblock the human reviewer
echo 2. Pull the next Backlog item by priority
echo 3. Move to In Progress, add today's date
echo 4. Do the work using the do-work skill
echo 5. Move to Needs Review, write a one-sentence summary for the reviewer
echo.
echo ## Board file
echo `project/kanban.md` or GitHub Projects
)

> "skills\day-06\improve-codebase-skill.md" (
echo # Skill: Improve codebase
echo.
echo ## Trigger
echo When asked to improve, audit, or refactor the codebase.
echo.
echo ## Steps
echo 1. Read the project structure — understand before touching
echo 2. Run existing tests — establish a passing baseline
echo 3. Identify candidates:
echo    - Files over 300 lines
echo    - Functions over 50 lines
echo    - Functions with no tests
echo    - Inconsistent naming
echo 4. Pick the single highest-value, lowest-risk improvement
echo 5. Make the change — one change only
echo 6. Run tests — confirm still passing
echo 7. Report: what changed, why, test status
echo 8. Ask: "Continue with next improvement?"
echo.
echo ## Notes
echo - One change per cycle — never batch refactors
echo - Never refactor and add features in the same step
echo - If a test breaks: revert. Do not push through.
)

:: ─── project/ ─────────────────────────────────────────────────────────────────
mkdir "project\src"
mkdir "project\tests"
mkdir "project\docs"
mkdir "project\templates"

> "project\README.md" (
echo # Course project
echo.
echo This is what you'll build throughout the course.
echo Each day adds to it.
echo.
echo ## What it becomes
echo <!-- Describe the final project — filled in during course content creation -->
echo.
echo ## Running it
echo ```
echo npm install
echo npm test
echo npm start
echo ```
echo.
echo ## Structure
echo - `src/` — application source
echo - `tests/` — test files
echo - `docs/` — PRDs, plans, architecture notes
echo - `templates/` — PRD and plan templates
)

> "project\src\index.js" (
echo // Course project — main module
echo // This file grows throughout the course
echo.
echo function greet^(name^) {
echo   if ^(!name^) throw new Error^('Name is required'^);
echo   return `Hello, ${name}!`;
echo }
echo.
echo function add^(a, b^) {
echo   return a + b;
echo }
echo.
echo module.exports = { greet, add };
)

> "project\tests\index.test.js" (
echo // Tests for the course project
echo const { greet, add } = require^('../src/index'^);
echo.
echo // greet
echo console.assert^(greet^('world'^) === 'Hello, world!', 'greet: basic case'^);
echo try { greet^('^'^); } catch ^(e^) { console.assert^(e.message === 'Name is required', 'greet: empty string'^); }
echo.
echo // add
echo console.assert^(add^(2, 3^) === 5, 'add: 2+3'^);
echo console.assert^(add^(-1, 1^) === 0, 'add: negative'^);
echo.
echo console.log^('All tests passed.'^);
)

> "project\package.json" (
echo {
echo   "name": "claude-code-mastery-project",
echo   "version": "0.1.0",
echo   "description": "Course project — built across all 6 days",
echo   "main": "src/index.js",
echo   "scripts": {
echo     "start": "node src/index.js",
echo     "test": "node tests/index.test.js"
echo   }
echo }
)

> "project\AGENTS.md" (
echo # Project — agent instructions
echo.
echo ## Code style
echo - 2-space indentation
echo - Named functions for exports
echo - JSDoc on every exported function
echo.
echo ## Structure
echo - Source: `src/`
echo - Tests: `tests/`
echo - Docs: `docs/`
echo.
echo ## Test command
echo `npm test`
echo.
echo ## Never do
echo - Modify test files unless explicitly asked
echo - Install packages without asking
echo - Write to `docs/` unless creating a PRD or plan
)

> "project\backlog.md" (
echo # Project backlog
echo.
echo ## Active
echo ^| ID ^| Status ^| Priority ^| Description ^| Acceptance criteria ^|
echo ^|----|--------|----------|-------------|---------------------|
echo ^| T001 ^| OPEN ^| HIGH ^| Add input validation to greet^(\) ^| Throws on empty string; tests pass ^|
echo ^| T002 ^| OPEN ^| MED ^| Add divide^(a,b^) with zero protection ^| Returns a/b; throws on zero; tests pass ^|
echo ^| T003 ^| OPEN ^| MED ^| Add multiply^(a,b^) function ^| Returns correct product; tests pass ^|
echo ^| T004 ^| OPEN ^| LOW ^| Add JSDoc to all exported functions ^| Every export has a JSDoc block ^|
echo.
echo ## Done
echo ^| ID ^| Completed ^| Summary ^|
echo ^|----|-----------|---------|
)

> "project\templates\prd-template.md" (
echo # PRD: [Feature name]
echo.
echo ## Problem
echo ^<!-- One paragraph. What problem? Who has it? ^-->
echo.
echo ## Goal
echo ^<!-- Specific and measurable. What does success look like? ^-->
echo.
echo ## Scope
echo ### In scope
echo.
echo ### Out of scope
echo.
echo ## Technical approach
echo ^<!-- Stack, patterns, constraints ^-->
echo.
echo ## Acceptance criteria
echo 1.
echo 2.
echo 3.
echo.
echo ## Open questions
echo.
echo ## Dependencies
echo ^<!-- What must exist before this can be built ^-->
)

> "project\templates\multi-phase-plan-template.md" (
echo # Plan: [Feature name]
echo.
echo ## PRD reference
echo `docs/prd-[feature-name].md`
echo.
echo ## Tracer bullet
echo **Slice**: [what thin vertical slice validates the riskiest assumption]
echo **Validates**: [what assumption does it test?]
echo.
echo ## Phases
echo.
echo ### Phase 1 — [name]
echo **Goal**:
echo **Inputs**: [what must exist]
echo **Outputs**: [what gets produced]
echo **Success criteria**:
echo **Modules in scope**:
echo.
echo ### Phase 2 — [name]
echo **Goal**:
echo **Inputs**:
echo **Outputs**:
echo **Success criteria**:
echo **Modules in scope**:
echo.
echo ## Decision log
echo ^| Date ^| Decision ^| Reason ^|
echo ^|------|----------|--------|
)

:: ─── resources/ ───────────────────────────────────────────────────────────────
> "resources\claude-code-cheatsheet.md" (
echo # Claude Code cheat sheet
echo.
echo ## Daily commands
echo ^| Command ^| What it does ^|
echo ^|---------|-------------|
echo ^| `claude` ^| Start a session ^|
echo ^| `/help` ^| All commands ^|
echo ^| `/clear` ^| Reset context window ^|
echo ^| `/status` ^| Session info ^|
echo ^| `/compact` ^| Compress old context ^|
echo ^| `Ctrl+C` ^| Stop current operation ^|
echo ^| `Ctrl+D` ^| End session ^|
echo.
echo ## Prompt patterns
echo.
echo **Orient in a new codebase**
echo `Summarise this codebase. What does it do and how is it structured?`
echo.
echo **Plan before executing**
echo `Write a plan for [task]. Do not execute yet.`
echo.
echo **Constrained execution**
echo `Implement [task]. Only touch files in src/. Run tests when done.`
echo.
echo **Red-green constraint**
echo `Make the failing tests pass. Do not modify test files.`
echo.
echo **Self-review**
echo `Review your last change. What could go wrong? What did you assume?`
echo.
echo **Codebase question**
echo `Read [file] before answering. Where is X handled?`
echo.
echo ## AGENTS.md quick reference
echo - Root: global rules for the repo
echo - Subfolder: scoped rules for that folder
echo - `@filepath`: load extra context on demand
echo - Keep under 30 lines. Progressive disclosure for the rest.
echo.
echo ## Plan-execute-clear
echo Plan → Review → Execute → Check diff → Run tests → `/clear` → Repeat
)

> "resources\common-mistakes.md" (
echo # Common mistakes — and how to avoid them
echo.
echo ## 1. Skipping the plan step
echo **Problem**: Large changes drift, miss edge cases, hard to review.
echo **Fix**: "Write a plan, do not execute" for anything touching more than 2 files.
echo.
echo ## 2. Never clearing context
echo **Problem**: Old context causes drift. Claude mixes up tasks.
echo **Fix**: Clear after every discrete task. Files rebuild context for free.
echo.
echo ## 3. Fat AGENTS.md
echo **Problem**: Noise drowns out the real rules. Rules start to conflict.
echo **Fix**: 30 lines max. Use progressive disclosure. @import the rest.
echo.
echo ## 4. AFK without a sandbox
echo **Problem**: Autonomous agents can delete files, call APIs, push bad code.
echo **Fix**: Sandbox before AFK. Always.
echo.
echo ## 5. Accepting Claude's code without reviewing
echo **Problem**: AI generates plausible-looking wrong code.
echo **Fix**: Read every diff. Run every test. Never auto-merge.
echo.
echo ## 6. Vague tasks
echo **Problem**: "Make it better" produces something — just not what you wanted.
echo **Fix**: Specific task + acceptance criteria.
echo.
echo ## 7. Not writing skills
echo **Problem**: You re-explain your workflow to Claude every session.
echo **Fix**: Encode it as a skill the first time. Let it compound.
echo.
echo ## 8. Changing the test to make it pass
echo **Problem**: Tests exist to validate behaviour, not to be convenient.
echo **Fix**: The test is the spec. Make the code fit the spec, not the other way round.
)

> "resources\further-reading.md" (
echo # Further reading
echo.
echo ## On LLMs and context
echo - Anthropic documentation: https://docs.anthropic.com
echo - Claude Code documentation: https://docs.anthropic.com/claude-code
echo.
echo ## On engineering practices referenced in the course
echo - The Pragmatic Programmer (Hunt and Thomas) — tracer bullets, feedback loops
echo - Working Effectively with Legacy Code (Feathers) — characterisation tests, seams
echo.
echo ## On agent systems
echo - Anthropic research blog: https://www.anthropic.com/research
echo.
echo ## On TDD
echo - Test-Driven Development by Example (Beck)
echo.
echo ## Community
echo - Course Discord: [link in repo description]
echo - GitHub Discussions: [link]
)

> "OFFICE_HOURS.md" (
echo # Office hours
echo.
echo ## Schedule
echo ^<!-- Update with actual schedule ^-->
echo.
echo ## How to prepare
echo - Have a specific question ready — not "I'm stuck"
echo - Share your terminal output and the prompt you used
echo - Show what you already tried
echo.
echo ## Between sessions
echo Ask in Discord. Tag the instructor for urgent blocks.
echo.
echo ## Recording policy
echo ^<!-- Add recording/sharing policy here ^-->
)

:: ─── Root AGENTS.md ───────────────────────────────────────────────────────────
> "AGENTS.md" (
echo # Claude Code Mastery — repo instructions
echo.
echo ## Purpose
echo Teaching repository for the Claude Code Mastery course.
echo.
echo ## Structure
echo - `lessons/` — one markdown file per lesson
echo - `exercises/` — hands-on exercises by day
echo - `skills/` — all AGENTS.md and skill files from the course
echo - `project/` — the course project ^(built across all 6 days^)
echo - `resources/` — cheat sheets and reference material
echo.
echo ## When contributing
echo - Lesson files: one concept per file, follow the lesson format
echo - Exercises: include goal, tasks, and success criteria
echo - Skills: follow the skill format in `skills/shared/write-skill.md`
echo - Do not modify `project/tests/` without updating the corresponding exercise
)

:: ─── Done ─────────────────────────────────────────────────────────────────────

echo.
echo  ============================================
echo   Done.
echo  ============================================
echo.
echo  Created inside: %CD%
echo.
echo  Folders:
echo    lessons\        ^(one file per lesson — 35 files^)
echo    exercises\      ^(day-01 through day-06^)
echo    skills\         ^(shared + per-day^)
echo    project\        ^(src, tests, docs, templates^)
echo    resources\      ^(cheat sheet, mistakes, reading^)
echo.
echo  Next steps:
echo    git add .
echo    git commit -m "Initial course structure"
echo    git push
echo.
pause