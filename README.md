# Claude Code Mastery
### *Stop prompting. Start engineering.*

> A free, open-source course that takes you from "I can use Claude" to "I build autonomous agents that work while I sleep."

---

## What this course is

This is not a collection of tips and tricks. It's a structured engineering curriculum built around one idea: **Claude Code is a platform, not a chatbot.** When you treat it that way, you stop fighting the tool and start multiplying your output.

By the end, you'll have built a fully autonomous agent -- **Ralph** -- that reads a backlog, writes code, and opens pull requests without you touching the keyboard.

**Who it's for:**
- Developers who want to go beyond copy-paste prompting
- Technical founders who want AI-native workflows
- Engineers curious about agentic systems and how they actually work in practice

**Prerequisites:** Basic programming literacy. You don't need to be a senior engineer, but you should be comfortable in a terminal.

**Cost:** Free. Forever. Fork it, share it, improve it.

---

## Learning arc

The course follows a deliberate progression. Every day builds directly on the previous one.

```
Literacy → Control → Scale → Autonomy
```

| Phase | What you gain |
|---|---|
| **Sections 1–2** -- Setup & Tool Fluency | You can work with Claude Code without friction |
| **Day 1** -- Fundamentals | You understand *why* it works, not just *how* |
| **Day 2** -- Steering | Claude does what you want, consistently |
| **Day 3** -- Planning | You can tackle projects that don't fit in one window |
| **Day 4** -- Feedback Loops | Your agents self-correct and stay on track |
| **Day 5** -- Ralph | Fully autonomous operation |
| **Day 6** -- Production Patterns | Workflows you'd actually ship |

---

## Full curriculum

<details>
<summary><strong>Section 1 -- Before We Start</strong> · Remove friction before day one</summary>

Students who struggle with setup quit early. This section gets everyone to a working environment before any learning happens.

| Lesson | What you'll do |
|---|---|
| 1.1 Where we're going | Course roadmap, what you'll build, how the skill curve works |
| 1.2 Navigating the Discord | Where to ask questions, office hours, how to get unblocked fast |
| 1.3 Repo setup | Clone the course repo, understand the folder structure |
| 1.4 Setting up Claude Code | Install the CLI, authenticate, verify it works end-to-end |
| 1.5 How to take this course | The watch → try → modify → break → fix learning loop |
| 1.6 Office hours | Schedule, how to ask a good technical question |

</details>

<details>
<summary><strong>Section 2 -- Getting to Know Claude Code</strong> · Tool fluency before you build anything real</summary>

Interface literacy. You can't build with a tool you're fighting.

| Lesson | What you'll do |
|---|---|
| 2.1 Managing your session | Starting, stopping, session persistence -- no more lost work |
| 2.2 Prompting in the terminal | Terminal prompting vs. chat prompting, slash commands |
| 2.3 Claude and your IDE | VS Code / Cursor integration, side-by-side workflow |
| 2.4 Going forwards and backwards in time | Checkpoints, undo, history navigation |
| 2.5 Running bash commands | How Claude executes shell, when to review vs. let it run |
| 2.6 Permissions | What Claude can/can't do by default, how to grant access safely |

</details>

<details>
<summary><strong>Day 1 -- Claude Code Fundamentals</strong> · The mental models everything else depends on</summary>

If you don't understand LLM constraints and the plan-execute loop, the rest of the course feels like magic tricks instead of engineering.

| Lesson | What you'll do |
|---|---|
| 3.1 The constraints of LLMs | Context windows, token limits, why Claude "forgets", hallucination modes |
| 3.2 What are subagents | Agent vs. subagent, task delegation, why parallelism matters |
| 3.3 Codebase exploration | How to orient Claude in an unfamiliar codebase fast |
| 3.4 Build a feature | End-to-end: prompt → plan → code → review. Your first full win. |
| 3.5 Showing context in the status line | Status bar tricks, surfacing useful info during long runs |
| 3.6 What is plan mode | Plan vs. execute modes, when each one saves you time (and money) |
| 3.7 The plan-execute-clear loop | The core working rhythm for all serious agent work |
| 3.8 Compaction | Why context compaction matters and how to use it for longer sessions |

