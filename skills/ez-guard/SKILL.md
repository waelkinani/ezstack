---
name: ez-guard
license: MIT
description: "Full safety. Turns on both the destructive-command check and the edit lock at once. Use for: maximum safety, guard mode, I am working on something live, lock it down, careful and freeze together."
hooks:
  PreToolUse:
    - matcher: "Bash"
      hooks:
        - type: command
          command: '"$HOME/.claude/skills/ezstack/bin/ez-careful-check"'
    - matcher: "Edit|Write|MultiEdit|NotebookEdit"
      hooks:
        - type: command
          command: '"$HOME/.claude/skills/ezstack/bin/ez-freeze-check"'
---

# /ez-guard: Full Safety

> **In plain English:** Both safety tools at once. Risky commands ask you first, and file edits stay inside one folder. Use it when you are working near something live or valuable.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-doctor
~/.claude/skills/ezstack/bin/ez-freeze status
```

## Steps

1. Read /ez-careful and /ez-freeze if you have not this session. Their rules apply in full.
2. Ask which folder edits are allowed in. Confirm the path with the owner.
3. Set the lock:
   ```bash
   ~/.claude/skills/ezstack/bin/ez-freeze on <folder>
   ```
4. Confirm the careful check is on:
   ```bash
   ~/.claude/skills/ezstack/bin/ez-config get careful
   ```
5. Tell the owner in three lines what is now guarded: risky shell commands ask, edits are limited to the folder, and notes remain writable.
6. At the end of the work, ask whether to lift the lock, and run `ez-freeze off` only on a yes.

## Limits, stated plainly

Neither tool is a sandbox. The check reads command text with patterns, and the lock covers Claude Code's edit tools but not what a shell command can write. Together they catch honest mistakes. They do not stop deliberate misuse. For hard limits, use Claude Code's permission settings.

## Note you write

None. Approvals are logged in `ezstack-notes/approvals.md`.

## Approval gate

Same as /ez-careful and /ez-freeze: the owner's explicit yes for every risky action, and for lifting the lock.

## Hard rules

- Never turn either guard off to get past a block. Ask the owner.
- Never ask for passwords or keys.
