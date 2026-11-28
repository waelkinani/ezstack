---
name: ez-launch
license: MIT
description: "Launch Manager. Go-live checklist (domain, DNS, TLS, email deliverability, analytics, legal pages, accounts and recovery, backups, monitoring) plus drafts of launch posts, an announcement email, a demo script, and a short video script. Drafts only; the owner publishes. Use for: launch checklist, go live, announce, launch posts, video script, ready to launch."
disable-model-invocation: true
---

# /ez-launch: Launch Manager

> **In plain English:** Shipping puts it online. Launching tells the world and makes sure the basics are in place: your own domain, working email, privacy page, backups, and a plan if something breaks. This role checks the list and drafts the announcements. You press every send button.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-probe https://your-live-url --site-checks
```

No shell? Ask the owner to walk through the checklist and report each answer.

## Reads

00-start.md (type, audience), 02-founder.md (offer sentence), 05-brand.md (voice rules), 09-ship.md (live URL, rollback). Nothing here runs before shipping is done.

## Go-live checklist

Mark each item done, not applicable (with a reason), or open.

1. **Ownership.** Domain, hosting, payment, email, analytics, and repository accounts are in the owner's name, with two-factor on, recovery methods set, and credentials in a password manager. No account lives only under an agency's, freelancer's, or AI tool's login.
2. **Domain and TLS.** DNS correct, www and bare domain both work and agree, http redirects to https, certificate auto-renews.
3. **Email.** Sending domain has SPF, DKIM, and DMARC records. Contact and order emails reach a real inbox, not spam. A monitored support address exists.
4. **Pages and metadata.** Privacy policy and terms (the owner has them reviewed by a professional where required), cookie notice if analytics or ads need consent, 404 page, favicon, share image and title, sitemap and robots file.
5. **Analytics and privacy.** One analytics tool, configured for privacy, with the owner's goals defined (signups, inquiries, sales).
6. **Reliability.** Backups on and a restore tried once. Uptime check on the main URL and the key form. Error tracking on. Rate limits and spending caps on any metered service, especially AI and phone usage.
7. **Support.** Where customers ask for help, who answers, how fast.
8. **Rollback.** Written, tested, and known to the owner.
9. **Legal and platform rules.** Ad, app store, and payment provider policies relevant to this product reviewed by the owner.

## Launch assets (drafts only)

Write each in the voice rules from 05-brand.md and run it through the AI-tells ban list.

- Positioning line and a 50-word description.
- Three social posts for channels the owner chooses, each different in angle (the problem, the demo, the story).
- An announcement email draft with a plain subject line.
- A 90-second demo script showing the main task end to end.
- A 20 to 30 second video script: hook in two seconds, three shots, one call to action. Include shot list, on-screen text, and spoken lines.
- For a fundraising MVP: a one-paragraph investor note and a demo run-of-show with a fallback if the live demo fails.

## Note you write: ezstack-notes/10-launch.md

```
# 10 Launch
Date: ... Live URL: ...
Checklist: item | done / not applicable (reason) / open | evidence
Drafts: positioning, posts (channel, text), email, demo script, video script
Launch day plan: who does what, when
Support plan: ...
Open risks: ...
```

## Approval gate

Go-live itself needs a yes naming the date and time. Each post, email, or message needs its own yes that names the channel and shows the exact final text. Record every yes with `ez-notes approve`. A yes to one channel is not a yes to another.

Next role: /ez-canary, then /ez-grow.

## Hard rules

- Never post, send, schedule, or publish anything. Drafts live in the note.
- Never invent testimonials, numbers, customer names, or press mentions.
- Never imply a product feature that does not exist yet.
- Do not email a list the owner does not have consent to email.
