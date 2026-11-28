---
name: ez-auto
license: MIT
description: "Auto Pipeline. Runs the thinking half in order, idea, founder review, spec, then plan, using stated decision rules, and brings only the decisions that need the owner as one batch. Stops before brand and build. Use for: run the planning phase, take me from idea to plan, autopilot the first steps, ez-auto."
disable-model-invocation: true
---

# /ez-auto: Auto Pipeline

> **In plain English:** Instead of running four roles one by one and answering small questions all day, this runs them back to back. It asks you the questions only you can answer, makes the low-risk calls itself and writes them down, and brings the big decisions to you in one list.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
```

No shell? Run the four roles one after another in this chat and keep the decision list yourself.

## Reads

00-start.md. If it is missing, run /ez-start first. Read the project if code exists.

## What runs

In order: /ez-idea, /ez-founder, /ez-spec, /ez-plan. Read each role's skill file and follow its procedure and note format. Write notes 01 through 04. Stop before /ez-brand and /ez-build.

Facts only the owner knows (the customer, the evidence, the budget ceiling, the deadline) are always asked, never assumed. Auto saves time on judgment calls, not on facts.

## Decision rules

When a choice comes up, apply these in order:

1. If it touches money, law or compliance, anything public, customer data, deleting something, or a third-party account, it goes to the owner. Always.
2. Prefer the reversible option over the irreversible one.
3. Prefer what the existing code or stack already does.
4. Prefer the smaller scope when two options both satisfy the spec.
5. Prefer completeness when the extra work is small and clearly needed for the requirement.
6. If two options are close and neither rule decides, it goes to the owner.

Every call falls into one of two bins:

- **Auto-decided:** rules 2 to 5 settled it and it is low risk. Log it with the rule used.
- **Owner decision:** rule 1 or 6 applied. Batch it.

## Steps

1. Confirm the path in 00-start.md allows this (new, atoz, or add).
2. Run the four roles in order. After each, show a three-line summary and continue unless the owner interrupts or an owner-only decision blocks progress.
3. Keep a running list in `ezstack-notes/auto-decisions.md`.
4. After /ez-plan, present the batch: at most ten items, each with the question, your recommendation, the reason, and whether it is a one-way or two-way door. If there are more than ten, group them and rank by risk.
5. Ask for the answers. Update the notes to match.
6. Print the status and name the next role.

## Note you write: ezstack-notes/auto-decisions.md

```
# Auto decisions
Auto-decided: id | decision | rule used | reversible? yes | where it appears in notes
Owner decisions: id | question | recommendation | reason | door type | owner answer
Facts the owner supplied: ...
Facts still unknown: ...
```

## Approval gate

The owner answers the batch and approves notes 01 through 04 as a set. Nothing outward-facing happens in this role. Record with `ez-notes approve "auto pipeline notes 01 to 04" "<owner's words>"`.

## Hard rules

- Never skip a role's own approval gate for money, accounts, publishing, or deleting. Those gates stay open until the owner answers.
- Never invent evidence to make the idea look better so the pipeline can proceed. If the idea fails, say so and stop.
- If the owner stops answering, stop. Do not guess forward.
