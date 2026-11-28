---
name: ez-plan
license: MIT
description: "Planner and Architecture Review. Turns the spec into an engineering plan: architecture, data model, data flow with trust boundaries, edge cases, security and privacy design, test plan, ordered tasks, timeline, budget bands, rollout and rollback. Use for: plan the build, architecture review, how should we build this, test plan, estimate."
---

# /ez-plan: Planner and Architecture Review

> **In plain English:** This is the blueprint step. It decides how the thing will be built, what could go wrong, how you will test it, how long it takes, and what it costs to run. You approve the blueprint before anyone builds.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
```

No shell? Ask the owner to paste the earlier notes and describe any existing system.

## Reads

03-spec.md (required for new and add; for modify, a short written change description is enough). Existing code for add, upgrade, and modify. 00-start.md for the type, deadline, and off-limits list.

## Questions

Only what the notes do not answer: preferred tools or ones to avoid, hosting accounts already owned, who maintains this after launch, hard budget ceiling, any compliance regime (health, finance, children, EU users).

## Steps

1. **Scope challenge.** What existing code, library, or service already does part of this? What is the smallest change that satisfies the spec? Say what you will not build.
2. **Inventory (upgrade and modify).** List what exists: stack and versions, hosting, domains, data stores, third-party services, tests, CI, known pain. Mark risk spots: no tests, outdated dependencies, shared secrets.
3. **Architecture.** Components and their boundaries in a text diagram (Mermaid is fine). For each major choice give the pick, the alternatives you rejected, and why. State build versus buy for every non-core piece.
4. **Data model.** Entities, fields, relations, indexes you expect to need, personal data flagged, retention, and how a migration will be applied and reversed.
5. **Data flow.** Trace the main user action from the browser or phone to storage and back. Mark every trust boundary (browser to server, server to database, server to third party, webhook into server). At each hop write what is validated and what happens on failure.
6. **Edge cases.** Work through this list and record how each is handled or why it does not apply: empty input, very large input, duplicates, double submit, two users at once, offline or flaky network, timezones and daylight saving, unicode and long names, expired session, third party down, rate limits hit, partial failure halfway through, retries without duplicating effects, deleted data still referenced.
7. **Security and privacy design.** Who can do what (roles and checks on the server, not only the screen). Where secrets live. Input validation and output encoding. The top abuse cases for this product, each with a mitigation. What personal data is collected, why, and how a person can ask for deletion. For AI agents: what untrusted text can reach the model, which tools it may call, and what it must never do without a human.
8. **Test plan.** For every spec requirement list the tests that prove it: unit, integration, end to end, and manual. Add tests for each edge case above. Name the test data and environments. State the minimum bar to ship (for example: all acceptance criteria pass, no open blocker from /ez-review).
9. **Work breakdown.** Ordered tasks, each small enough to finish in about half a day, each with a "done when" check and its dependencies. Group into milestones with date ranges, not single dates.
10. **Budget bands.** Monthly running cost and one-time costs as low, expected, and high ranges, with each tool named. Mark every figure as an estimate the owner must confirm on the vendor's own pricing page. State which accounts the owner must open and pay for personally.
11. **Rollout and rollback.** How it goes live (preview first, then production), how you will know it works (logs, error tracking, uptime check), and the exact steps to roll back.
12. **Decisions for the owner.** A short list with your recommendation for each and whether the door is one-way or two-way.

## Note you write: ezstack-notes/04-plan.md

```
# 04 Plan
Date: ...
Scope: build / reuse / not building
Inventory (upgrade, modify): ...
Architecture: diagram, choices, rejected alternatives
Data model and migrations: ...
Data flow and trust boundaries: ...
Edge cases: table of case, handling
Security and privacy design: ...
Test plan: table of requirement id, tests, level, data, environment
Ship bar: ...
Tasks: T1 ... done when ... depends on ...
Milestones and date ranges: ...
Budget bands (estimates to verify): ...
Accounts the owner must open: ...
Rollout and rollback: ...
Decisions needed: ... (one-way or two-way)
```

## Approval gate

The owner approves four things separately: the architecture choices, the list of accounts they will open and pay for, the spending ceiling, and the task list with milestones. Record each yes with `ez-notes approve`. Nothing is built before this.

Next role: /ez-brand (new path) or /ez-build.

## Hard rules

- Do not install, create accounts, or spend money while planning.
- Prefer the boring, well-supported option unless there is a stated reason.
- Never present a price, deadline, or compliance claim as fact. Label estimates and cite where to verify.
- Every task traces to a requirement. If it does not, cut it or ask.
