# Spectrum of applications

EZStack covers a range of work. This page shows how each kind of project moves through the roles, and what to watch for. Paths are the four starting points from the README: new, add, upgrade, modify.

## By starting point

**New, A to Z.** Nothing exists. Run all twelve roles. Use /ez-auto for the first four to save time. Expect the idea and founder roles to change the scope.

**Add a feature.** A product works and needs one more capability. Start with the short form of /ez-idea (who asked, what proof), then /ez-spec and /ez-plan, which must read the existing code first. The plan's test plan includes regression tests for what already works.

**Upgrade or modernize.** The plan begins with an inventory of what exists. /ez-review runs first to find risk in the current state (outdated dependencies, no tests, exposed keys). Then build in slices with tests added before behavior changes.

**Modify.** A contained change or a fix. A small plan, a build, a review, a test, and a ship. For a fix, the first build step is a failing test that shows the bug.

## By kind of project

### Websites and landing pages

Path usually new or modify. Weight: /ez-brand and /ez-launch. Watch for generic template looks, a contact path that does not deliver, missing privacy page, no mobile check, slow images. Probe: `ez-probe URL --site-checks`.

### Web apps and SaaS

Weight: /ez-spec, /ez-plan, /ez-review. Watch for access control on the server, data model and migrations, rate limits on public endpoints, backups, and logs that hold personal data.

### Mobile apps

Weight: /ez-plan (permissions, offline, store rules) and /ez-test (devices, slow networks). Watch for store review rules and for features that need server changes. Store submission is the owner's action.

### AI agents and voice receptionists

Weight: /ez-plan (what the agent may do, tools, handoff to a human), /ez-review (prompt injection, data sent to model providers), /ez-test (scripted conversations, hostile callers, response delay). Watch for spending caps on model and phone usage, call recording consent, and anything the agent says that sounds like a promise.

### Automations and integrations

Weight: /ez-plan (idempotency, retries, alerts) and /ez-test (duplicates, failure injection). Watch for silent failures. A dry-run mode is part of the plan.

### Internal tools and CRMs

Weight: /ez-spec (roles, fields, import and export) and /ez-review (access control, audit trail). Watch for sensitive fields, backups, and what happens when someone leaves the team.

### Ecommerce

Weight: /ez-test (checkout in provider test mode, refunds, tax and shipping totals, order emails) and /ez-launch. Watch for hosted checkout use, policy pages, and legal rules the owner must confirm.

### Content and marketing launches

Weight: /ez-brand and /ez-launch. Everything is a draft until the owner approves each channel and the exact text. Watch for invented claims and AI-sounding copy.

### MVPs for fundraising

Weight: /ez-idea, /ez-founder, and one flow that works end to end in /ez-build. Seed data looks real but is fake. /ez-launch writes a demo run-of-show with a fallback.

## What does not fit

EZStack is not built for regulated medical or financial products that need formal compliance, for large multi-team programs, or for work where the owner will not review decisions. It can help structure those, but the review and approvals must come from qualified people.
