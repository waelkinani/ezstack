# Role reference

One row per command. Gates are what you must say yes to.

| Command | Reads | Writes | Gate |
|---------|-------|--------|------|
| /ez-start | the project, earlier notes | 00-start.md, .path | Path and type, off-limits list |
| /ez-idea | 00 | 01-idea.md | Evidence labels are honest; verdict (proceed, rework, stop) |
| /ez-founder | 00, 01 | 02-founder.md | Each scope change, one by one |
| /ez-spec | 00, 01, 02, existing code | 03-spec.md | The spec as the contract; later changes re-approved |
| /ez-plan | 03, code, 00 | 04-plan.md | Architecture, accounts to open, spending ceiling, tasks and milestones |
| /ez-brand | 00, 01, 02, 03 | 05-brand.md, DESIGN.md | Direction, name (after domain and trademark checks), tokens |
| /ez-build | 04, 03, 05, DESIGN.md | 06-build.md, code on a branch | Each slice; each dependency, account, deploy |
| /ez-review | 03, 04, 06, the diff | 07-review.md | Each finding fixed, deferred, or accepted; blockers cannot be deferred |
| /ez-test | 03, 04, 07 | 08-test.md | Ship, fix first, or hold |
| /ez-ship | 04, 07, 08, 06 | 09-ship.md | Push and PR; merge; production deploy; tag push |
| /ez-launch | 00, 02, 05, 09 | 10-launch.md | Go-live time; each post or email with exact text |
| /ez-canary | 09, 10, 08, 04 | 11-canary.md | Any change to the live product |
| /ez-grow | 01, 02, 11, all notes | 12-grow.md | Direction and the one or two fixes for the week |
| /ez-auto | 00 and the project | 01 to 04, auto-decisions.md | The decision batch and notes 01 to 04 together |
| /ez-save | the session, notes, git | context/*.md | None locally; yes before it leaves your machine |
| /ez-resume | newest context, notes, git | none | The summary and the next step |
| /ez-careful | none | approvals.md | Every risky action |
| /ez-freeze | none | state/freeze | Folder choice; lifting the lock |
| /ez-guard | none | state/freeze, approvals.md | Same as careful and freeze |

## Commands the AI cannot start alone

/ez-ship, /ez-launch, and /ez-auto set `disable-model-invocation: true`. Type them yourself.

## Helper commands you can run yourself

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
~/.claude/skills/ezstack/bin/ez-secrets-scan --diff main
~/.claude/skills/ezstack/bin/ez-probe https://example.com --site-checks
~/.claude/skills/ezstack/bin/ez-retro-data --days 14
~/.claude/skills/ezstack/bin/ez-doctor
```
