# RAETEC

RAETEC's company workspace: the website plus the agents that run the business side and review the work.

RAETEC is an in-home tech help service for older and less tech-confident people: smart home installation, Wi-Fi setup, in-home tech lessons, remote help, and simplifying TVs and remotes. (As of 2026-12-17. It used to be an AI automation agency; only the name and logo carry over.)

- **Founders:** Jay Collazo and Eli Colon. Both speak Spanish, so the service is bilingual.
- **Area:** Orlando, Florida: Orange, Seminole and Lake counties.
- **Pronunciation:** "Ray-tech" (not shown on the site).
- **Core promise:** we are not in sales. We fix, set up and teach; we never sell or upsell.
- **Also offered:** TV wall mounting.

## Status

Open launch items, for the founders and the agents, are in `TODO.md`.

The old React + Vite site still runs from `main` on Render. This `rebuild` branch replaces it.

- Target stack: **Bun** + **Tailwind CSS**. The framework hasn't been chosen yet.
- `public/` holds the RAETEC logos, the only thing kept from the old site.
- `render.yaml` still describes the old npm build. Update it for Bun before merging to `main`, because every push to `main` redeploys the live site.

## Agent team

The main Claude Code session is the **lead**. It plans, hands work to the agents below and decides what ships.

| Agent | Definition | Workspace | Role |
|---|---|---|---|
| business | `.claude/agents/business.md` | `agents/business/` | Positioning, services, pricing, copy, research |
| website | `.claude/agents/website.md` | `agents/website/` | Builds and maintains the site |
| reviewer | `.claude/agents/reviewer.md` | `agents/reviewer/` | Reviews changes with Codex (`codex review`) |

### Workspace rules (every agent)

- Each agent's memory and notes live in `agents/<name>/` and are committed to git.
- `agents/<name>/MEMORY.md` is the index: durable facts and decisions, one line each, plus links to notes. Read it at the start of every task and update it at the end.
- Longer write-ups go in `agents/<name>/notes/YYYY-MM-DD-topic.md`.
- An agent writes only in its own folder. It may read every other agent's folder.
- Handoffs go through notes. Business writes copy into its notes, website builds from them, and the reviewer writes findings into its notes.
- Write absolute dates (2026-12-17), never "yesterday" or "next week".
- Never put secrets, passwords or private customer details in these folders. They're pushed to GitHub.

## Deployment — Render

Hosted as a **Static Site** on Render, defined by the Blueprint in `render.yaml`. It auto-deploys on push to `main`.
`raetec.net` is still attached to an old Render account that was lost. Render support has to release it before it can be added back.
