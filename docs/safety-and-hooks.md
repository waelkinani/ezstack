# Safety and hooks

## The principle

Nothing is deleted, overwritten, sent, paid for, published, or connected to a real account without the owner's explicit yes. Roles carry that rule in their text. Hooks add a mechanical check where Claude Code allows one.

## What counts as a yes

A clear message from the owner, after the agent said exactly what the action is, where it happens, who can see it, and whether it can be undone. A yes covers only the action it named. Silence is not a yes. `/ez-careful` spells this out, and `ez-notes approve` logs each yes in `ezstack-notes/approvals.md`.

## The three hooks

### ez-careful-check (before Bash commands)

Reads the command and answers one of:

- **Block** for a short list: `rm -rf /`, `rm -rf ~`, deleting a system folder, force-push to main or master, writes to a disk device, fork bombs.
- **Ask** for risky families: recursive delete (except common scratch folders), `find -delete`, git history and discard operations, force-push, destructive SQL, database resets, infrastructure destroy, cloud delete, `kubectl delete`, `docker system prune`, package publish, deploys, `git push`, GitHub write commands, sending mail, `curl` that sends data, running a downloaded script, printing `.env` files or all environment variables.
- **Pass** everything else.

It looks at each command in a chain separately, and inside `bash -c`, after `sudo`, and in `xargs`.

### ez-freeze-check (before Edit, Write, MultiEdit, NotebookEdit)

If you set a freeze folder with `ez-freeze on DIR`, edits to files outside it are denied. Paths are resolved first, so symbolic links cannot escape. The `ezstack-notes` folder stays writable.

### ez-session-start (at session start)

If the project has an `ezstack-notes` folder, it adds one short line of context so the agent knows the path and next step and can suggest `/ez-resume`. It never blocks.

## Failing open

If a hook gets bad input, hits an error, or cannot find its files, it lets the action through. A broken guard should not lock you out of your own work. The cost of that choice is that a broken guard is a silent guard. Run `ez-doctor` now and then.

## Limits

- The careful check reads command text with patterns. Obfuscated or unusual commands can slip by.
- The freeze covers Claude Code's edit tools. A shell command can still write anywhere.
- Neither stops a person who wants to misuse the tools. Neither is a sandbox.
- For hard limits, use Claude Code's permission settings and approve commands one at a time.

## What is logged

`~/.ezstack/state/careful.log` records the time, the decision, and the rule name. It never records the command, because commands can hold secrets. The notes folder holds approvals in the owner's words. Check them before sharing a repository.

## What is sent

Nothing. EZStack has no telemetry, no analytics, and no update check. `ez-probe` calls only the URL you give it.

## Settings changes

`ez-settings-hook` edits `settings.json` only to add or remove its own three entries, which it recognizes by their path. It writes a timestamped backup before any change and refuses to touch a file that is not valid JSON. `./setup --uninstall` removes only those entries.

## Turning things off

```bash
~/.claude/skills/ezstack/bin/ez-config set careful off
~/.claude/skills/ezstack/bin/ez-freeze off
./setup --uninstall
```

## Reporting a problem

If you find a command the careful check should catch and does not, or a hook that blocks something harmless, open an issue with the command shape described (remove any secrets first). See CONTRIBUTING.md.
