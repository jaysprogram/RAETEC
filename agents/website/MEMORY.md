# Website agent memory

Durable facts and decisions, one line each. Link notes for detail.

## Before starting
- Skills: `design-taste-frontend` (preloaded via the agent definition). Restore with `npx skills install` if `.claude/skills/design-taste-frontend/` is missing; it's pinned in `skills-lock.json` and not committed (121 MB).
- The design brief wins over the skill wherever they disagree.

## Business
- 2026-12-17: RAETEC is now an in-home tech help service for older and less tech-confident people. The old site is gone; only the logo carries over.
- The site has two audiences: older adults, and the adult children who often book for them.
- Serves the Orlando, FL area. Run by two founders. No clients yet, so no testimonials or client photos exist.

## Stack
- Bun + Tailwind CSS. Framework not chosen yet.
- Hosting: Render Static Site via `render.yaml`; auto-deploys from `main`.

## Brand
- Logos in `public/`: prefer `logo-color.svg` (light backgrounds) and `logo-white.svg` (dark backgrounds).
- Colors: orange `#F36019`, slate navy `#414E67`. Orange is for accents, not body text.
- No favicon yet; make one from the "R" mark.

## Images and video
- The founder wants AI-generated stock photos, and maybe video. See the design brief's "Photos and video" section.

## Gotchas
- `render.yaml` still uses the old npm build. Update it for Bun before merging to `main`.
- raetec.net is held by a lost Render account until Render support releases it.

## Notes
- [Design brief](notes/2026-12-17-design-brief.md): audience, accessibility rules, brand assets. Start here.
