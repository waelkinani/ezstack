# Contributing to EZStack

Thank you for helping. EZStack is a small project with a clear shape, so a short read of this page will save us both time.

## What we welcome

- Fixes to wrong, unclear, or unsafe wording in any skill, guide, or doc
- Better questions, checklists, and edge cases for a role, with a short reason
- New project-type notes (for example a kind of product the roles do not cover well)
- False-alarm and missed-case reports for the careful check
- Fixes and tests for the helper tools in `bin/`
- Help testing on other agents and operating systems, and reports of what worked

## What we ask you not to send

- Large rewrites with no earlier discussion. Open an issue first.
- Text copied from other projects. EZStack is original text. If you were inspired by something, describe the idea in your own words and credit it.
- Changes that add telemetry, automatic updates, outside network calls, or any action that happens without the owner's yes. These break the project's central rule.
- Anything that includes a real key, password, customer name, or personal data. Use obviously fake values.

## Ground rules for text

These are checked by `tests/lint-text.sh`.

- No emojis.
- No em dashes, no en dashes, and no arrow symbols or arrow-like text. Use words, commas, or numbered steps. A plain hyphen in a word, a command, or a path is fine.
- Spell it EZTeck, EZBiz, and EZStack.
- Plain words first. Each skill keeps its "In plain English" box.
- Say what a tool or guard cannot do. Do not overstate.
- Keep each SKILL.md focused. If a role keeps growing, say what to cut.

## Ground rules for a role (SKILL.md)

Each role has: a header with `name` (matching its folder), `license`, and a `description` that says when to use it; a plain-English box; how to get your bearings; what it reads; questions; a numbered procedure; the note it writes; the approval gate; and hard rules. A role that can change the outside world (push, deploy, post, send, delete) must name an approval gate for each such action.

## Ground rules for tools and hooks

- Standard library only (`bash`, Python 3). Python tools start with the two-line `ez-python` header (copy it from any `bin/` Python tool) so they also run where `python3` is missing or is the Windows Store shortcut.
- Read only unless the tool exists to write, and then limit what it writes.
- Never log command text or secrets.
- Hooks must fail open and must never print anything but the documented JSON.
- No network calls except where the owner passes a URL (`ez-probe`).

## How to propose a change

1. Open an issue that says what is wrong and what you would change.
2. Fork the repository and make a branch.
3. Run `tests/run.sh` and `tests/lint-text.sh`. Both must pass. They use a temporary home folder and do not touch your real configuration.
4. Open a pull request. Explain what changed and why, how you tested it, and anything you were unsure about.

## Reporting a security problem

Do not post details publicly if a problem could expose people. Open an issue that says only that you have a security concern, and say how to reach you. A maintainer will reply and arrange a private channel.

## License

By contributing you agree that your contribution is released under the MIT License in `LICENSE`.
