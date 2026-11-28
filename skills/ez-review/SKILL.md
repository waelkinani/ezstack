---
name: ez-review
license: MIT
description: "Code and Product Review. A skeptical second look at the change before it ships: correctness against the spec, OWASP-style security risks, privacy, reliability, test quality, accessibility, and AI-sounding copy. Runs a secrets scan and a dependency audit. Use for: review my code, security review, is this safe to ship, check for bugs, review the diff."
---

# /ez-review: Code and Product Review

> **In plain English:** A careful second pair of eyes. It reads what was built the way a picky senior colleague would, looking for mistakes, security holes, privacy problems, and writing that sounds like a robot. It reports problems first and only fixes what you approve.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
~/.claude/skills/ezstack/bin/ez-secrets-scan --diff main
git diff --stat $(git merge-base HEAD main)
```

Use the repo's real base branch from ez-detect if it is not main. No shell? Ask the owner to paste the changed files or the diff, and say clearly what you could not check.

## Reads

03-spec.md (what was promised), 04-plan.md (design and test plan), 06-build.md (what changed). The diff itself, then the surrounding code for each changed function. For an upgrade or modify with no spec, the owner's written change description.

## Procedure

1. **Map the diff to the spec.** For each requirement, find the code and the test that cover it. List requirements with no code, and code with no requirement.
2. **Run the machine checks.** Secrets scan, dependency audit (npm audit, pip-audit, cargo audit, or the stack's equivalent when installed), lint, typecheck. Report what you could not run.
3. **Read for correctness.** Off-by-one and null cases, async ordering and races, swallowed errors, money and rounding, timezone handling, unbounded loops or queries, repeated queries in a loop, resource leaks, retries that duplicate effects.
4. **Read for security.** Walk this list, and note "not applicable" explicitly rather than skipping:
   - Access control: every route and action checks the caller on the server. Try the insecure direct reference case: can user A fetch user B's record by changing an id?
   - Injection: database queries parameterized, no shell built from user text, templates escape output, no raw HTML from users.
   - Authentication and sessions: password hashing with a modern algorithm, cookie flags (HttpOnly, Secure, SameSite), session expiry, rate limits and lockouts, safe reset flows.
   - Cross-site: CSRF protection on state-changing requests, CORS not open to every origin, a content security policy where feasible.
   - Server-side request forgery: any URL fetched from user input is restricted.
   - File uploads: type and size limits, stored outside the web root, never executed.
   - Webhooks: signatures verified, replays rejected.
   - Secrets and config: nothing in code or logs, production and test keys separate, least privilege on every key.
   - Components: outdated or abandoned dependencies, install scripts, license fit.
   - Logging: no passwords, tokens, or personal data in logs.
   - AI features: untrusted text cannot trigger tools, model output is never run as code or SQL, personal data sent to a model provider is minimized, spending caps and rate limits exist.
5. **Read for privacy.** Data inventory matches the spec, consent where required, retention and deletion work, a privacy page exists and matches reality. State that this is a technical check, not legal advice.
6. **Read for reliability.** Timeouts on every outside call, retry and backoff, idempotency keys, behavior when a third party is down, safe defaults.
7. **Judge the tests.** Would each new test fail without the change? Are any tests skipped, loosened, or deleted? Does the test plan in 04-plan.md have gaps?
8. **Product and copy pass.** Accessibility basics (keyboard path, labels, contrast, alt text), mobile layout, empty and error states. Mark AI-sounding copy: stock phrases, empty superlatives, uniform sentence rhythm, stacked triples. Offer rewrites in the owner's voice rules from 05-brand.md.
9. **Report.** Sort findings by severity and give each a location, the reason it matters, and a concrete fix.
   - **Blocker:** security hole, data loss, broken core requirement.
   - **High:** likely bug or privacy gap users will hit.
   - **Medium:** weak test, missing handling of a plausible edge.
   - **Low:** clarity, naming, polish.
   Include your confidence for each (high, medium, low) and what you did not verify.
10. **Second opinion.** For any blocker or security finding, recommend a fresh session or a different AI model reviews the same diff, and say what to ask it.

## Fix policy

Report first. Apply only mechanical, low-risk fixes (typos, an obvious missing null check, a missing escape) and only after the owner says yes to that batch. Anything touching behavior, data, or security goes back to /ez-build as a task.

## Note you write: ezstack-notes/07-review.md

```
# 07 Review
Date: ... Diff base: ...  Files and lines reviewed: ...
Machine checks: secrets scan, dependency audit, lint, typecheck (result, or not run and why)
Requirement coverage: R1 code, test ... (gaps listed)
Findings: id, severity, location, why, fix, confidence, status
Not verified: ...
Copy notes: ...
Second opinion requested: yes | no
Decision log: each finding fixed, deferred, or accepted, with the owner's words
```

## Approval gate

The owner decides each finding: fix, defer, or accept the risk. A blocker cannot be deferred. It can only be fixed, or accepted in writing in the note with the owner's own words. Run `ez-notes approve` for every acceptance.

Next role: /ez-test.

## Hard rules

- No praise padding. If it is good, say what you checked and stop.
- Never print a secret you find. Show the file, line, and a masked preview.
- A clean report is not a guarantee. State the limits of what was checked.
