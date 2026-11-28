# EZStack guide, in plain English

This guide walks through every EZStack step with one invented example. The company, the people, and the numbers are made up. Any likeness to a real business is an accident.

## The example

Maya lives in an apartment and loves plants, but her friends keep killing theirs. She wonders whether to start **Fernhill**, a plant box subscription for apartment dwellers: a small plant, a care card, and reminders by text. She has never built software. She uses an AI coding agent and wants to go from idea to a live site, with an AI helper that answers customer questions by chat.

She will use the **new** path.

## Before you start

Install EZStack once (see the README). Open your project folder in Claude Code. Type `/ez-start`.

Two things to know:

- **Roles.** Each slash command is a role, like a person on a small team. One job each.
- **Notes.** Each role writes a short note for the next role in a folder called `ezstack-notes`. That is the team's memory.

And one promise: the AI asks before it deletes, sends, pays for, or publishes anything. You say yes or no.

## Step 0: /ez-start, the front door

**What it does.** Asks what you are doing and what exists today, then picks your path.

**Maya's session, shortened.**

```
agent: What are you trying to do?
Maya:  Start something new. A plant box subscription with a helper chat on the site.
agent: What exists today?
Maya:  Nothing. Not even a name.
agent: What should be true in 30 days?
Maya:  Ten people have asked to buy.
agent: Path: new. Type: website plus AI agent. Off limits: no real customer data in testing,
       no spending without asking. Do you approve?
Maya:  Yes.
```

**What it writes.** `00-start.md`: goal, path, type, 30-day target, off-limits list.

**You approve.** The path and the off-limits list.

## Step 1: /ez-idea, the idea coach

**What it does.** Asks hard questions before you spend a week building. It does not flatter.

**A taste.**

```
agent: Who has this problem? Describe one real person.
Maya:  Apartment dwellers who like plants.
agent: That is a category. Name one person and their situation.
Maya:  My friend Dee. Small apartment, north-facing window, has killed three plants.
agent: What does she do today, and what does it cost her?
Maya:  Buys a plant, forgets to water it, buys another. A few plants a year.
agent: Evidence so far?
Maya:  I asked six friends. Four said they would try it. Nobody has paid.
agent: I will label that as anecdote, not paid. Riskiest assumption?
Maya:  That people want reminders more than they want the plant.
```

**What it writes.** `01-idea.md` with the customer, the evidence labels (none, anecdote, repeated, paid), the smallest useful version, a 30-day stop rule, and a verdict.

**Maya's verdict.** Proceed, but first test the riskiest assumption cheaply: a one-page signup form that offers the reminders alone.

**You approve.** That the evidence labels are honest, and proceed, rework, or stop.

## Step 2: /ez-founder, the founder review

**What it does.** Steps back and asks whether you are selling the right thing, at the right size.

**What happened.** It restated the offer: "For apartment dwellers who keep killing plants, Fernhill sends a hard-to-kill plant and a text reminder schedule, so the plant is alive in three months." It tried five variations and found that the reminders-first version was strongest. It sorted features:

- Must before launch: signup page, plant list, text reminders for watering.
- Within a month: gift option.
- Later: plant swap with other members.
- Never: a mobile app for now.

**What it writes.** `02-founder.md`.

**You approve.** Each scope change, one at a time. Maya declined "gift option within a month" and moved it to later. That is her call.

## Step 3: /ez-spec, the spec

**What it does.** Writes the promise: exactly what will exist, with a way to check each piece.

**A taste of the output.**

```
R1  A visitor can sign up with name, email, mobile number, and plant choice.
    Acceptance: Given a visitor on the signup page, when they submit valid details,
    then they see a confirmation and receive a welcome message.
    Failure case: Given an invalid mobile number, then they see which field to fix
    and nothing is saved.
R2  A member receives a watering reminder at the schedule for their plant.
    Acceptance: ...
```

It also asks about data: who sees phone numbers, how long they are kept, and how a member can ask to be removed. It lists open questions rather than hiding them.

**What it writes.** `03-spec.md`.

**You approve.** The spec is now the contract. Any later change gets a dated entry that you approve again.

## Step 4: /ez-plan, the blueprint

**What it does.** Decides how to build it, what could go wrong, and how to test it.

**What it covered, in plain terms.**

- **What to build and what to reuse.** A simple site and an off-the-shelf text message service, rather than building messaging from scratch.
- **Where data goes.** A signup travels from the browser to the server to a database, and from the server to the text service. At each hop: what is checked, and what happens if it fails.
- **What could go wrong.** Two signups at once. A mobile number typed with spaces. The text service being down. A member who replies STOP. Each has an answer written down.
- **Security and privacy.** Only the owner can see the member list. The text service key lives in a protected setting, never in the code. Members can ask to be deleted.
- **Tests.** For each requirement, the tests that prove it.
- **Tasks and dates.** Small tasks in order, with date ranges.
- **Cost.** Monthly running costs and setup costs shown as low, expected, and high bands, each marked "estimate, check the provider's pricing page".
- **Going live and going back.** Preview first, then live, with written steps to roll back.

**What it writes.** `04-plan.md`.

**You approve.** Four separate things: the design choices, the accounts you will open and pay for yourself, your spending ceiling, and the task list.

## Shortcut: /ez-auto

Steps 1 to 4 can run back to back with `/ez-auto`. It still asks you the questions only you can answer. It makes low-risk calls itself and writes them down. It brings the big decisions to you in one list, with a recommendation for each. It never decides money, law, anything public, customer data, or deleting for you.

## Step 5: /ez-brand, name and look

