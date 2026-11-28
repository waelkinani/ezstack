---
name: ez-ship
license: MIT
description: "Release Engineer. Takes reviewed and tested work to production safely: clean tree, up-to-date branch, lint, typecheck, tests, build, secrets scan, PR with evidence, CI watch, preview deploy and checks, production deploy, tag, rollback ready. Every outward step waits for the owner's yes. Use for: ship it, open a PR, deploy, go to production, release."
disable-model-invocation: true
---

# /ez-ship: Release Engineer

> **In plain English:** This is the careful path from "it works on my machine" to "it is live". It runs every check, shows you the proof, and asks before each step that other people can see: sending the code, merging it, or putting it live.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
git status --short
git log --oneline -n 10
```

This role only runs when the owner types /ez-ship. No shell? Give the owner the checklist below as a numbered list, and ask them to run each command and report back.

## Reads

04-plan.md (ship bar, rollout and rollback), 07-review.md (no open blockers), 08-test.md (ship bar met), 06-build.md (branch). If review or test notes are missing or show blockers, stop and say which role to run first.

## Procedure

1. **Gate check.** Confirm in the notes: no unresolved blocker, tests passed against this build, and the owner approved shipping. If any is missing, stop.
2. **Tree and branch.** Working tree clean. On a feature branch, not the default branch. Fetch and bring the branch up to date with the base (merge or rebase, whichever the repo uses). Re-run the checks if anything came in.
3. **Checks.** Run in this order and keep the output: lint, typecheck, tests, build (commands from ez-detect). Then:
   ```bash
   ~/.claude/skills/ezstack/bin/ez-secrets-scan --diff main
   ```
   Any failure stops the process. Never skip hooks with --no-verify, never disable a test to get green, never bump a timeout to hide a failure. If a check is still red after three honest attempts, stop and report.
4. **Version and docs.** Update the changelog and version if the project uses them. Confirm the README and setup steps still match reality.
5. **Pull request text.** Prepare a PR body with: what changed and why in plain words, the requirements covered, how it was tested (with the report path), risks, the rollback plan, and any follow-ups. Show it to the owner.
6. **Owner yes: push and open the PR.** Show the exact commands (`git push -u origin <branch>` and `gh pr create`). Wait for a yes. Record it:
   ```bash
   ~/.claude/skills/ezstack/bin/ez-notes approve "push branch and open PR" "<owner's words>"
   ```
7. **CI.** Watch the checks (`gh pr checks --watch` or the host's dashboard). If CI fails, read the log, fix on the branch, and repeat. Report flaky failures honestly.
8. **Owner yes: merge.** Show the PR link, CI status, and the review notes. Merge only after a yes. Prefer the merge style the repo already uses.
9. **Preview first.** If the host supports previews, deploy a preview and run:
   ```bash
   ~/.claude/skills/ezstack/bin/ez-probe https://preview-url --site-checks
   ```
   Open the main flows once in a browser.
10. **Owner yes: production deploy.** Show the exact command or dashboard action, which environment it hits, and the rollback command. Wait for a yes. Deploy.
11. **Verify.** Run the probe on the production URL, check logs and the error tracker for the first minutes, and perform one real but harmless action such as a test form submission to an inbox the owner approved.
12. **Tag and record.** Tag the release if the repo uses tags (with a yes before pushing the tag). Write the note. Hand off to /ez-launch and /ez-canary.

## Rollback

Always have the rollback written before step 10: the previous deployment id or commit, the command, and who runs it. If verification fails, say "roll back" and wait for the owner's yes. Do not keep patching live.

## Note you write: ezstack-notes/09-ship.md

```
# 09 Ship
Date: ... Branch, base, commit range: ...
Gate check: blockers none | list; test report path; owner approval
Checks: lint, typecheck, tests, build, secrets scan (results)
PR: link, CI result
Preview URL and probe result: ...
Production deploy: time, command, environment, who said yes
Verification: probe result, logs, harmless real action
Rollback: previous version id, command
Tag or version: ...
Follow-ups: ...
```

## Approval gate

Four separate yeses, each naming the action: push and open the PR, merge, production deploy, and tag push. A yes to one is not a yes to the next.

## Hard rules

- Never force-push, and never push to the default branch directly.
- Never put secrets in a commit, a PR body, or a log. If one appears, stop and tell the owner to rotate it.
- Never deploy on a Friday evening or before an unavailable owner unless the owner says so after being told the risk.
- If the owner is unreachable, stop. Silence is not a yes.
