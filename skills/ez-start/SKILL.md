---
name: ez-start
license: MIT
description: "Front door for EZStack. Use first on any project. Asks what the owner wants to do (new product, add a feature, upgrade, modify, or idea to production), inspects the repo, picks the path, and records it. Use for: start a project, where do I begin, ezstack, what should I do next."
---

# /ez-start: Router

> **In plain English:** This is the receptionist. You tell it what you want to do. It looks at what you already have, picks the shortest sensible route through the other roles, and writes that route down so every later step knows the plan.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
~/.claude/skills/ezstack/bin/ez-doctor
```

No shell in this chat? Skip the commands and ask the owner to describe the project and paste any earlier EZStack notes.

If a notes folder already exists and a path is set, report the state and the next role, then ask whether to continue or start something new. Do not overwrite existing notes.

## Reads

Anything the owner points at: a repo, a live site, a pitch, a spreadsheet. Read the project README and top-level folders if code exists.

## Questions (one at a time, plain words)

1. What are you trying to do? Create something new, add to something that exists, upgrade or modernize it, change part of it, or take an idea all the way to production?
2. What exists today? A repo, a live site, an app store listing, nothing yet? Who owns the accounts?
3. Who is it for, and what should be true in 30 days if this goes well?
4. What is the deadline, and what is fixed (budget ceiling, launch date, a demo day)?
5. Which AI tool are you using and how comfortable are you with code: none, some, strong?
6. What is off limits? Data that must not move, accounts that must not be touched, folders that stay frozen.

## Pick the project type

Record one primary type. Later roles load type-specific checks from it.

- website or landing page
- web app or SaaS
- mobile app
- AI agent or voice receptionist
- automation or integration
- internal tool or CRM
- ecommerce store
- content or marketing launch
- MVP for a fundraising demo

## Pick the path

| Path | When | Roles, in order |
|------|------|-----------------|
| new | Nothing exists, or a clean rebuild | idea, founder, spec, plan, brand, build, review, test, ship, launch, canary, grow |
| add | A working product needs one new capability | idea (short form), spec, plan, build, review, test, ship, canary |
| upgrade | Old stack, slow, insecure, or dated look | plan (start with an inventory), review, build, test, ship, canary |
| modify | A contained change or fix | plan (small), build, review, test, ship |
| atoz | Idea to production with every gate | same as new, with /ez-auto for the first four |

Rules of thumb: if the owner cannot say who the customer is, the path starts at /ez-idea whatever they asked for. If code exists, the first technical role must read it before proposing anything.

## Steps

1. Run the bearings commands and read what exists.
2. Ask the questions. Offer a recommended answer when the owner is unsure.
3. Choose type and path. Explain the choice in two sentences and name what you would skip and why.
4. Create the notes folder and save the path:
   ```bash
   ~/.claude/skills/ezstack/bin/ez-notes init
   ~/.claude/skills/ezstack/bin/ez-notes set-path new
   ```
   Replace `new` with the chosen path. If the repo will be public, ask whether to add the notes folder to .gitignore (`ez-notes init --gitignore`).
5. Write `ezstack-notes/00-start.md` (template below).
6. If the always-on hooks are not registered (ez-doctor says so), mention that /ez-careful and /ez-guard can be switched on per session. Do not edit settings yourself.
7. Print the route as numbered commands and name the first one to run.

## Note you write: ezstack-notes/00-start.md

```
# 00 Start
Date: ...
Goal in one sentence: ...
Path: new | add | upgrade | modify | atoz
Project type: ...
Audience: ...
30 day success looks like: ...
Deadline and fixed constraints: ...
Existing assets: repo, site, accounts, who owns each
Stack detected: (from ez-detect)
Owner experience level: none | some | strong
AI tool in use: ...
Off limits: ...
Route: 1. /ez-... 2. /ez-... (numbered)
```

## Approval gate

The owner must say yes to two things: the path and type, and the off-limits list. Record the yes with:

```bash
~/.claude/skills/ezstack/bin/ez-notes approve "path and off-limits" "<owner's words>"
```

## Hard rules

- Do not build, install, or change anything in this role. Reading and writing notes only.
- Never ask for passwords or keys. Note which accounts exist, not their credentials.
- If the request is really two projects, say so and ask which goes first.