**What it does.** Chooses the name, the voice, and the look.

**What happened.** Five name candidates, with the checks Maya must run herself: whether the web address is free, whether the name is already trademarked, and whether the social handles exist. The AI cannot confirm those, and it says so.

It offered three different looks, each with exact colors, fonts, and spacing, and it avoided the stock template look: no gradient hero, no glowing shapes, no row of three identical cards. Each direction got a score out of 10 with notes on what would make it a 10. It checked that text is readable against its background by calculating the contrast, not by eye.

**What it writes.** `05-brand.md` and `DESIGN.md`.

**You approve.** The direction, the name (after your own checks), and the design rules.

## Step 6: /ez-build, building in small pieces

**What it does.** Builds one small piece at a time, on a separate branch, with tests.

**How it feels.** The AI says: "Slice 1 is the signup form and confirmation, covering R1. I wrote a test for a bad phone number and it fails, as expected. Now I will make it pass." After each piece you see it working, and you say yes or ask for a change. Every piece is one commit, so it can be undone alone.

**Rules it keeps.** No new tool without a reason and your yes. Keys are never put in code. No real customer data while testing. New ideas go into a "parking lot" list, not into the work.

**What it writes.** `06-build.md`, a log of each piece and how to undo it.

**You approve.** Each slice, and separately any new tool, account connection, or spending.

## Step 7: /ez-review, the second look

**What it does.** Reads the work like a picky senior colleague.

**What it checked, in plain terms.**

- Does each promise in the spec have working code and a test?
- Could one member see another member's details by changing a number in the address bar?
- Are any keys sitting in the files? A scanner runs for this.
- Is anything stored or logged that should not be, like phone numbers in a log?
- Does the privacy page match what the site really does?
- Does the writing sound like a robot? It flagged "unlock a seamless plant journey" and suggested Maya's own plain words.

**What it writes.** `07-review.md`, with problems listed as blocker, high, medium, or low.

**You approve.** For each problem: fix it, put it off, or accept the risk. A blocker cannot be put off. It can only be fixed, or accepted in writing in your own words.

## Step 8: /ez-test, like a customer

**What it does.** Uses the product the way a customer would, and the way a careless person would.

**What happened.** It signed up as a test member on a phone-sized screen, tried the keyboard only, pasted a long name, submitted twice quickly, tried a number with spaces, and asked the helper chat to ignore its instructions. Every result has a note of what was tried and what happened. One bug appeared: the confirmation page broke on very long names. The AI wrote a test that failed, asked Maya whether to fix it, fixed it, and showed the test passing.

**What it writes.** `08-test.md`.

**You approve.** Ship, fix first, or hold.

## Step 9: /ez-ship, going live safely

**What it does.** Runs every check, shows proof, and asks before each step that other people can see.

**The order.** Checks pass. A pull request is prepared and shown to Maya. She says yes, and the code is sent. The automatic checks run. She says yes to merging. A preview version goes up and gets checked. She says yes to going live. The live site is checked. The way back is written down before the live step.

**What it writes.** `09-ship.md`.

**You approve.** Four separate yeses: send the code, merge, go live, and tag the release. A yes to one is not a yes to the next.

## Step 10: /ez-launch, telling people

**What it does.** Checks the basics are in place and drafts the announcements.

**The checklist.** Your own accounts with two-step sign-in. The web address works with and without "www". Email you send arrives and does not land in spam. Privacy page, error page, share image. Backups on, and a restore tried once. Spending caps on text messages. A written way back.

**The drafts.** Three short posts with different angles, an announcement email, a 90-second demo script, and a short video script (hook, three shots, one call to action). They are drafts only.

**What it writes.** `10-launch.md`.

**You approve.** The go-live time, and every post or email, one at a time, with the exact words shown. You press every send button.

## Step 11: /ez-canary, the watch

**What it does.** Checks the live product at set times: right away, after 15 minutes, 1 hour, 24 hours, and 7 days.

**What it looks at.** Is the site up and fast compared with normal? Does the signup still work? Any new errors? Did the emails and texts go out? Is spending on pace to hit a cap? If something goes badly wrong, it recommends going back and waits for Maya's yes.

**What it writes.** `11-canary.md`.

## Step 12: /ez-grow, the weekly look back

**What it does.** Once a week, reviews what shipped, what broke, what customers said, and what to do next.

**What happened.** The numbers from the code history showed lots of small fixes to the signup page, which pointed to a design problem. Customer messages showed people wanted to choose a plant before signing up. Against Maya's 30-day target of ten people asking to buy, she had seven. The AI ranked three next fixes by impact and effort. Maya chose two. They go back through `/ez-start` as small changes.

**What it writes.** `12-grow.md`, one dated block per week.

## Helpers

- **/ez-save** and **/ez-resume.** At the end of a day, save a handoff. Next time, resume. The AI checks that nothing changed behind its back and asks before it continues.
- **/ez-careful.** Asks before risky commands.
- **/ez-freeze.** Limits changes to one folder.
- **/ez-guard.** Both together.

## The rule that matters most

You approve. The AI does the work and shows you the evidence. You decide what is deleted, sent, paid for, published, or connected. If you ever wonder whether you said yes to something, check `ezstack-notes/approvals.md`.

## Without a terminal

Every role also works in an ordinary chat window. Paste the role's text, answer the questions, and save the note it gives you. See the README section on no-code mode.

## Check the AI's work

EZStack gives structure and second looks. It does not guarantee a good result. Check the work, ask for the evidence, and use a professional for legal, tax, and security questions that matter.