</details>

<details>
<summary><strong>Day 2 -- Steering</strong> · Move from "Claude does stuff" to "Claude does what I want"</summary>

Persistent control. This day is about making your intent survive across sessions.

| Lesson | What you'll do |
|---|---|
| 4.1 What is an AGENTS.md file | Purpose, location, scope -- the steering mechanism explained |
| 4.2 Steering an agent with AGENTS.md | Writing effective AGENTS.md files, real examples from real projects |
| 4.3 Progressive disclosure | Keeping AGENTS.md lean with layered context -- it scales |
| 4.4 What are agent skills | Skills as reusable instruction units, anatomy of a skill |
| 4.5 A skill for writing skills | The meta-skill: prompt Claude to generate its own skills |
| 4.6 Automatic memory | How Claude persists learnings across sessions |
| 4.7 Skills in the wild ★ | The 9 skill types worth building, what separates good skills from dead ones, and how to distribute them at scale |

> ★ **Guest lesson** -- Adapted from a post by Thariq ([@trq212](https://x.com/trq212)), engineer at Anthropic, based on patterns from hundreds of skills in active internal use. [Original post →](https://x.com/trq212/status/2033949937936085378)

</details>

<details>
<summary><strong>Day 3 -- Planning</strong> · Tackle work that's too big for one context window</summary>

The engineering discipline of breaking down massive tasks. Most people skip this. Their agents drift.

| Lesson | What you'll do |
|---|---|
| 5.1 How to tackle massive tasks | Why big tasks fail, chunking strategy, how to sequence work |
| 5.2 Write great PRDs with this skill | PRD structure that gives Claude what it needs to execute well |
| 5.3 Multi-phase plans | Deliberately splitting work across context windows |
| 5.4 What are tracer bullets | Thin vertical slices and why they de-risk big builds |
| 5.5 Tracer bullets in our multi-phase plan | Applying the concept to the course project |
| 5.6 Executing our multi-phase plan | Running the plan, handling drift, and replanning when needed |

</details>

<details>
<summary><strong>Day 4 -- Feedback Loops</strong> · Build the rails that keep Claude on track</summary>

Without feedback loops, agents drift. This day is about wiring in self-correction at every level.

| Lesson | What you'll do |
|---|---|
| 6.1 Is code cheap? | The real cost of AI-generated code: review burden, debt, correctness |
| 6.2 Steering agents to use feedback loops | Writing skills that enforce self-checking behavior |
| 6.3 Building a "do work" skill | Step-by-step: create a generalist execution skill |
| 6.4 Using our "do work" skill | Run it on the course project, build confidence in the pattern |
| 6.5 Fixing broken formatting with pre-commit | Pre-commit hooks, linting, auto-fix -- code quality on autopilot |
| 6.6 What is red-green-refactor | TDD philosophy adapted for AI-assisted development |
| 6.7 Red-green-refactor | Apply the full TDD cycle with Claude doing the coding |

</details>

<details>
<summary><strong>Day 5 -- Ralph</strong> · Fully autonomous operation</summary>

The big step. Ralph is an agent running jobs without a human watching. This day builds the capability -- and the safety judgment to use it responsibly.

| Lesson | What you'll do |
|---|---|
| 7.1 What is Ralph | Architecture overview, what makes an agent safe to run AFK |
| 7.2 HITL vs. AFK Ralph | When to keep a human in the loop vs. when to let it run |
| 7.3 Trying HITL Ralph | Hands-on supervised autonomous run -- your first taste |
| 7.4 Sandboxing | Why sandboxing matters and how to set it up before going AFK |
| 7.5 Setting up and trying AFK Ralph | Full unsupervised run. The big moment. |
| 7.6 Backlogs to queue tasks | Using a backlog as the input queue for Ralph |
| 7.7 Setting up the repo for GitHub Issues | Connecting your code repo to an issue tracker |
| 7.8 Hooking Ralph to your backlog | Full integration: issue → agent → PR |
| 7.9 Updating PRD and plan skill for GitHub | Making your planning skills GitHub-aware |

</details>

<details>
<summary><strong>Day 6 -- Human in the Loop Patterns</strong> · From impressive demos to things you'd actually ship</summary>

Advanced patterns for production-grade agent workflows.

| Lesson | What you'll do |
|---|---|
| 8.1 HITL and AFK tasks | A taxonomy of tasks -- which ones need human checkpoints |
| 8.2 Don't plan Kanban | Why Kanban ≠ planning and when each one is the right tool |
| 8.3 Using the Kanban skill | Kanban as a practical HITL workflow tool |
| 8.4 Research | How to structure Claude for deep, reliable research tasks |
| 8.5 Trying out research | Hands-on research run with the skill |
| 8.6 Prototyping | Agent-driven rapid prototyping patterns |
| 8.7 Trying out prototyping | Build something new fast -- speed-to-idea in practice |
| 8.8 Designing codebases AI loves | File structure, naming, modularity for long-term AI legibility -- cross-reference the skill taxonomy from lesson 4.7 |
| 8.9 The "improve my codebase" skill | A skill that audits and refactors your codebase incrementally |
| 8.10 Adding module awareness to plan/PRD skill | Making your planner codebase-aware -- full integration |

</details>

---

## How every lesson is structured

Lessons follow a consistent format so you always know where you are:

1. **The why** -- one or two sentences on what problem this solves
2. **The concept** -- just enough theory to understand what you're doing
3. **Live demo** -- instructor goes first
4. **You do it** -- student exercise with the course repo
5. **Common mistakes** -- two or three pitfalls called out explicitly

---

## Accessibility flags

Throughout the course, lessons are tagged to help you navigate at your level:

| Flag | Meaning |
|---|---|
| 🟡 **New to this?** | Appears at the start of harder lessons with extra scaffolding |
| 🔵 **Go deeper** | Points experienced engineers toward advanced edge cases |
| 🟢 **No code needed** | Marks lessons that non-technical builders can follow without writing code |

---

## Repo structure

```
/
├── lessons/          # Video companion notes, one file per lesson
├── exercises/        # Hands-on exercises, numbered by day
├── skills/           # All AGENTS.md and skill files from the course
├── project/          # The course project (what you'll actually build)
└── resources/        # Reference docs, cheat sheets, further reading
```

---

## Contributing

Found something wrong? Want to add a lesson, improve an exercise, or translate the course? All contributions are welcome.

1. Fork the repo
2. Create a branch: `git checkout -b improve/lesson-name`
3. Make your changes with a clear commit message
4. Open a PR -- describe what you changed and why

For substantial changes, open an issue first so we can align before you invest the time.

---

## Community

Questions, stuck moments, and wins all go in the Discord. Link in the repo description.

Office hours are listed in `OFFICE_HOURS.md`. Come with a specific question -- you'll get a better answer faster.

---

## Credits & further reading

Some lessons in this course are adapted from publicly available writing by practitioners in the field. Full credit and links to original sources are included in each lesson.

| Author | Lesson adapted from | Original source |
|---|---|---|
| **Thariq** -- [@trq212](https://x.com/trq212), Anthropic | [4.7 -- Skills in the wild](https://github.com/Interpoolx/claude-code-mastery/blob/main/lessons/day-02-steering/4.7-skills-in-the-wild.md) | [X post](https://x.com/trq212/status/2033949937936085378) |

These authors did not contribute to this repo directly -- their public writing was simply too good not to teach from. If you're one of them and want something changed or removed, open an issue.

---

## Found something worth adding?

If you come across a great article, X post, skill example, or write-up about Claude Code in the wild -- share it. The goal is to keep this repo updated with the best publicly available knowledge as the ecosystem matures.

Drop a link by [opening an issue](../../issues/new) with the tag `resource` and a sentence on why it's worth including. If it's a good fit, it'll go in as a lesson or a resource reference.

---

## License

MIT. Use it, fork it, remix it, teach with it. Attribution appreciated but not required.

---

*Built by people who got tired of prompting and decided to start engineering.*