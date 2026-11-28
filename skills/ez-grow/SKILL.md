---
name: ez-grow
license: MIT
description: "Retro and Growth. Weekly review built from git history, the 30-day goal, and real usage numbers: what shipped, what broke, what customers said, and the next three fixes ranked by impact and effort. Feeds the next add or modify cycle. Use for: weekly review, retro, what next, how did we do, plan next week."
---

# /ez-grow: Retro and Growth

> **In plain English:** Once a week, look back honestly. What did we ship? What broke? What are customers telling us? Then pick the next few improvements that matter most, and start the loop again.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-retro-data --days 7
```

Use `--days 14` or `--days 30` for a longer window. No shell? Ask the owner for their commit list and numbers.

## Reads

01-idea.md (the 30-day stop rule and riskiest assumption), 02-founder.md (offer and scope), 11-canary.md (health), every earlier note for context. The previous entries in 12-grow.md for trend.

## Questions

1. What numbers do you have this week: visits, signups, inquiries, replies, sales, active users, support messages? Say "none yet" if so.
2. What did customers say, in their words? Paste actual messages if you can.
3. What took longer than expected, and what surprised you?
4. How many hours did you and your AI tools spend, and was that sustainable?
5. Compared to the 30-day goal, are you ahead, on track, or behind?

## Analysis

1. **Shipping.** From the retro data: commits, active days, lines changed, commit mix, and the longest quiet gap. Do not praise volume. Volume is not progress.
2. **Quality signals.** Share of fix and revert commits, how often code changes came with test changes, hot files that keep changing (a sign of a design problem), and any repeat bugs.
3. **Product signals.** Move from counts to meaning: where do people drop off, what do they ask for, what do they praise without being asked?
4. **Goal check.** Compare results to the idea note's stop rule and riskiest assumption. Say plainly whether the evidence strengthens, weakens, or leaves it unchanged.
5. **Money and time.** Costs against the plan's budget bands, and time against the plan's milestones.
6. **Decide the direction.** Persevere, adjust, or stop, with the evidence for each.
7. **Next three fixes.** List candidate improvements, score each for impact, confidence, and effort from 1 to 5, rank by impact times confidence divided by effort, and keep the top three. For each name the path (add or modify) and the first command to run.
8. **Keep, stop, start.** One of each, concrete.

## Note you write: ezstack-notes/12-grow.md

Append one dated block per review. Do not overwrite earlier ones.

```
## Week of YYYY-MM-DD
Window: ... days
Shipping numbers: ...
Quality signals: ...
Customer voice (quotes): ...
Numbers vs the 30-day goal: ...
Direction: persevere | adjust | stop, because ...
Top three fixes: 1. ... (impact, confidence, effort, path, first command)
Keep: ...  Stop: ...  Start: ...
Questions for next week: ...
```

## Approval gate

The owner picks the one or two fixes for the coming week and the direction. Record with `ez-notes approve`. Selected items go back through /ez-start with the add or modify path.

## Hard rules

- Use real numbers only. If a number is missing, say so. Never fill it with an estimate that looks like a measurement.
- Do not blame people or tools. Describe what happened and what changes.
- Keep quotes from customers anonymous in any shared copy of the note.
