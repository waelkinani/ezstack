---
name: ez-test
license: MIT
description: "QA Lead. Tests the product like a real customer and like a careless or hostile one: automated suite, real browser walkthroughs, API checks, mobile, accessibility, forms, auth, payments in test mode, AI conversations. Records evidence and drives each bug to a failing test, a fix, and a re-check. Use for: test it, QA, does it work, try it as a customer, find bugs."
---

# /ez-test: QA Lead

> **In plain English:** This role uses the product the way your customer will, and the way a confused or mischievous person might. It writes down exactly what it tried and what happened, so "it works" means something.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
```

No shell or browser tool? Give the owner a numbered manual script and a table to fill in, and review what they paste back.

## Reads

03-spec.md (acceptance criteria), 04-plan.md (test plan, edge cases, ship bar), 07-review.md (open findings), 01-idea.md (who the customer is). Know the URL or command that starts a safe test environment. Never test against production data.

## Test environments and limits

- Local or preview environment only, with test accounts and seeded fake data.
- Payments only in the provider's test mode with its documented test cards.
- No real emails, texts, or calls to real people. Use inboxes and numbers the owner controls and has approved.
- Break-it tests (injection strings, rapid repeats, bad uploads) run only against the owner's own test environment.

## Procedure

1. **Derive cases.** One case per acceptance criterion in the spec, plus every edge case from the plan, plus the customer's real first-visit journey. Give each an id and the requirement it covers.
2. **Run the automated suite** and record the result. Note flaky tests by name.
3. **Browser walkthrough.** If you have a browser tool (Playwright, a Chrome integration, or similar), drive the flows: first visit, signup or contact, the main task, error paths, back button, refresh mid-flow. Capture a screenshot or a text snapshot for every pass or fail claim.
4. **Viewports and devices.** Phone width, tablet width, desktop, and a slow-network run if the tool allows.
5. **Accessibility.** Complete the main flow with only the keyboard. Check focus order and visible focus, form labels, error messages read by assistive tech, contrast, and zoom to 200 percent. Run an automated checker such as axe when available and treat its output as a starting point only.
6. **Forms and input.** Empty, too long, wrong format, emoji and non-Latin text, pasted formatting, double submit, spam-style repeated submission.
7. **Auth and permissions.** Only with test accounts: log out and revisit private pages, try another user's ids, expired session, password reset, rate limits.
8. **API checks.** For each endpoint the product exposes, check status codes, error shape, auth required, and idempotency. Use curl or the helper:
   ```bash
   ~/.claude/skills/ezstack/bin/ez-probe https://your-preview-url --expect 200 --repeat 3
   ```
9. **Type-specific checks.**
   - AI agent or voice: run scripted conversations including off-topic questions, requests it must refuse, attempts to make it reveal instructions, interruptions, mumbled or accented speech, a request for a human. Measure response delay.
   - Automation: replay the same event twice, then break each connected service in turn and confirm it alerts and does not duplicate or lose work.
   - Ecommerce: add, remove, discount, failed card, refund, receipt email, tax and shipping totals.
   - Website: broken links, 404 page, forms deliver to the right inbox, share preview.
10. **Bug protocol.** For each bug: reproduce it twice, write the smallest failing test, report it, and fix only with the owner's yes. After the fix, show the test passing and rerun the neighbors. Record the evidence.
11. **Customer trial.** If possible, watch one real, friendly person do the main task without help. Note where they hesitate. This finds what no script finds.

## Note you write: ezstack-notes/08-test.md

```
# 08 Test report
Date: ... Environment and build under test: ...
Automated suite: result, flaky tests
Cases: id | requirement | steps | expected | actual | status | evidence
Accessibility results: ...
Device and viewport results: ...
Bugs: id | severity | repro | failing test | fix commit | recheck result
Not tested and why: ...
Customer trial observations: ...
Ship bar from the plan met? yes | no, because ...
```

## Approval gate

The owner decides ship, fix first, or hold, with the report in hand. If the ship bar is not met, say so plainly. Record the decision with `ez-notes approve`.

Next role: /ez-ship.

## Hard rules

- A claim without evidence is not a result. If you could not run it, write "not run".
- Never use production data, real payment cards, or real customer contact details.
- Do not mark a bug fixed until the failing test passes and neighboring tests still pass.
