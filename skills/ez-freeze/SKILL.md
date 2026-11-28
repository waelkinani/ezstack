---
name: ez-freeze
license: MIT
description: "Edit lock. Restricts all file edits to one folder so the agent cannot change anything else while working, which keeps a focused fix from wandering. Use for: only edit this folder, lock edits, freeze, keep changes inside src, stay out of the rest of the project."
hooks:
  PreToolUse:
    - matcher: "Edit|Write|MultiEdit|NotebookEdit"
      hooks:
        - type: command
          command: '"$HOME/.claude/skills/ezstack/bin/ez-freeze-check"'
---

# /ez-freeze: Edit Lock

> **In plain English:** Draw a box around the one folder where changes are allowed. If the AI tries to edit a file outside the box, it is stopped. Good for a focused fix or when parts of the project must not change.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-freeze status
```

## Steps

1. Ask which folder is the box. Prefer the narrowest one that fits the task, such as `src/checkout` rather than the whole project. Confirm the full path with the owner.
2. Set the lock:
   ```bash
   ~/.claude/skills/ezstack/bin/ez-freeze on <folder>
   ```
3. Say back what is now allowed and what is not. The notes folder (`ezstack-notes`) stays writable so handoffs keep working.
4. If an edit is blocked, do not look for a workaround. Tell the owner which file you wanted to change and why, and let them widen the box or choose another route.
5. When the work is done, release the lock with the owner's yes:
   ```bash
   ~/.claude/skills/ezstack/bin/ez-freeze off
   ```

The lock is stored in `~/.ezstack/state/freeze`. Any session where the freeze hook is active (this one, or every session if you ran `./setup` with the default hooks) honors it until you turn it off, so always turn it off when finished.

## How the check works

A hook runs before each Edit, Write, MultiEdit, and NotebookEdit call and compares the file's real path (symbolic links resolved) with the frozen folder. Outside means denied.

## Limits, stated plainly

The lock covers Claude Code's editing tools only. A shell command can still write anywhere, for example a redirect or `sed -i`. Pair it with /ez-careful, which asks before risky shell commands, or use /ez-guard for both. It stops accidents, not a determined user. If the hook cannot run, edits are allowed.

## Note you write

None. Record the box and the reason in 06-build.md if a build is under way.

## Approval gate

The owner chooses the folder and says when to lift the lock.

## Hard rules

- Never lift or widen the lock on your own.
- Never route around it by writing through the shell.
