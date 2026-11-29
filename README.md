# EZStack

**EZStack by EZBiz** is a free, open skill pack that turns an AI coding agent into a small product team. You type a slash command, the agent takes one role (idea coach, founder reviewer, spec author, planner, designer, builder, code reviewer, QA lead, release engineer, launch manager, watcher, retro lead), does that job with a real procedure, and leaves a note for the next role. You stay in charge: the pack is built so that nothing is deleted, sent, paid for, or published without your explicit yes.

It is made for people who want to create, add, upgrade, or modify something, or take a project from idea to production, with an AI doing much of the work and a human making the decisions.

EZStack is a product line of [EZTeck](https://ezteck.vercel.app). It is MIT licensed.

## Contents

- [Who it is for](#who-it-is-for)
- [Spectrum of applications](#spectrum-of-applications)
- [The flow](#the-flow)
- [Install for Claude Code](#install-for-claude-code)
- [Claude Code desktop (no terminal)](#claude-code-desktop-no-terminal)
- [Quick start: an example session](#quick-start-an-example-session)
- [Other agents](#other-agents)
- [No-code mode](#no-code-mode)
- [The commands](#the-commands)
- [Safety model](#safety-model)
- [What EZStack does not do](#what-ezstack-does-not-do)
- [Repository layout](#repository-layout)
- [Docs, contributing, and license](#docs-contributing-and-license)

## Who it is for

- **Solo founders** who are the product, design, engineering, and marketing team at once, and want structure and a second opinion.
- **Startups** that need a repeatable way to go from idea to a reviewed, tested release with a written trail.
- **Entrepreneurs** testing a business idea who want hard questions before they spend money.
- **Small business owners** who want a website, an AI receptionist, an automation, or an internal tool built with AI, and want to understand and approve each step.
- **Non-technical founders working with an AI** who need the AI to explain itself and stop at decision points. Every role has a plain-English box and a no-code mode.
- **Developers** who want a disciplined workflow: a spec, an architecture and test plan, a security-minded review, QA with evidence, and a safe ship process.
- **Agencies and freelancers** who want a consistent delivery process and handoff notes they can show a client.

## Spectrum of applications

Pick a starting point. Each one uses a different slice of the roles.

| Starting point | You say | Roles used |
|----------------|---------|-----------|
| **New product, A to Z** | "I have an idea and want it in production." | idea, founder, spec, plan, brand, build, review, test, ship, launch, canary, grow (or run /ez-auto for the first four) |
| **Add a feature** | "My product needs this new capability." | idea (short), spec, plan, build, review, test, ship, canary |
| **Upgrade or modernize** | "It is old, slow, insecure, or dated." | plan (starts with an inventory), review, build, test, ship, canary |
| **Modify** | "Change this one thing, or fix this." | plan (small), build, review, test, ship |

What people use it for:

- Websites and landing pages
- Web apps and SaaS products
- Mobile apps
- AI agents and voice receptionists
- Automations and integrations
- Internal tools and CRMs
- Ecommerce stores
- Content and marketing launches
- MVPs for fundraising demos

The build, test, and review roles carry notes for each of these types. See [docs/applications.md](docs/applications.md) for a worked outline of each.

## The flow

EZStack is a process, not a pile of prompts. Each role reads what the earlier roles wrote.

Think, define, design, build, check, release, operate.

| Step | Command | What it does | Note it writes |
|------|---------|--------------|----------------|
| 0 | /ez-start | Asks what you are doing, inspects the repo, picks the path | 00-start.md |
| 1 | /ez-idea | Hard questions on customer, pain, evidence, smallest version | 01-idea.md |
| 2 | /ez-founder | Sharpens the offer, tests the model, sorts scope into must, later, never | 02-founder.md |
| 3 | /ez-spec | Numbered requirements with acceptance criteria | 03-spec.md |
| 4 | /ez-plan | Architecture, data flow, edge cases, security design, test plan, tasks, budget bands, rollback | 04-plan.md |
| 5 | /ez-brand | Name shortlist, voice, three design directions, tokens | 05-brand.md, DESIGN.md |
| 6 | /ez-build | Builds in small tested slices on a branch | 06-build.md |
| 7 | /ez-review | Code and product review, security checklist, secrets scan | 07-review.md |
| 8 | /ez-test | QA with evidence: browser, API, mobile, accessibility, abuse cases | 08-test.md |
| 9 | /ez-ship | Checks, PR, CI, preview, production deploy, tag, rollback ready | 09-ship.md |
| 10 | /ez-launch | Go-live checklist, launch drafts, video script | 10-launch.md |
| 11 | /ez-canary | Watches the live product at fixed times | 11-canary.md |
| 12 | /ez-grow | Weekly retro from git history and real numbers | 12-grow.md |

Helpers: /ez-auto (runs steps 1 to 4 and brings you one batch of decisions), /ez-save and /ez-resume (hand off between sessions), /ez-careful, /ez-freeze, and /ez-guard (safety).

Notes live in an `ezstack-notes/` folder inside your project. They are plain Markdown for people to read.

## Install for Claude Code

**Requirements:** [Claude Code](https://code.claude.com/docs), `git`, `bash`, and Python 3. Works on macOS, Linux, and Windows (with Git for Windows, which Claude Code on Windows uses anyway). No package manager, no build step.

### Quick setup

**Windows, one line.** Open PowerShell (Start menu, type PowerShell) and paste:

```powershell
irm https://raw.githubusercontent.com/waelkinani/ezstack/main/install.ps1 | iex
```

**Windows, double-click.** If you already cloned or unzipped EZStack, open the folder and double-click `setup.cmd`. It finds Git Bash, checks Python, runs setup, and tells you what happened.

**macOS and Linux, one line.** Open Terminal and paste:

```bash
curl -fsSL https://raw.githubusercontent.com/waelkinani/ezstack/main/install.sh | bash
```

Both one-liners only do two things: clone EZStack into a folder called `ezstack` in your home folder (or `git pull` if it is already there), then run setup. Read [install.ps1](install.ps1) or [install.sh](install.sh) first if you like.

Then restart Claude Code, open it in **any** project folder, and type `/ez-start`.

> **Windows note.** PowerShell and Git Bash are different. In PowerShell 5.1, `cd ezstack && ./setup` fails because `&&` is not allowed there, and `setup` is a bash script anyway. Use the one line above, double-click `setup.cmd`, or open **Git Bash** and run `bash setup`. If Python is missing, Windows may answer with "Python was not found ... Microsoft Store". That is a shortcut, not Python. Install Python from [python.org](https://www.python.org/downloads/), tick **Add python.exe to PATH**, and run setup again.

### Where everything lives

![Where EZStack lives: the skills in ~/.claude/skills, the EZStack folder as installer source, and your projects with their own notes](docs/images/where-it-lives.png)

```
  YOUR HOME FOLDER
  |
  |-- .claude/skills/          1. THE SKILLS (global, installed once)
  |     ez-start/ ez-plan/ ...    Claude Code finds them from every folder.
  |     ezstack/bin/              Helper tools and safety hooks.
  |
  |-- ezstack/                 2. THE EZSTACK FOLDER (installer source)
  |     setup, setup.cmd          Can live anywhere. Keep it to update:
  |                               git pull, then run setup again.
  |
  |-- any-project/             3. YOUR PROJECTS (as many as you like)
        ezstack-notes/            Made the first time a skill saves notes there.
                                  Each project keeps its own notes.
```

You do not create a special folder for EZStack projects, and you do not copy anything into your projects. Open Claude Code in any folder, old or new, and the `/ez-` commands are there. The only thing EZStack writes inside a project is its `ezstack-notes/` folder, and only when you run a skill there. Your settings (like careful on or off) live in `~/.ezstack/`.

### Manual setup

```bash
git clone --depth 1 https://github.com/waelkinani/ezstack.git
cd ezstack
bash setup
```

On Windows, run those three lines in **Git Bash**, not PowerShell. Type them rather than pasting if the paste adds odd characters.

`setup` does four things and prints each one:

1. Checks `bash` and `git`, and finds a Python 3 that really runs (`python3`, `python`, or `py -3`). The Windows Microsoft Store shortcut does not count.
2. Copies each `skills/ez-*` folder into `~/.claude/skills/`, one folder per skill, which is where Claude Code looks. It will not overwrite a skill with the same name that EZStack did not install, unless you pass `--force`.
3. Copies the helper tools to `~/.claude/skills/ezstack/` (a tools folder, not a skill).
4. Registers the always-on safety hooks (careful, freeze, and session start) in `settings.json`. It makes a timestamped backup first. Pass `--no-guards` to skip.

If no working Python is found, steps 1 to 3 still happen, the hooks are skipped, and setup ends with exit code 3 and the exact fix. It never edits your CLAUDE.md, never sends anything over the network, and never runs anything inside your projects.

Options:

| Option | Meaning |
|--------|---------|
| `--hooks` | Register the always-on hooks (this is the default) |
| `--no-guards` | Skip the always-on hooks; do not touch settings.json |
| `--no-hooks` | Same as `--no-guards` |
| `--link` | Link to this folder instead of copying (for contributors) |
| `--skills-dir DIR` | Install somewhere other than `~/.claude/skills` |
| `--force` | Replace a same-named skill that EZStack did not install |
| `--dry-run` | Show what would happen and change nothing |
| `--uninstall` | Remove skills, tools, and hooks. Your notes and settings in `~/.ezstack` stay |

Check health any time (in Git Bash on Windows):

```bash
~/.claude/skills/ezstack/bin/ez-doctor
```

Every line should say `ok`. A `warn` line says what to run to fix it.

To update, run the same one-liner again, or `git pull` in the EZStack folder and run setup again. To remove EZStack, run `bash setup --uninstall`. More detail is in [docs/install.md](docs/install.md).

## Claude Code desktop (no terminal)

You do not need a terminal. The Claude desktop app has a **Code** tab that runs Claude Code with a graphical interface ([Anthropic's desktop guide](https://code.claude.com/docs/en/desktop-quickstart)). The desktop app reads the same skills folder, settings files, and hooks as the terminal version, so EZStack works there.

> We wrote these steps from Anthropic's documentation. We have not yet tested them inside the desktop app. If something differs on your machine, please open an issue.

**Route A, recommended: let Claude run setup for you.** This installs everything, including the always-on safety guards.

1. On the GitHub page for this repository, choose **Code**, then **Download ZIP**. Unzip it.
2. Open the Claude desktop app and click the **Code** tab. In the row under the prompt box, choose **Local**, then open the unzipped folder as your project folder.
3. Keep the permission mode on **Manual**, so Claude asks before it runs anything. Type: `Read the file named setup and tell me in plain words what it changes. Then run bash setup --dry-run and show me the result.`
4. If you are happy with it, type: `Now run bash setup.` Approve the command when the app asks.
5. Start a new session, or quit and reopen the app. Open your own project folder, type `/`, and pick `ez-start` (or type `/ez-start`).

**Route B: copy the folders yourself, no commands at all.** Download `ezstack-claude-code-skills.zip` from the [Releases page](../../releases), unzip it, and follow `INSTALL.txt` inside. In short: copy the folders from `ezstack-skills/skills/` into the `.claude/skills` folder in your home folder. This route installs the skills and the helper tools but not the always-on guards. `/ez-careful`, `/ez-freeze`, and `/ez-guard` still work when you call them.

**Route C: the Claude app's Skills page.** In the Claude app (web or desktop), go to **Customize**, then **Skills**, then **+**, **Create skill**, **Upload a skill**, and pick a zip. The Releases page has one zip per skill (`ez-start.zip`, `ez-idea.zip`, and so on) and one bundle of all of them. This gives you 16 of the 19 skills for chat and Cowork, with no helper tools and no guards. It is the right choice for the thinking roles (`ez-start`, `ez-idea`, `ez-founder`, `ez-spec`, `ez-plan`) in plain chat. Anthropic only accepts a few header fields in uploads, so these zips are built by `scripts/build-zips` with the Claude Code-only fields removed.

| | Terminal | Desktop Code tab | Skills page upload |
|---|---|---|---|
| `/ez-` slash commands | Yes | Yes | Skills load by name; slash commands are not documented for uploads |
| Notes saved in your project | Yes | Yes | No project folder; the skill gives you text to save |
| Helper tools (`ez-notes`, `ez-doctor`) | Yes | Yes, needs bash and Python 3 | No |
| Always-on safety guards (hooks) | Yes | Yes with Route A | No, hooks exist only in Claude Code |
| `/ez-careful`, `/ez-freeze`, `/ez-guard` | Yes | Yes | Not included |

The full research, with links to Anthropic's pages, is in [docs/desktop.md](docs/desktop.md).

## Quick start: an example session

This is a short, invented session to show the feel. Your AI's wording will differ.

```
you:     /ez-start
agent:   What are you trying to do? Create something new, add to something that
         exists, upgrade it, change part of it, or go from idea to production?
you:     New. A booking page and phone assistant for my dog grooming shop.
agent:   Who is it for, and what should be true in 30 days if this goes well?
you:     Customers who book by phone. I want fewer missed calls.
agent:   Path: new. Type: AI agent plus website. Saved to ezstack-notes/00-start.md.
         Do you approve the path and this off-limits list: no real customer
         data in testing, no changes to my domain until launch?
you:     Yes to both.
agent:   Next: /ez-idea.

you:     /ez-idea
agent:   Who has this problem? Describe one real person.
...
```

After `/ez-idea` and `/ez-founder` you can run `/ez-spec` and `/ez-plan`, or run `/ez-auto` to do all four in order. Then `/ez-brand`, `/ez-build`, and so on. A fuller walkthrough with a fictional startup is in [guide/EZStack-guide.md](guide/EZStack-guide.md).

## Other agents

The skills are Markdown files with a small header. The roles and procedures do not depend on Claude Code. The safety hooks and the `ez-` helper commands do depend on a shell and, for hooks, on Claude Code's hook system.

- **Agents that read a skills folder** (some versions of Codex CLI, Cursor, Gemini CLI, and others): copy the `skills/ez-*` folders into that tool's skills folder, following its documentation, or point it at `skills/`. The helper tools run from anywhere: call them by path, for example `bin/ez-notes status`. We have not tested these agents. Treat them as untested until you have tried one, and tell us what you find.
- **Agents that read an instructions file** (AGENTS.md, rules files): paste a role's body into the instructions, or add a line telling the agent to read `skills/ez-plan/SKILL.md` when you type `/ez-plan`.
- Hooks are Claude Code only. On other agents, rely on that tool's own approval settings.

## No-code mode

You do not need a terminal. Use any chat AI (ChatGPT, Claude, Gemini, or another).

1. Open `skills/ez-start/SKILL.md` on GitHub and copy everything after the header block at the top (the part between the two lines of three dashes). Paste it into a new chat with the line: "Follow these instructions. Start now."
2. Answer the questions one at a time. At the end the AI writes a note. Copy the note into a document on your computer, named `00-start.md`.
3. For the next role, open its file (for example `skills/ez-idea/SKILL.md`), paste it into a new chat, and then paste the notes the role says it reads. Then answer its questions.
4. Keep every note. The notes are the memory. If a chat gets long, paste the notes into a new chat and continue.
5. Skip the lines that start with a shell command. The AI will not run them. Where a role says "write the note", the AI gives you the text instead and you save it.

Things to know in no-code mode:

- The AI cannot check your real website or code unless you paste it in. Roles that need to look at code (/ez-review, /ez-test) will ask you to paste files or describe what you see, and will tell you what they could not check.
- Never paste passwords, API keys, or customer data into a chat.
- Safety rules still apply, but nothing enforces them. Say "stop and ask me" if you see the AI propose something risky.

See [docs/other-agents-and-no-code.md](docs/other-agents-and-no-code.md) for a longer version.

## The commands

| Command | Role |
|---------|------|
| /ez-start | Router. Picks the path and project type |
| /ez-idea | Idea Coach. Hard questions and an honest verdict |
| /ez-founder | Founder Review. Stronger offer, smaller scope, risk list |
| /ez-spec | Spec Author. Requirements with acceptance criteria |
| /ez-plan | Planner and Architecture Review. Design, edge cases, tests, tasks, budget bands |
| /ez-brand | Brand and Design. Name, voice, three directions, tokens |
| /ez-build | Builder. Small tested slices, owner approves each |
| /ez-review | Code and Product Review. Correctness, security, privacy, copy |
| /ez-test | QA Lead. Real-use testing with evidence |
| /ez-ship | Release Engineer. PR, CI, preview, production, rollback |
| /ez-launch | Launch Manager. Go-live checklist and launch drafts |
| /ez-canary | Post-launch Watch. Scheduled checks and rollback thresholds |
| /ez-grow | Retro and Growth. Weekly review and the next three fixes |
| /ez-auto | Auto Pipeline. Runs idea through plan, one batch of decisions |
| /ez-save | Save Context. Handoff file for a later session |
| /ez-resume | Resume Context. Verify and continue |
| /ez-careful | Safety Guard. Ask before risky commands |
| /ez-freeze | Edit Lock. Limit edits to one folder |
| /ez-guard | Full Safety. Careful and freeze together |

`/ez-ship`, `/ez-launch`, and `/ez-auto` are marked so the AI cannot start them on its own. You have to type them.

## Safety model

- **Approval gates.** Every role names what you must say yes to. Pushing, merging, deploying, posting, sending, paying, deleting, and connecting accounts each need their own explicit yes. A yes covers only the action it named.
- **Hooks (on by default).** A check before shell commands asks on destructive, publish, send, and spend actions and blocks a few catastrophic ones. A check before file edits enforces a freeze folder. Both fail open: if a hook breaks, your work is not locked out. Pass `--no-guards` at setup to skip them.
- **No telemetry.** EZStack sends nothing anywhere. There is no analytics and no update check. Its logs record a rule name and a time, never command text.
- **Secrets.** A scanner looks for keys before review and ship. Roles never ask for passwords or keys in chat.
- **Limits.** The hooks read command text with patterns. They stop accidents, not determined misuse, and they are not a sandbox. For hard limits, use Claude Code's own permission settings. Details are in [docs/safety-and-hooks.md](docs/safety-and-hooks.md).

## What EZStack does not do

- It does not guarantee better code, a better business, or a successful launch. It gives structure, second looks, and a paper trail. You check the work.
- It is not legal, tax, medical, or financial advice. Roles flag where a professional is needed.
- It does not ship its own browser. Roles that need a browser use whatever browser tool your agent has, and fall back to manual scripts.
- Costs and timelines it gives are labeled estimates. Verify prices on the vendor's own page.

## Repository layout

```
setup                  installer for macOS, Linux, and Git Bash (also --uninstall)
setup.cmd, setup.ps1   Windows double-click setup (finds Git Bash, runs setup)
install.sh, install.ps1  one-line installers (git clone, then setup)
VERSION
bin/                   helper tools and hooks (ez-notes, ez-detect, ez-probe, ...)
skills/ez-*/SKILL.md   one folder per slash command
docs/                  install, how it works, safety, notes format, applications
guide/                 plain-English walkthrough with a fictional example
scripts/               build-zips: makes the no-terminal downloads
handout/               one-page take-home
tests/                 install and tool tests, text lint
```

## Docs, contributing, and license

- [docs/desktop.md](docs/desktop.md) for the no-terminal routes and what works where
- [docs/](docs/) for install, how it works, safety, the notes format, applications, other agents, and troubleshooting
- [guide/EZStack-guide.md](guide/EZStack-guide.md) for a plain-English walkthrough
- [handout/EZStack-one-pager.md](handout/EZStack-one-pager.md) for a one-page summary
- [CONTRIBUTING.md](CONTRIBUTING.md) to propose changes

MIT License. See [LICENSE](LICENSE).

EZStack is by EZBiz, a product line of [EZTeck](https://ezteck.vercel.app).
