# Other agents and no-code mode

## What is portable

The roles, questions, procedures, and note formats are plain Markdown. They work in any AI that can read them. What is Claude Code specific:

- the header fields `hooks` and `disable-model-invocation`
- the always-on hooks registered in `settings.json`
- the slash-command menu

The helper tools in `bin/` run anywhere with `bash` and Python 3 (they find it through `bin/ez-python`). Call them by path.

## Agents that read a skills folder

Some agents read a folder of skills much as Claude Code does. Copy the `skills/ez-*` folders into the folder that agent uses, following its documentation, and keep the tool paths correct (edit them in the copies, or put `bin/` on your PATH and change the text to match). We have not tested EZStack on these agents. Treat the result as untested and report what works.

## Agents that read an instructions file

Add a short entry to the agent's instructions file (for example AGENTS.md):

```
When I type /ez-plan, read skills/ez-plan/SKILL.md from the EZStack folder
and follow it. The same for every /ez- command. Read ezstack-notes first.
```

Keep the EZStack folder in a known place and say where.

## No-code mode in detail

You need a chat AI and a place to keep documents. No terminal.

1. **Pick a role.** Start with `skills/ez-start/SKILL.md`.
2. **Paste the body.** Copy everything after the header block at the top (the part between the two lines of three dashes). Add: "Follow these instructions. Start now."
3. **Answer one question at a time.** The AI will explain terms and give a recommended answer when you are stuck.
4. **Save the note.** When the role finishes, it gives you the note as text. Save it as a file with the name the role gives, for example `01-idea.md`.
5. **Next role.** Open a new chat. Paste the next role's body, then paste the notes it reads. Many chats forget, so the notes are the memory.
6. **Skip shell lines.** Any line that begins with a command in a code block (`ez-notes`, `ez-detect`, and so on) is for AIs with a terminal. In no-code mode, ignore it. The role gives the same information as text.

## What changes without a terminal

| Role | In no-code mode |
|------|-----------------|
| /ez-start, /ez-idea, /ez-founder, /ez-spec, /ez-plan, /ez-brand | Work fully |
| /ez-build | The AI writes code and instructions one slice at a time. You apply them or hand them to a developer |
| /ez-review | Paste the code or screenshots. The AI says what it could not check |
| /ez-test | The AI writes a manual test script and a results table. You fill it in |
| /ez-ship | The AI gives a numbered checklist. You or your developer run each step |
| /ez-launch | Works fully, as drafts. You post |
| /ez-canary | You paste what you see in your dashboards |
| /ez-grow | Paste your numbers and customer comments |
| /ez-careful, /ez-freeze, /ez-guard | Nothing is enforced. Say "stop and ask me" if you see anything risky |

## Staying safe in a chat

- Never paste passwords, API keys, or customer data.
- Do not let an AI log in to accounts for you in a chat you do not control.
- You decide what is published, sent, or paid for. The AI drafts.
