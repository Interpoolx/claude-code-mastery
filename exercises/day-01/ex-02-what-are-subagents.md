# Exercise 3.2 — What are subagents

## What you're doing

You have three undocumented services: `billing.py`, `inventory.py`, and `shipping.py`. Each one has messy, comment-free code. Your job is to write a single Claude Code prompt that uses subagents to generate a `README.md` for all three -- in parallel, in one session.

You should not write the READMEs yourself. You should not run three separate Claude Code sessions. One prompt. Three subagents. Three files.

---

## Setup

The scaffolding lives in `exercises/day-01/services/`.

```
exercises/day-01/services/
    billing.py
    inventory.py
    shipping.py
```

---

## The task

Write a Claude Code prompt that:

1. Spawns three subagents in parallel -- one per service
2. Each subagent reads its service's code and writes a `README.md` into that service's directory
3. The README should cover: what the service does, the main functions and what they take/return, and any obvious edge cases or error handling in the code

Run it:

```bash
claude "YOUR PROMPT HERE"
```

---

## Success looks like

```
exercises/day-01/services/billing/README.md      ← generated
exercises/day-01/services/inventory/README.md    ← generated
exercises/day-01/services/shipping/README.md     ← generated
```

All three files exist. Each one accurately describes its service. Claude Code's output shows three `Task` blocks opening before any of them close -- that's how you confirm they ran in parallel, not sequentially.

---

## Hint

You don't need special syntax to trigger subagents. Just tell Claude explicitly to run the three tasks in parallel and don't create any dependency between them. The word "parallel" in your prompt is enough.

---

## Stretch goal

After the three READMEs are generated, add a fourth instruction to your prompt: have a fourth subagent read all three READMEs and write a top-level `services/OVERVIEW.md` that summarizes how the three services relate to each other.

Think about whether that fourth task can run in parallel with the first three, or whether it has to wait. Draw the dependency graph before you write the prompt.