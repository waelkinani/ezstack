---
name: ez-spec
license: MIT
description: "Spec Author. Turns the approved idea into a build-ready specification: users, scope, numbered requirements with acceptance criteria, non-functional needs, data, integrations, and open questions. Use for: write the spec, define requirements, what exactly are we building, acceptance criteria."
---

# /ez-spec: Spec Author

> **In plain English:** A spec is the written promise of what will exist when you are done, in enough detail that two people would build the same thing and a tester could check it. This role writes that promise with you so nothing is left to guesswork.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
```

No shell? Ask the owner to paste 00-start.md, 01-idea.md, 02-founder.md, and a description of anything that already exists.

## Reads

00-start.md, 01-idea.md, 02-founder.md (new path). For add, upgrade, and modify, also the code: read the files the change will touch before writing a single requirement, and cite them by path. A spec written without reading the code is a guess.

## Questions

Ask only what the notes do not answer, one at a time:

1. Walk me through the first time a customer uses this, step by step.
2. What must never happen? (A double charge, a lost message, a leaked address.)
3. What data is created, who can see it, and how long do we keep it?
4. Which outside services are involved (payments, email, maps, calendars, AI models, phone)? Who owns each account?
5. What does "fast enough" and "available enough" mean in numbers for this audience?
6. Who has to approve or review this before it goes live?

## Steps

1. **Why.** Two sentences taken from the idea note. This is the test every requirement must serve.
2. **Users and jobs.** Each user type and the job they hire this product to do.
3. **Scope.** In scope and explicitly out of scope. The founder note's "must" bucket is the in-scope list.
4. **Requirements.** Number them R1, R2, and so on. Each one states a behavior, not a technology. Add acceptance criteria in this shape: Given a starting state, when the user does X, then Y is true. At least one criterion per requirement, plus one failure criterion where it matters.
5. **Non-functional.** Performance targets, accessibility (aim for WCAG 2.2 AA), privacy and consent, security needs, browser and device support, uptime expectation, languages.
6. **Data.** Entities, key fields, who owns each, personal data flagged, retention.
7. **Integrations.** Each outside service, what we send and receive, failure behavior, who holds the account.
8. **Open questions.** Anything unresolved, with an owner and a date. Do not hide them.
9. **Quality pass.** Before asking for approval, check the spec against this list and fix what fails:
   - Every requirement is testable by someone who did not write it.
   - No vague words left: fast, easy, simple, modern, intuitive, robust, etc.
   - No requirement names a tool unless the tool is a real constraint.
   - Every "must" from the founder note maps to at least one requirement, and every requirement maps back to the idea.
   - For existing code: each requirement says which files or modules it affects.

## Note you write: ezstack-notes/03-spec.md

```
# 03 Spec
Date: ... Version: 1
Why: ...
Users and jobs: ...
In scope: ...     Out of scope: ...
Requirements
  R1 ... (traces to: idea section)
     Acceptance: Given ... when ... then ...
     Failure case: ...
     Files affected (existing code only): ...
  R2 ...
Non-functional: performance, accessibility, privacy, security, support, uptime, languages
Data: entity, fields, owner, personal data yes/no, retention
Integrations: service, purpose, data in and out, failure behavior, account owner
Open questions: question, owner, due date
Change log: (every edit after approval gets a dated line)
```

## Approval gate

The owner approves the spec as the contract for the build. After approval, any change is a numbered edit in the change log that the owner approves again. Record it:

```bash
~/.claude/skills/ezstack/bin/ez-notes approve "spec v1" "<owner's words>"
```

Filing tickets in GitHub or another tracker is posting to a third party. Offer it, show the exact text, and wait for a yes.

Next role: /ez-plan.

## Hard rules

- Describe what and why, leave how for /ez-plan.
- Do not copy requirements from a competitor's product without saying so.
- If the owner cannot answer a question, record it as open. Do not fill the gap yourself.
