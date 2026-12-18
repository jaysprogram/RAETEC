# Launch to-do

What has to happen before the new site goes live on `main`. The founders own the items marked **(founders)**; agents own the rest. Check items off as they're done, and replace the matching placeholder in the site copy (`agents/business/notes/2026-12-17-site-copy.md`).

## Contact details (founders)
- [ ] Business phone number → replaces `[PHONE]`
- [ ] Business hours → replaces `[HOURS]`
- [ ] Business email → replaces `[EMAIL]`
- [ ] Callback promise, for example "within one business day" → replaces `[PENDING: callback time]`

## About us (founders)
- [ ] Eli Colon's short bio (Jay's is done)
- [ ] A real photo of Jay and Eli together. Never use a generated image of them.

## Business setup (founders)
- [ ] Register the business; send the legal name for the footer → replaces `[PENDING: legal business name]`
- [ ] Liability insurance. Required before any TV mounting job.
- [ ] Background checks on both founders (optional, but the site can mention them once done)
- [ ] Business Zelle and Cash App accounts in the business's name (not personal accounts)
- [ ] Written answer on whether cameras and doorbells need a Florida license. Until then they stay off the site.

## Site (agents)
- [ ] Business: update the copy with the founders' answers from 2026-12-17 (payments, Jay's bio, Helper Plan limit, free-trip towns)
- [ ] Business: draft the privacy policy page in English and Spanish. Founders review; a lawyer's review is recommended.
- [ ] Website: build the site on the `rebuild` branch (Bun + Tailwind)
- [ ] Website: update `render.yaml` for Bun before merging to `main`
- [ ] Reviewer: review the finished site with Codex before merging
- [ ] Search the site for `[PHONE]`, `[HOURS]`, `[EMAIL]` and `[PENDING` and make sure none are left

## Hosting (founders)
- [ ] Ask Render support to release raetec.net from the old account, then add it to the new site and update DNS
