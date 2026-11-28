---
name: ez-save
license: MIT
description: "Save Context. Writes a handoff file with the project's git state, decisions, what was tried, and the next actions, so a new session or a different AI can continue without re-explaining. Use for: save progress, I need to stop, hand this off, context is getting long, end of day."
---

# /ez-save: Save Context

> **In plain English:** Like leaving a clear note on the desk at the end of the day. It records where things stand, what was decided and why, and what to do next, so tomorrow (or another AI) can pick up without starting over.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-context-snapshot --write
```

The command prints the path of a new file under `ezstack-notes/context/`. It captures the branch, uncommitted changes, recent commits, stashes, and which notes exist. No shell? Write the whole handoff as text in the chat and ask the owner to save it as a file.

## Reads

The conversation so far, the notes folder, and the snapshot file you just created.

## Steps

1. Run the snapshot command and open the file it made.
2. Add a narrative section below the machine snapshot. Keep it short and factual:
   - **Goal:** what we are trying to achieve, in one sentence.
   - **Where we are:** the current role and slice, and what is done.
   - **Decisions and why:** each decision made this session with the reason, so nobody reopens it by accident.
   - **Tried and failed:** approaches that did not work, so they are not repeated.
   - **Next three actions:** concrete, in order, each starting with a verb.
   - **Open questions for the owner:** with what is blocking.
   - **Read first:** the files and notes a fresh session should open first.
   - **Do not touch:** off-limits items and any frozen folder.
3. Check the text for secrets, tokens, customer names or contact details. Remove them. Refer to where a secret lives, never to its value.
4. If there are uncommitted changes, tell the owner plainly and ask whether to commit them to the work branch. Do not commit without a yes, and never stash silently.
5. Print the file path and a five-line summary.

## Note you write

`ezstack-notes/context/YYYYMMDD-HHMMSS.md`, created by the snapshot tool and completed by you.

## Approval gate

The owner approves the saved file only if it will leave their machine (for example, committed or pasted into another tool). Saving locally needs no gate.

## Hard rules

- No secrets and no personal data in a handoff file.
- Do not rewrite or delete earlier snapshots. They are history.
- State uncertainty. If you are not sure why a decision was made, write "reason not recorded".
