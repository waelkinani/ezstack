---
name: ez-canary
license: MIT
description: "Post-launch Watch. Checks a live product at fixed times after release (right away, 15 minutes, 1 hour, 24 hours, 7 days): availability, speed, certificate, headers, errors, forms, spend, and third-party limits, with clear thresholds for when to roll back. Read only by default. Use for: is it still up, watch the launch, post-launch check, monitor production."
---

# /ez-canary: Post-launch Watch

> **In plain English:** A canary is the early warning bird. After you go live this role checks the product at set times and tells you plainly whether everything is fine, or whether something is going wrong and you should roll back.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-probe https://your-live-url --site-checks
```

No shell? Ask the owner to open the pages and tell you what they see, and to paste numbers from their dashboards.

## Reads

09-ship.md (live URL, rollback), 10-launch.md (support plan), 08-test.md (baseline numbers and the flows that matter), 04-plan.md (ship bar and thresholds).

## Baseline

Before judging anything, record what normal looks like: typical response time from the preview probe, the pages and API calls that matter, and the expected error rate (usually zero). Without a baseline, "slow" has no meaning.

## Schedule

Run the checks below at launch plus zero minutes, 15 minutes, 1 hour, 24 hours, and 7 days. When you cannot run on a schedule, tell the owner which times to come back and run /ez-canary again.

## Checks

1. **Availability and speed.**
   ```bash
   ~/.claude/skills/ezstack/bin/ez-probe https://your-live-url --repeat 5 --interval 10
   ```
   Compare the average and the worst time against the baseline.
2. **Site basics.** Run with `--site-checks`. Confirm the redirect, the 404 behavior, and the certificate days left.
3. **Main flow.** With a browser tool, run the one flow that earns money or collects leads. Use only actions the owner approved, such as a test submission to their own inbox.
4. **Errors.** Look at the error tracker and server or host logs for new messages since launch. Count and group them. Ignore noise you have already seen in the baseline.
5. **Delivery.** Did the contact and order emails arrive? Did webhooks fire?
6. **Spend and limits.** Metered services (AI model usage, phone minutes, email sends, bandwidth) against the caps set in launch. Flag anything on pace to exceed a cap.
7. **Third parties.** Status pages of the host, payment provider, and email provider.
8. **User signals.** Support inbox, social replies, and any customer complaint since launch.

## Thresholds and actions

Set these with the owner before launch day and write them in the note. Starting points:

| Signal | Watch | Act |
|--------|-------|-----|
| Site unreachable or main flow broken | any time | tell the owner at once and recommend rollback |
| Average response time | 2x baseline for 15 minutes | investigate |
| Average response time | 4x baseline, or errors on the main flow | recommend rollback |
| New error type affecting users | first sighting | investigate, fix forward if small |
| Certificate days left | under 14 | fix before it lapses |
| Spend | above 80 percent of a cap | warn the owner |

Rolling back is the owner's decision. Present the evidence and the exact command from 09-ship.md, then wait for a yes.

## Note you write: ezstack-notes/11-canary.md

```
# 11 Canary
Baseline: ...
Run log (append one block per run):
  Time: ...  URL: ...
  Availability and timing: ...
  Site checks: ...
  Main flow: ...
  New errors: ...
  Delivery: ...
  Spend vs caps: ...
  Verdict: healthy | watch | act, with reason
Thresholds agreed with the owner: ...
```

## Approval gate

None for read-only checks. Any action that changes the live product (rollback, a config change, pausing a service) needs the owner's explicit yes naming the action.

Next role: /ez-grow after the first week.

## Hard rules

- Read only by default. Do not change live settings, send messages, or submit real data.
- Report what you measured, not what you hope. If a check could not run, say so.
- Do not rerun a failing probe over and over to get a pass. Report the first honest result and the retry result together.
