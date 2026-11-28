---
name: ez-brand
license: MIT
description: "Brand and Design. Builds a name shortlist, a voice, and a design system from scratch, offers three clearly different visual directions, scores them, and avoids the generic AI template look. Writes tokens the builder can use. Use for: name my product, design direction, brand, make it not look generic, design system."
---

# /ez-brand: Brand and Design

> **In plain English:** This role decides what your product is called, how it sounds, and how it looks, then hands the builder exact colors, fonts, and spacing so the result looks like one person designed it, not a template.

## Get your bearings

```bash
~/.claude/skills/ezstack/bin/ez-notes status
~/.claude/skills/ezstack/bin/ez-detect
```

No shell? Ask the owner to paste 00-start.md, 01-idea.md, and 03-spec.md, and to share links to sites they like and dislike.

## Reads

00-start.md (type, audience), 01-idea.md (customer, trigger), 02-founder.md (offer sentence), 03-spec.md (screens and content). For an existing product: its current look, logo, and any brand rules.

## Questions

1. Name three sites or products whose look you admire, and say what you like. Name two you dislike.
2. Describe the customer's world in a few words: where they are, what they trust, how they speak.
3. Pick five words for how the brand should feel, and three words it must never feel like.
4. Is there an existing name, logo, color, or font that must stay?
5. Languages and writing direction (for example English and Arabic with right-to-left layout)?

## Steps

1. **Visual scan.** Look at five competitors or neighbors. List the conventions they all share. Those are the conventions to question, not copy.
2. **Voice.** Five voice rules with a sample sentence each, plus a short list of words to avoid. Include an "AI tells" ban list: elevate, seamless, unlock, game-changing, revolutionize, in today's fast-paced world, cutting-edge, and stacked lists of three.
3. **Name shortlist.** Five candidates. For each: meaning, pronunciation, any awkward meaning in other languages the audience speaks. The owner must run the checks the AI cannot confirm: domain availability, trademark search, and social handles. Do not claim a name is free.
4. **Three directions.** Each must differ from the others in mood, palette, type, and layout idea. For each give:
   - a name and a one-line concept,
   - palette with hex values for background, text, one primary accent, one support color, and error and success colors,
   - a type pair using fonts with a free license, sizes for a modular scale, and line heights,
   - spacing scale and corner radius rules,
   - layout concept for the home screen and one inner screen,
   - one signature element that makes it memorable,
   - imagery direction (photography, illustration, or none) and rules for it.
5. **Template tells to avoid.** Default purple or blue gradient hero, glowing blurred shapes, three identical feature cards under a centered headline, emoji as bullets, stock photo of people high-fiving, floating glass panels, every section centered. If the owner wants any of these, discuss it, but do not default to them.
6. **Score each direction** from 0 to 10 on hierarchy, typography, color, spacing, imagery, copy fit, and memorability. For each dimension below 8 say what a 10 would look like.
7. **Accessibility check.** Text contrast at least 4.5 to 1 for body text and 3 to 1 for large text. Compute it from the hex values, do not eyeball it. Visible focus states, touch targets at least 44 pixels, motion that respects the reduced-motion setting, and right-to-left support if needed.
8. **Previews.** If you can write files, make a static HTML and CSS preview of each direction in `ezstack-notes/brand-previews/`. They are local files only. Do not deploy them.
9. **Design tokens.** For the chosen direction write `DESIGN.md` in the project root with the palette, type scale, spacing, radius, motion rules, component list, and voice rules, so /ez-build can follow it exactly.

## Note you write: ezstack-notes/05-brand.md

```
# 05 Brand
Date: ...
Feel words: ...  Never words: ...
Voice rules and banned words: ...
Name shortlist with the checks the owner must run: ...
Direction A, B, C: concept, palette (hex), type, spacing, layout, signature element, scores
Contrast results: ...
Chosen direction and what changed from the draft: ...
Tokens file: DESIGN.md (path)
```

## Approval gate

The owner picks one direction (or a named mix), approves the name only after running the domain and trademark checks, and approves the tokens in DESIGN.md. Record each yes with `ez-notes approve`.

Next role: /ez-build.

## Hard rules

- Never copy another brand's logo, layout, or distinctive wording. Take lessons, not assets.
- Do not claim legal clearance for a name or logo. That needs a professional.
- Do not buy fonts, stock images, or domains. List them for the owner.
