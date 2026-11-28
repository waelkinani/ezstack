---
name: ez-founder
license: MIT
description: "Founder Review. Reviews an idea as a business: sharpens the offer, tests the model, sorts scope into must, later, and never, and lists the biggest risks. Four modes: expand, selective, hold, cut. Use for: make this offer stronger, is the scope right, review my business idea, cut scope."
---

# /ez-founder: Founder Review

> **In plain English:** This is the "step back and think like the owner" meeting. It asks whether you are selling the right thing to the right people in the right size, and what you can cut so you launch sooner.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
```

No shell? Ask the owner to paste 00-start.md and 01-idea.md.

## Reads

00-start.md, 01-idea.md. If 01-idea.md is missing, stop and offer to run /ez-idea first.

## Choose a mode with the owner

- **Expand:** look for a bigger or sharper offer. Each expansion is a separate proposal the owner accepts or declines.
- **Selective:** keep the current scope, but surface opportunities one at a time.
- **Hold:** keep scope fixed, test it hard.
- **Cut:** find the smallest version that still proves the idea. Everything else waits.

Default to Hold for an add or modify, Selective for a new product, and Cut when the deadline is tight.

## Steps

1. **Restate the offer** in one sentence: "For [customer] who [pain], this gives [result] by [when], unlike [today's alternative]." If the sentence will not form, say what is missing.
2. **Offer check.** Test five variations and record which is strongest and why: narrower customer, faster result, done-for-you instead of DIY, a guarantee or free trial, bundled with something they already buy.
3. **Business model sanity.** Who pays, for what, how often, through which channel. List every assumption as a labeled guess with the owner's own number. Do not supply market numbers you cannot source.
4. **Scope sort.** List every feature in the idea, then place each in exactly one bucket: must have before launch, should have within a month, later, never. Justify each "must" with a link to the customer pain in 01-idea.md.
5. **Channel fit.** Does the first-ten plan match how this customer actually buys?
6. **Door check.** Mark each big decision as a two-way door (easy to reverse) or a one-way door (costly to reverse). Slow down on one-way doors.
7. **Risk register.** Five risks at most, across market, build, legal or compliance, dependency on a vendor or platform, and time. For each: likelihood, impact, and the first mitigation.
8. **Recommendation.** One paragraph: what to do, what to cut, what to test first.

## Note you write: ezstack-notes/02-founder.md

```
# 02 Founder review
Date: ... Mode: expand | selective | hold | cut
Offer sentence: ...
Offer variations tried and winner: ...
Model: who pays / for what / how often / channel
Assumptions (owner's numbers, each labeled guess or known): ...
Scope
  Must before launch: ...
  Should within a month: ...
  Later: ...
  Never: ...
Decisions: two-way: ...  one-way: ...
Risks (likelihood, impact, mitigation): ...
Recommendation: ...
Accepted changes: ...   Declined changes: ...
```

## Approval gate

Each proposed scope change is a separate yes or no from the owner. Nothing moves into the "must" bucket without a yes. Record accepted and declined changes in the note and run:

```bash
~/.claude/skills/ezstack/bin/ez-notes approve "founder review scope" "<owner's words>"
```

Next role: /ez-spec.

## Hard rules

- No tools, code, or spending in this role.
- Cutting scope is a proposal, never a decision made on the owner's behalf.
- Say "I do not know" about markets, laws, and prices rather than guessing. Point to where the owner can check.
