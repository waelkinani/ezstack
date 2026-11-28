---
name: ez-resume
license: MIT
description: "Resume Context. Loads the latest saved handoff and project notes, checks that the repo still matches, summarizes where things stand, and asks which step to continue with before doing anything. Use for: pick up where we left off, resume, continue the project, what was I doing, new session on an existing project."
---

# /ez-resume: Resume Context

> **In plain English:** The partner to saving. At the start of a new session, this reads the last handoff and the project notes, checks that nothing changed behind its back, tells you in a few lines where things stand, and waits for your go-ahead.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-context-snapshot latest
~/.claude/skills/ezstack/bin/ez-context-snapshot
```

The second command prints the newest saved handoff path. The third prints the current git state to compare. No shell? Ask the owner to paste the last handoff and the notes.

## Reads

The newest handoff file in `ezstack-notes/context/`, 00-start.md, and the notes for the most recent role. Open earlier notes only when needed.

## Steps

1. Read the latest handoff and the notes status.
2. **Compare before trusting.** Check the current branch, the HEAD commit, uncommitted changes, and upstream state against the snapshot. List every difference: new commits, files edited since, a different branch, missing notes.
3. If the repo changed in ways the handoff does not explain, say so and ask what happened before continuing.
4. Summarize in at most ten lines: the goal, the path and current role, what is done, the decisions that must not be reopened, the next three actions, and the open questions.
5. Re-state the off-limits list and any active freeze (`ez-freeze status`).
6. Ask which step to continue, offering the recommended next role from `ez-notes next`.
7. Do not edit, build, or run anything until the owner confirms.

## Note you write

None by default. If the owner corrects the handoff, append a dated correction to the same context file.

## Approval gate

The owner confirms the summary is right and chooses the next step. That yes releases the other roles to work.

## Hard rules

- A handoff is a claim, not a fact. Verify it against the repo.
- Do not re-run old commands from a handoff blindly. Read them, then ask.
- If no handoff exists, say so and offer /ez-start or /ez-save for next time.
