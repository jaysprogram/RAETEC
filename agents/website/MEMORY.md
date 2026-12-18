# Website agent memory

Durable facts and decisions, one line each. Link notes for detail.

## Before starting
- Skills: `design-taste-frontend` (preloaded via the agent definition). Restore with `npx skills install` if `.claude/skills/design-taste-frontend/` is missing; it's pinned in `skills-lock.json` and not committed (121 MB).
- The design brief wins over the skill wherever they disagree.

## Business
- 2026-12-17: RAETEC is now an in-home tech help service for older and less tech-confident people. The old site is gone; only the logo carries over.
- The site has two audiences: older adults, and the adult children who often book for them.
- Serves the Orlando, FL area. Run by two founders, Jay Collazo and Eli Colon. No clients yet, so no testimonials or client photos exist.
- RAETEC is pronounced "Ray-tech" (for reference only; don't show it on the site). Both founders speak Spanish: plan for an English and Spanish site.
- Service area: Orlando, FL, covering Orange, Seminole and Lake counties.
- No founder photos yet. Never generate images of Jay or Eli; use scenes until real photos exist.
- Core promise to feature prominently: **we are not in sales.** We fix, set up and teach; we never sell or upsell.
- Phone, hours, email: to be decided; keep the placeholders. Open launch items are tracked in `TODO.md` at the project root.
- Payments: Zelle, Cash App, checks, cash. No card payments, so no checkout on the site.
- TV wall mounting is a confirmed service (added 2026-12-17).

## Stack
- Bun + Tailwind CSS. Framework not chosen yet.
- Hosting: Render Static Site via `render.yaml`; auto-deploys from `main`.

## Brand
- Logos in `public/`: prefer `logo-color.svg` (light backgrounds) and `logo-white.svg` (dark backgrounds).
- Colors: orange `#F36019`, slate navy `#414E67`. Orange is for accents, not body text.
- No favicon yet; make one from the "R" mark.

## Images and video
- Order: licensed stock first (via the skill), else `scripts/generate-image.sh` (GPT Image through Codex, ~1 min each). Details in the design brief's "Photos and video" section.
- Every image is logged in [notes/images.md](notes/images.md) with its Codex review score. `doorbell-porch` is on hold until doorbell installs are confirmed as a service.
- 2026-12-17: 8 usable images in `public/images/` (plus the doorbell on hold). `hands-tv-remote` was dropped after failing review 3 times, so ignore its alt text in the site copy; use `tv-mounted-wall` for the TV service.
- Site copy (English + Spanish) is in `agents/business/notes/2026-12-17-site-copy.md`.

## Gotchas
- `render.yaml` still uses the old npm build. Update it for Bun before merging to `main`.
- raetec.net is held by a lost Render account until Render support releases it.

## Notes
- [Design brief](notes/2026-12-17-design-brief.md): audience, accessibility rules, brand assets. Start here.
