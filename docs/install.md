# Install details

The README has the quick setup. This page has the detail.

## Requirements

- Claude Code, current release.
- `bash` and `git`. On macOS and Linux they are usually there already. On Windows, install [Git for Windows](https://git-scm.com/downloads/win), which brings Git Bash. Claude Code on Windows uses Git Bash for its own commands and hooks too.
- Python 3 (standard library only). The hooks and several helper tools use it. On Windows, get it from [python.org](https://www.python.org/downloads/) and tick **Add python.exe to PATH** in the installer.
- `curl` is optional. It is useful for checking an API by hand.

No package manager, no compile step, and no network access during setup. The one-line installers use the network for one thing only: `git clone` (or `git pull`) from github.com.

## Quick setup

| Computer | Do this |
|----------|---------|
| Windows, one line | In PowerShell: `irm https://raw.githubusercontent.com/waelkinani/ezstack/main/install.ps1 \| iex` |
| Windows, double-click | Open the EZStack folder and double-click `setup.cmd` |
| macOS or Linux, one line | In Terminal: `curl -fsSL https://raw.githubusercontent.com/waelkinani/ezstack/main/install.sh \| bash` |
| Any, by hand | `git clone --depth 1 https://github.com/waelkinani/ezstack.git`, `cd ezstack`, `bash setup` (in Git Bash on Windows) |

Step 2 is the same everywhere: restart Claude Code, open it in any project folder, and type `/ez-start`.

The one-liners clone into a folder named `ezstack` in your home folder (`%USERPROFILE%\ezstack` on Windows, `~/ezstack` elsewhere). Set `EZSTACK_DIR` first to choose another folder. If the folder is already an EZStack clone, they run `git pull --ff-only` instead, so the same line also updates. Pass setup options to the Mac and Linux one-liner like this: `curl -fsSL .../install.sh | bash -s -- --no-guards`.

### What setup.cmd does on Windows

`setup.cmd` runs `setup.ps1` with PowerShell. That script:

1. Finds Git Bash (`bash.exe` in the usual Git for Windows folders, or next to `git.exe`). It never picks `C:\Windows\System32\bash.exe`, which is WSL.
2. Checks for a real Python 3. It tries `python3`, `python`, and `py -3`, and runs each one to be sure. The Microsoft Store shortcut fails this test.
3. Runs `bash setup` in Git Bash, prints DONE, ALMOST DONE (skills installed, Python still needed for the hooks), or the error, and waits for a key so the window does not vanish.

### PowerShell or Git Bash?

They are two different windows with two different languages.

- **PowerShell** (blue or black window, prompt like `PS C:\Users\you>`): use it only for the one-line Windows installer. Windows PowerShell 5.1 does not accept `&&`, and it cannot run `setup` because `setup` is a bash script.
- **Git Bash** (prompt ends with `MINGW64 ~`): use it for `bash setup` and `ez-doctor`. If pasting runs lines together or adds odd characters, type the commands instead.

## Where everything lives

```
  YOUR HOME FOLDER
  |
  |-- .claude/
  |     settings.json          the 3 safety hooks (backup made first)
  |     skills/                1. THE SKILLS, global, installed once
  |       ez-start/ ez-plan/ ...   one folder per /ez- command
  |       ezstack/                 tools folder: bin/, VERSION, manifest.txt, python-path
  |
  |-- .ezstack/                your EZStack settings (careful on or off, freeze state)
  |
  |-- ezstack/                 2. THE EZSTACK FOLDER, only the installer source
  |     setup  setup.cmd           can live anywhere; keep it to update later
  |
  |-- any-project/             3. YOUR PROJECTS, any folder, as many as you like
        ezstack-notes/             that project's handoff notes, made when a skill saves them
```

What this means in practice:

- **Start from any folder.** Claude Code reads `~/.claude/skills` in every session, wherever you open it. You do not need a special EZStack project folder, and you do not copy anything into your projects.
- **The EZStack folder is just the source.** After setup, Claude Code never reads it. You can move it or delete it, but keeping it makes updates one step: `git pull`, then run setup again. On Windows, `%USERPROFILE%\ezstack` or `Documents\EZStack\ezstack` are both fine.
- **Each project keeps its own notes.** The only thing EZStack writes inside a project is `ezstack-notes/` (plain Markdown), and only when you run a skill there. Commit it with the project or add it to `.gitignore`, your choice.

## What setup changes on your machine

| Where | What | When |
|-------|------|------|
| `~/.claude/skills/ez-*/` | One folder per slash command, each with a `SKILL.md` | Always |
| `~/.claude/skills/ezstack/` | A tools folder: `bin/`, `VERSION`, `manifest.txt`, and `python-path` (the Python setup found). It has no `SKILL.md`, so it is not a skill | Always |
| `~/.claude/settings.json` | Three hook entries, with a timestamped backup first. On Windows each entry also says `"shell": "bash"` so Claude Code runs it in Git Bash | By default, when Python works. Skip with `--no-guards` |
| `~/.ezstack/` | Settings (`config`) and state (`state/freeze`, `state/careful.log`). Created on first use by the tools | Only when you use a tool that needs it |

Setup never edits `CLAUDE.md`, never touches your project folders, and never makes a network call.

Claude Code reads personal skills one folder deep, as `~/.claude/skills/<name>/SKILL.md`. That is why each EZStack skill gets its own top-level folder instead of living inside an `ezstack` subfolder.

## How EZStack finds Python

The Python tools start through `bin/ez-python`. It uses, in order: `EZ_PYTHON` if you set it, the choice setup saved in `python-path`, then `python3`, `python`, and `py -3`. Each candidate must actually run, so the Windows Microsoft Store shortcut (which only prints "Python was not found") is skipped. If you install or move Python later, run setup again so it saves the new choice.

If no Python works, setup still installs the skills and tools, skips the hooks, prints the fix, and exits with code 3.

## Steps by hand

```bash
git clone --depth 1 https://github.com/waelkinani/ezstack.git
cd ezstack
bash setup
```

Restart Claude Code. In any project folder, type `/ez-start`.

Preview without changing anything:

```bash
bash setup --dry-run
```

## Hooks

Hooks are on by default. `bash setup` adds three entries to `settings.json`, after a timestamped backup. Pass `--no-guards` (or `--no-hooks`) to skip. Without the always-on hooks, `/ez-careful`, `/ez-freeze`, and `/ez-guard` still work, because each one carries its own hook that switches on when you call the skill.

The three entries are:

| Event | Matcher | Tool |
|-------|---------|------|
| PreToolUse | Bash | `ez-careful-check` |
| PreToolUse | Edit, Write, MultiEdit, NotebookEdit | `ez-freeze-check` |
| SessionStart | all | `ez-session-start` |

See [safety-and-hooks.md](safety-and-hooks.md) for exactly what each one does.

## No terminal? Use the desktop app

The Claude desktop app has a Code tab that reads the same skills folder, settings, and hooks as the terminal version. Download the repository as a ZIP from GitHub (Code, then Download ZIP), unzip it, open the folder as your project in the Code tab, and ask Claude: `Read the file named setup and tell me what it changes. Then run bash setup --dry-run.` After you check the result, ask it to run `bash setup`, and approve the command in the app. Keep the permission mode on Manual.

If you would rather not run any command, download `ezstack-claude-code-skills.zip` from the Releases page, unzip it, and copy the folders inside `ezstack-skills/skills/` into the `.claude/skills` folder in your home folder. That skips the always-on guards.

The Claude app's Skills page takes one zip per skill, so the Releases page also has `ez-start.zip`, `ez-idea.zip`, and the rest, with 16 of the 19 skills. Details and limits are in [desktop.md](desktop.md). `scripts/build-zips` builds all of these files.

## Installing somewhere else

```bash
bash setup --skills-dir /path/to/skills
```

Copies of the skills have their tool paths rewritten to the new location. With `--link`, no rewrite happens, so use `--link` only with the default location.

Set `CLAUDE_CONFIG_DIR` first if you keep Claude Code's settings in a custom folder. Setup follows it.

## Check, update, remove

```bash
~/.claude/skills/ezstack/bin/ez-doctor     # health check, read only
git pull && bash setup                      # update (or run the one-liner again)
bash setup --uninstall                      # remove skills, tools, hooks
```

Uninstall leaves your project notes and `~/.ezstack/` alone. Delete them by hand if you want them gone.

## If a skill folder already exists

Setup stops if `~/.claude/skills/ez-something` exists and EZStack did not install it. Rename yours, or pass `--force` to replace it.

## For contributors

`bash setup --link` links the installed skills to your clone, so edits take effect after a Claude Code restart. Run `tests/run.sh` before sending a change. It installs into a throwaway home folder and never touches your real configuration.
