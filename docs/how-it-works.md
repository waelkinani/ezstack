# How EZStack works

EZStack has four parts.

## 1. Skills

Each role is a folder with one `SKILL.md`: a short header (name, description, license, sometimes hooks) and a body written for the AI and for you. The body follows the same shape in every role:

- a plain-English box
- how to get your bearings (commands to run, and what to do without a shell)
- what the role reads
- questions to ask
- a numbered procedure
- the note it writes
- the approval gate
- hard rules

The description in the header tells the agent when a role fits. Three roles (`/ez-ship`, `/ez-launch`, `/ez-auto`) set `disable-model-invocation: true`, so the agent cannot start them by itself. You type them.

## 2. Notes

Roles hand work to each other through Markdown files in `ezstack-notes/` inside your project. The file names are numbered in flow order. A role reads the notes before it and writes its own. This is how a new session, a different AI, or a person picks up the work without re-explaining. See [notes-format.md](notes-format.md).

The notes folder also holds `approvals.md` (what you said yes to), `auto-decisions.md` (from `/ez-auto`), `context/` (saved handoffs), and a hidden `.path` file recording the path you chose.

## 3. Helper tools

Small commands in `bin/`, installed to `~/.claude/skills/ezstack/bin/`. Skills call them so the AI does not have to improvise.

| Tool | Purpose |
|------|---------|
| `ez-notes` | Create the notes folder, show status, pick the next role, log approvals |
| `ez-detect` | Read a project and report its stack, commands, hosting hints, and risk flags. Runs nothing |
| `ez-context-snapshot` | Capture git state for a handoff |
| `ez-retro-data` | Weekly numbers from git history |
| `ez-secrets-scan` | Find likely secrets in changed files, with masked output |
| `ez-probe` | Health check for a URL or API, with certificate and header checks. GET and HEAD only unless you allow more |
| `ez-careful-check` | Hook: ask before risky shell commands |
| `ez-freeze`, `ez-freeze-check` | Edit lock and its hook |
| `ez-session-start` | Hook: tell the agent notes exist |
| `ez-settings-hook` | Add or remove EZStack hooks in `settings.json` safely |
| `ez-config` | Read and write EZStack settings |
| `ez-doctor` | Health check of the install |

## 4. Hooks

Optional checks that run before a tool call. They return `ask` (you decide) or `deny` (blocked). They fail open. See [safety-and-hooks.md](safety-and-hooks.md).

## The flow in one sentence

Pick a path, then each role reads the last note, does one job, writes its note, and stops at its gate until you say yes.

## Design choices

- **Plain files.** Everything is Markdown, shell, or standard-library Python. You can read all of it.
- **No network.** The tools make no outside calls except `ez-probe`, which only calls the URL you give it.
- **Human gates over automation.** Speed comes from structure and notes, not from skipping approvals.
- **Honest limits.** Every guard states what it cannot catch.
