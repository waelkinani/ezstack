# Install details

The README has the two-line install. This page has the detail.

## Requirements

- Claude Code, current release.
- `bash` and `git`. macOS, Linux, or Windows through WSL.
- `python3` (standard library only). The hooks and several helper tools use it.
- `curl` is optional. It is useful for checking an API by hand.

No package manager, no compile step, and no network access during setup.

## What setup changes on your machine

| Where | What | When |
|-------|------|------|
| `~/.claude/skills/ez-*/` | One folder per slash command, each with a `SKILL.md` | Always |
| `~/.claude/skills/ezstack/` | A tools folder: `bin/`, `VERSION`, `manifest.txt`. It has no `SKILL.md`, so it is not a skill | Always |
| `~/.claude/settings.json` | Three hook entries, with a timestamped backup first | By default. Skip with `--no-guards` |
| `~/.ezstack/` | Settings (`config`) and state (`state/freeze`, `state/careful.log`). Created on first use by the tools | Only when you use a tool that needs it |

Setup never edits `CLAUDE.md`, never touches your project folders, and never makes a network call.

Claude Code reads personal skills one folder deep, as `~/.claude/skills/<name>/SKILL.md`. That is why each EZStack skill gets its own top-level folder instead of living inside an `ezstack` subfolder.

## Steps

```bash
git clone --depth 1 https://github.com/waelkinani/ezstack.git
cd ezstack
./setup
```

Restart Claude Code. In a project folder, type `/ez-start`.

Preview without changing anything:

```bash
./setup --dry-run
```

## Hooks

Hooks are on by default. `./setup` adds three entries to `settings.json`, after a timestamped backup. Pass `--no-guards` (or `--no-hooks`) to skip. Without the always-on hooks, `/ez-careful`, `/ez-freeze`, and `/ez-guard` still work, because each one carries its own hook that switches on when you call the skill.

The three entries are:

| Event | Matcher | Tool |
|-------|---------|------|
| PreToolUse | Bash | `ez-careful-check` |
| PreToolUse | Edit, Write, MultiEdit, NotebookEdit | `ez-freeze-check` |
| SessionStart | all | `ez-session-start` |

See [safety-and-hooks.md](safety-and-hooks.md) for exactly what each one does.

## Installing somewhere else

```bash
./setup --skills-dir /path/to/skills
```

Copies of the skills have their tool paths rewritten to the new location. With `--link`, no rewrite happens, so use `--link` only with the default location.

Set `CLAUDE_CONFIG_DIR` first if you keep Claude Code's settings in a custom folder. Setup follows it.

## Check, update, remove

```bash
~/.claude/skills/ezstack/bin/ez-doctor     # health check, read only
git pull && ./setup                         # update
./setup --uninstall                         # remove skills, tools, hooks
```

Uninstall leaves your project notes and `~/.ezstack/` alone. Delete them by hand if you want them gone.

## If a skill folder already exists

Setup stops if `~/.claude/skills/ez-something` exists and EZStack did not install it. Rename yours, or pass `--force` to replace it.

## For contributors

`./setup --link` links the installed skills to your clone, so edits take effect after a Claude Code restart. Run `tests/run.sh` before sending a change. It installs into a throwaway home folder and never touches your real configuration.
