# Notes format

Notes are the handoff between roles. They are plain Markdown in `ezstack-notes/` at the root of your project, written for people to read.

## Files

| File | Written by | Holds |
|------|------------|-------|
| 00-start.md | /ez-start | Goal, path, project type, audience, constraints, off-limits, route |
| 01-idea.md | /ez-idea | Customer, pain, evidence labels, smallest version, stop rule, verdict |
| 02-founder.md | /ez-founder | Offer sentence, model, scope buckets, risks, accepted and declined changes |
| 03-spec.md | /ez-spec | Numbered requirements with acceptance criteria, data, integrations, open questions |
| 04-plan.md | /ez-plan | Architecture, data flow, edge cases, security design, test plan, tasks, budget bands, rollback |
| 05-brand.md | /ez-brand | Voice, name shortlist, three directions, chosen direction. Also writes DESIGN.md in the project root |
| 06-build.md | /ez-build | Branch, baseline, one entry per slice, parking lot, dependencies added |
| 07-review.md | /ez-review | Findings with severity, machine check results, decisions |
| 08-test.md | /ez-test | Case table with evidence, bugs, what was not tested, ship decision |
| 09-ship.md | /ez-ship | Checks, PR, deploy, verification, rollback |
| 10-launch.md | /ez-launch | Go-live checklist, launch drafts, support plan |
| 11-canary.md | /ez-canary | Baseline and a block per watch run |
| 12-grow.md | /ez-grow | One dated block per weekly review |
| approvals.md | `ez-notes approve` | One line per yes, with the owner's words |
| auto-decisions.md | /ez-auto | Auto-decided items and owner decisions |
| context/*.md | /ez-save | Handoff snapshots |
| .path | /ez-start | The chosen path: new, add, upgrade, modify, or atoz |

## Rules

- No passwords, keys, or customer data in any note.
- Notes may hold business plans. Decide before committing the folder to a public repository. Add the folder to `.gitignore` with `ez-notes init --gitignore` if the repository is public.
- A role never deletes another role's note. A correction is a dated edit.
- Each note starts with a date. Later edits add dated lines.

## Which notes each path needs

| Path | Roles and notes, in order |
|------|---------------------------|
| new, atoz | 01 through 12 |
| add | 01 (short), 03, 04, 06, 07, 08, 09, 11 |
| upgrade | 04 (with inventory), 07, 06, 08, 09, 11 |
| modify | 04 (small), 06, 07, 08, 09 |

`ez-notes next` prints the first role on your path whose note is missing. `ez-notes status` shows the full table.

## Resuming

`/ez-save` writes a snapshot into `context/` with the git state and a narrative. `/ez-resume` reads the newest one, compares it with the repository, and asks before doing anything.
