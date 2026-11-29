# Troubleshooting

**The slash commands do not show up.**
Restart Claude Code. Check that `~/.claude/skills/ez-start/SKILL.md` exists. Run `~/.claude/skills/ezstack/bin/ez-doctor`. Skills must sit one folder deep, so `~/.claude/skills/ezstack/ez-start/` would not work. Setup puts them in the right place.

**Setup says a skill folder already exists.**
EZStack will not replace a folder it did not install. Rename yours or pass `--force`.

**Windows says "Python was not found; run without arguments to install from the Microsoft Store".**
That is a Windows shortcut, not Python. Install Python 3 from https://www.python.org/downloads/ and tick **Add python.exe to PATH** on the first installer screen. Close every Git Bash and terminal window, then run setup again (double-click `setup.cmd`, or `bash setup` in Git Bash). Optional: after Python is installed, turn off the `python.exe` and `python3.exe` entries in Settings, Apps, Advanced app settings, App execution aliases. EZStack skips the shortcut either way.

**Setup ends with "ACTION NEEDED: no working Python 3 was found".**
Same fix as above. The skills are already installed and work; only the 3 safety hooks wait for Python. On macOS, `xcode-select --install` or python.org. On Linux, your package manager (`sudo apt install python3`).

**In PowerShell, `cd ezstack && ./setup` says "The token '&&' is not a valid statement separator".**
Windows PowerShell 5.1 does not accept `&&`, and `setup` is a bash script. Double-click `setup.cmd` instead, use the one-line installer, or open Git Bash and run `bash setup`.

**In Git Bash, a pasted command shows doubled text like `cdcd` or does nothing.**
The paste added hidden characters. Type the command yourself and press Enter after each line.

**Git Bash says `$'\r': command not found`.**
The files were checked out with Windows line endings. Run `git pull` (the repository now pins Unix line endings for its scripts), or clone again, then run setup.

**ez-doctor says always-on hooks registered (0), or that hooks are not registered.**
Either you ran setup with `--no-guards`, or setup could not find a working Python. Check the python line in `ez-doctor` first. Then run `bash setup --hooks` in your EZStack folder, or use /ez-guard for a session.

**A command was blocked or I got a prompt I did not expect.**
Read the reason in the prompt. It names the rule. To turn the check off for all sessions: `ez-config set careful off`. To report a false alarm, see CONTRIBUTING.md.

**Edits are being denied.**
A freeze is on. Run `ez-freeze status`, then `ez-freeze off` when you are ready.

**The hooks seem to do nothing.**
Hooks fail open on error. Run `ez-doctor`, then try a hook by hand:

```bash
echo '{"tool_name":"Bash","tool_input":{"command":"git reset --hard"}}' \
  | ~/.claude/skills/ezstack/bin/ez-careful-check
```

You should see a JSON answer that asks.

**settings.json is not valid JSON.**
The hook tool will not touch it. Fix the file, then run `bash setup --hooks` again. Backups from earlier runs sit next to it with `.ezstack-backup-` in the name.

**ez-probe says a method needs --allow-write.**
By design. Only GET and HEAD run by default, because other methods change data on a server. Allow it only with the owner's yes, and only against a test environment.

**ez-secrets-scan found something that is not a secret.**
Add `# ezstack-allow` to that line and note why in the review.

**I want to remove everything.**
`bash setup --uninstall`. Then delete `~/.ezstack` and any `ezstack-notes` folders if you want those gone too.

## Uploading a skill to the Claude app fails with "Unexpected key(s) in SKILL.md frontmatter"

The Claude app only accepts the header fields `name`, `description`, `license`, `compatibility`, `metadata`, and `allowed-tools`. The skill files in `skills/` use a few Claude Code-only fields. Upload the zips from the Releases page (or from `scripts/build-zips`) instead, which have those fields removed. See [desktop.md](desktop.md).
