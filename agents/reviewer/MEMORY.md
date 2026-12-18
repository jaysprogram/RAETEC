# Reviewer memory

Review standards and recurring issues, one line each. Link past reviews for detail.

## Standards
- Nothing merges to `main` that doesn't build: every push there redeploys the live site.
- No secrets or private customer details anywhere in the repo.

- Every AI-generated image passes `scripts/review-image.sh` (Codex, verdict "pass") before it goes on the site.

## Recurring issues
- AI images: hands holding small devices (fused or extra fingers), devices with no markings, malformed people in background picture frames. See the image review note.

## Past reviews
- [2026-12-17 image realism review](notes/2026-12-17-image-realism-review.md): 10 images, 9 kept, `hands-tv-remote` dropped after 3 attempts.
