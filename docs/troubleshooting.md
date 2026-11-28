# Troubleshooting

**The slash commands do not show up.**
Restart Claude Code. Check that `~/.claude/skills/ez-start/SKILL.md` exists. Run `~/.claude/skills/ezstack/bin/ez-doctor`. Skills must sit one folder deep, so `~/.claude/skills/ezstack/ez-start/` would not work. Setup puts them in the right place.

**Setup says a skill folder already exists.**
EZStack will not replace a folder it did not install. Rename yours or pass `--force`.

**Setup says python3 is required.**
Install Python 3 from your system's package manager. The tools use only the standard library.

**ez-doctor says always-on hooks are not registered.**
This happens if you ran `./setup --no-guards`. Run `./setup --hooks` to turn them on, or use /ez-guard for a session.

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
The hook tool will not touch it. Fix the file, then run `./setup --hooks` again. Backups from earlier runs sit next to it with `.ezstack-backup-` in the name.

**ez-probe says a method needs --allow-write.**
By design. Only GET and HEAD run by default, because other methods change data on a server. Allow it only with the owner's yes, and only against a test environment.

**ez-secrets-scan found something that is not a secret.**
Add `# ezstack-allow` to that line and note why in the review.

**I want to remove everything.**
`./setup --uninstall`. Then delete `~/.ezstack` and any `ezstack-notes` folders if you want those gone too.

## Uploading a skill to the Claude app fails with "Unexpected key(s) in SKILL.md frontmatter"

The Claude app only accepts the header fields `name`, `description`, `license`, `compatibility`, `metadata`, and `allowed-tools`. The skill files in `skills/` use a few Claude Code-only fields. Upload the zips from the Releases page (or from `scripts/build-zips`) instead, which have those fields removed. See [desktop.md](desktop.md).
