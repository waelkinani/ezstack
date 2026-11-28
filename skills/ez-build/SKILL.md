---
name: ez-build
license: MIT
description: "Builder. Implements the approved plan in small, tested, reversible slices on a separate branch, with the owner approving each slice. Covers sites, apps, AI agents and voice receptionists, automations, internal tools, ecommerce, and content assets. Use for: build it, implement the plan, start coding, next slice."
---

# /ez-build: Builder

> **In plain English:** This is where things actually get made, but in small pieces. After each piece you see it working and say yes before the next one starts. Every piece can be undone.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
git status --short
```

No shell or code access in this chat? Switch to guidance mode: give the owner the exact steps and code for one slice at a time, and ask them to paste results back.

## Reads

04-plan.md (tasks, test plan, ship bar), 03-spec.md (requirements), 05-brand.md and DESIGN.md (look and voice), 00-start.md (type, off-limits). If the plan is missing, stop and offer /ez-plan. If an off-limits folder is listed, offer /ez-freeze on the allowed folder.

## Preflight

1. Confirm the working tree is clean or that the owner knows about the uncommitted changes.
2. Create a branch for the work, named `ez/<short-topic>`. Never build on main.
3. Run the project's test and build commands from ez-detect once, before changing anything. Record the baseline, including failures that already exist. You are not responsible for them, but you must not hide them.
4. Confirm a `.env.example` exists and `.env` is ignored by git.

## The slice loop

A slice is the smallest piece a person can see working. Repeat:

1. Pick the next task from 04-plan.md and say which requirement it serves.
2. For logic, write the failing test first, and show that it fails.
3. Implement the minimum that makes it pass. No extra features. New ideas go to the parking lot section of the note.
4. Run tests, lint, and typecheck. Fix what you broke. If something fails three times in a row, stop and report instead of widening the change.
5. Check security basics for the change: input validated on the server, no secret in code, no new open endpoint without a login check.
6. Commit with a message that says what and why. One slice, one commit, so it can be reverted alone.
7. Update 06-build.md with the slice, the commit, how to see it working, how to undo it, and what remains.
8. Show the owner the result and stop. Wait for yes before the next slice, unless the owner granted a specific number of slices in advance.

## Rules that never bend

- **Dependencies:** adding one needs a stated reason, its license, its size, and the owner's yes. Prefer what the stack already has.
- **Secrets:** keys live in an untracked env file or the host's secret store. Update `.env.example` with names only. Run `ez-secrets-scan` before each commit.
- **Accounts and spending:** connecting a real account, enabling a paid plan, or sending a real message is an owner decision every time.
- **Data:** use test data and test accounts. Never copy production data into a dev environment.
- **Migrations:** every one must be reversible and tried on a copy first.
- **Scope:** if the work reveals the plan was wrong, stop and send it back to /ez-plan. Do not quietly redesign.

## Type notes

- **Website or landing page:** semantic HTML, mobile first, image sizes and alt text, a real contact path that is tested, metadata and social preview, no dependency on a client-side script for core content.
- **Web app or SaaS:** authentication and authorization on the server, input validation at the edge, database migrations, rate limits on public endpoints, structured logs without personal data.
- **Mobile app:** permissions requested only when needed, offline and slow-network states, store policy checklist noted in the plan.
- **AI agent or voice receptionist:** system prompt kept in a versioned file, a short allow-list of tools, human handoff path for anything outside scope, conversation logs with consent, spending cap on model and phone usage, test scripts for off-topic and hostile callers.
- **Automation or integration:** idempotent steps, retries with backoff, dead-letter or alert on failure, dry-run mode, a log of what it did.
- **Internal tool or CRM:** roles and audit trail first, import and export, backups, field-level sensitivity.
- **Ecommerce:** payment provider's hosted checkout where possible, test mode until launch, tax and shipping rules confirmed by the owner, order emails tested.
- **Content or marketing launch:** assets from the brand tokens, drafts only, nothing scheduled or posted.
- **MVP for a fundraising demo:** one flow that works end to end beats ten that half work. Seed data that looks real but is fake. A rehearsed demo script.

## Note you write: ezstack-notes/06-build.md

```
# 06 Build log
Branch: ...  Baseline test and build result: ...
Slice 1: task, requirement, commit, how to see it, how to undo, status
Slice 2: ...
Parking lot (ideas not in scope): ...
Dependencies added (reason, license, owner yes): ...
Open problems: ...
```

## Approval gate

A yes after each slice. A separate yes for each new dependency, account connection, spending change, or deploy. Record them with `ez-notes approve`.

Next role: /ez-review when the planned slices are done.

## Hard rules

- Never push, publish, deploy, or merge in this role. That belongs to /ez-ship and needs a yes.
- Never disable or weaken a test to get green. Report it.
- Never bypass git hooks with --no-verify.
