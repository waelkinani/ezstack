# Using EZStack without a terminal

This page explains how EZStack reaches people who use the Claude desktop app or the Claude app instead of a terminal, what works in each place, and what does not. The facts come from Anthropic's own pages, listed at the end. Last checked November 28, 2026. We have not run EZStack inside the desktop app ourselves, so treat the steps as documented, not field-tested.

## The three places

### 1. Claude desktop app, Code tab

The Code tab is Claude Code with a graphical interface. It needs a paid plan, and you do not need Node.js or the terminal version to use it. Anthropic documents these points that matter here:

- Local sessions load personal skills from `~/.claude/skills/`, and project skills from the project's `.claude/skills/`.
- Hooks fire the same way in the desktop app as in the terminal, and the desktop app reads the same settings files as the terminal version.
- Claude can run shell commands in the session. Your permission mode decides whether it asks first. In **Manual** mode it asks before each command.

So the EZStack skills, the helper tools, and the safety guards can all work there. The only missing piece is how to put the files in place without typing in a terminal. There are two ways:

- **Route A (README):** unzip the repository, open it as the project folder in the Code tab, and ask Claude to run `bash setup`. You approve the command in the app. This also registers the always-on hooks.
- **Route B (README):** copy the folders from `ezstack-claude-code-skills.zip` into `~/.claude/skills` with your file manager. No commands, no always-on hooks.

The skills call the helper tools at `~/.claude/skills/ezstack/bin/`, so install to the personal skills folder. A copy inside one project's `.claude/skills` would find the skills but not the tools.

### 2. Claude app Skills page (web and desktop)

Go to **Customize**, then **Skills**, then **+**, **Create skill**, **Upload a skill**. Rules from Anthropic:

- Each skill is its own zip. The zip must contain the skill folder at its top level, with `SKILL.md` inside the folder. A `SKILL.md` loose at the root of the zip is not recognized.
- The folder name must match the `name` in `SKILL.md`.
- Code execution and file creation must be on, under **Settings**, **Capabilities**.
- Only these header fields are accepted: `name`, `description`, `license`, `compatibility`, `metadata`, `allowed-tools`. Any other field makes the upload fail with an error.
- Plan requirements are worded differently on two Anthropic pages (one lists Free among the plans, another starts at Pro). Check your plan in the app.
- Skills you upload are not reviewed by Anthropic. Read `SKILL.md` before you turn one on.

What that means for EZStack:

- Three Claude Code skills use `hooks` in their header (`ez-careful`, `ez-freeze`, `ez-guard`). Hooks exist only in Claude Code, so those three are not in the upload set.
- Three skills (`ez-auto`, `ez-launch`, `ez-ship`) use `disable-model-invocation`, which uploads do not accept. The upload zips remove the field and write the same rule into the skill text: run it only when the owner types it.
- The helper tools folder is not part of an upload. Skills fall back to their no-shell mode: they ask questions and hand you note text to save.
- Anthropic's desktop page says local Code tab sessions also load skills enabled on your Claude account. We have not tested how EZStack behaves when it arrives that way. Do not rely on it for the safety guards.

`scripts/build-zips` builds all of these zips, and `tests/run.sh` checks their layout and header fields.

### 3. Other chat apps

The no-code mode in the README works in any chat AI. See [other-agents-and-no-code.md](other-agents-and-no-code.md).

## What works where

| | Terminal | Desktop Code tab | Skills page upload |
|---|---|---|---|
| `/ez-` slash commands | Yes | Yes | Skills load by name; slash commands are not documented for uploads |
| Notes saved in your project | Yes | Yes | No project folder; the skill gives you text to save |
| Helper tools | Yes | Yes, needs bash and Python 3 | No |
| Always-on safety guards | Yes | Yes with Route A | No |
| `/ez-careful`, `/ez-freeze`, `/ez-guard` | Yes | Yes | Not included |
| 19 skills | 19 | 19 | 16 |

On Windows, the helper tools are bash scripts and need Git Bash (from Git for Windows) and Python 3. If they are missing, the skills fall back to their no-shell mode.

## Plugin route (not built yet)

Anthropic documents plugins that bundle skills and hooks and can be installed from the desktop app without a terminal. A future EZStack release could ship as a plugin. We have not built or tested that yet.

## Sources

- Get started with the desktop app: https://code.claude.com/docs/en/desktop-quickstart
- Desktop application reference (skills, plugins, permission modes): https://code.claude.com/docs/en/desktop
- Extend Claude with skills (where skills live, upload field rules): https://code.claude.com/docs/en/skills
- Hooks reference (hooks fire in the desktop app): https://code.claude.com/docs/en/hooks
- Settings (the desktop app reads the same settings files): https://code.claude.com/docs/en/settings
- Install and manage plugins: https://code.claude.com/docs/en/plugins/install
- Create custom skills, Claude Help Center: https://support.claude.com/en/articles/12512198-how-to-create-custom-skills
- Create custom skills, packaging rules: https://claude.com/docs/skills/how-to
- Skills overview, plans and Capabilities setting: https://claude.com/docs/skills/overview
