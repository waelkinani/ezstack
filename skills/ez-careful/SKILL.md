---
name: ez-careful
license: MIT
description: "Safety guard. Switches on a check that asks before any shell command that deletes, overwrites, publishes, sends, or spends, and blocks a few catastrophic ones outright. Defines what counts as the owner's yes. Use for: be careful, safety mode, don't delete anything, protect my project, warn before destructive commands."
hooks:
  PreToolUse:
    - matcher: "Bash"
      hooks:
        - type: command
          command: '"$HOME/.claude/skills/ezstack/bin/ez-careful-check"'
---

# /ez-careful: Safety Guard

> **In plain English:** A seatbelt for your AI. Before it runs a command that could delete your work, push code, deploy, send something, or spend money, you get a prompt and you decide. A few truly dangerous commands are refused outright.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-config get careful
~/.claude/skills/ezstack/bin/ez-doctor
```

Calling this skill turns on the shell-command check for the rest of the session through the hook declared above. If you ran `./setup` with the default (always-on hooks on), the same check already runs in every session and this skill adds nothing new. You may see a prompt twice in that case. That is harmless.

No shell? You cannot enforce anything. Follow the rules below yourself and say so.

## What it checks

Each command in a chain is looked at separately, including text inside `bash -c`, after `sudo`, and in `xargs`.

| Result | Examples |
|--------|----------|
| Blocked outright | `rm -rf /`, `rm -rf ~`, deleting a system folder, force-push to main or master, writing to a disk device, fork bombs |
| Asks first, delete | `rm -r` of anything other than common scratch folders (node_modules, dist, build, caches), `find ... -delete`, `shred` |
| Asks first, git | force-push, `reset --hard`, `clean -f`, discarding changes, deleting branches, dropping stashes, rewriting history |
| Asks first, data | `DROP TABLE`, `TRUNCATE`, `DELETE FROM` with no WHERE, database reset commands |
| Asks first, infrastructure | `terraform destroy`, cloud delete commands, `kubectl delete`, `docker system prune` |
| Asks first, outward | `git push`, deploys, package publishes, `gh pr create` and merge, sending mail, `curl` that sends data, running a downloaded script |
| Asks first, secrets | printing `.env` files or all environment variables |

## What counts as the owner's yes

A yes is a clear message from the owner in this conversation, after you described the action. It must meet all of these:

1. You said what the action is, exactly, in plain words.
2. You said where it happens and who can see the result.
3. You said whether it can be undone, and how.
4. The owner answered with an explicit approval of that action.

A yes covers only the action it named. It does not carry over to the next push, the next deploy, or the next file. Silence, a thumbs-up on something else, or an earlier broad "go ahead" is not a yes. Log each yes:

```bash
~/.claude/skills/ezstack/bin/ez-notes approve "git push origin ez/landing-page" "<owner's words>"
```

## Approval gate

Every action in the "asks first" rows needs the owner's yes under the test above, each time. The "blocked outright" row is never allowed by this skill, even with a yes. If the owner truly needs one of those, they run it themselves.

## Before any risky action

1. Say what you are about to do and why.
2. Prefer a dry run or a preview when the tool has one.
3. Back up what could be lost, or confirm it is committed.
4. Wait for the yes. Then do exactly what you described and nothing more.

## Controls

```bash
~/.claude/skills/ezstack/bin/ez-config set careful off   # turn the check off everywhere
~/.claude/skills/ezstack/bin/ez-config set careful on    # turn it back on
```

Blocks and prompts are logged by rule name and time in `~/.ezstack/state/careful.log`. The command text is never logged, because commands can contain secrets.

## Limits, stated plainly

This is accident prevention. It reads command text with pattern rules, so a determined user or an unusual command can slip past it. If the hook breaks, it lets commands through rather than locking you out. It does not watch file edits made by editor tools (see /ez-freeze) or actions inside a browser. For hard control, use Claude Code's own permission settings and approve commands one at a time.

## Note you write

Approvals go to `ezstack-notes/approvals.md` through `ez-notes approve`.

## Hard rules

- Never ask for passwords or keys in chat. Never write them anywhere.
- Never work around a block. If a command is blocked, tell the owner and propose a safer way.
- Never delete, send, pay, publish, share, or connect an account without a yes that meets the test above.
