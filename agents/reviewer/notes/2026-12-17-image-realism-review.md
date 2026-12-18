# Image realism review, 2026-12-17

Reviewer: OpenAI Codex via `scripts/review-image.sh` (read-only, one image per session, fixed JSON verdict). Flagged images were regenerated with a targeted fix and reviewed again.

| Image | Attempt 1 | Attempt 2 | Attempt 3 | Result |
|---|---|---|---|---|
| hands-tv-remote | regenerate 8/10 | regenerate 8/10 | regenerate 7/10 | dropped |
| family-porch-phone | regenerate 8/10 | pass 9/10 |  | used |
| phone-safety-glasses | regenerate 8/10 | pass 9/10 |  | used |
| remote-help-call | regenerate 8/10 | pass 9/10 |  | used |
| smart-speaker-kitchen | regenerate 8/10 | pass 9/10 |  | used |
| video-call-family | regenerate 8/10 | pass 9/10 |  | used |
| wifi-mesh-router | regenerate 8/10 | regenerate 8/10 | pass 9/10 | used |
| hero-kitchen-tablet | pass 9/10 |  |  | used |
| tv-mounted-wall | pass 9/10 |  |  | used |
| doorbell-porch | pass 9/10 |  |  | on hold (licensing) |

## Issues found

- **hands-tv-remote:** The remote at the center has a blank circular pad and raised buttons with no visible labels or symbols, making it look like a prop.
- **hands-tv-remote-v2:** The remote in the center has a prominent number pad and a large blank area below it, but no visible volume controls, making it look like an incomplete TV remote.
- **hands-tv-remote-v3:** Along the remote’s left edge, a thin finger-like strip just above the thumb makes the hand appear to have an extra finger.
- **hands-tv-remote-v3:** On the remote face, seven buttons are unlabeled, and the two identical plus/minus rockers have no markings to distinguish volume from channel.
- **family-porch-phone:** The black smartphone in the center foreground has a completely smooth back with no visible rear camera, even though both top corners are exposed, making it look like a prop.
- **phone-safety-glasses:** The phone’s back faces the camera, but its exposed upper section has no visible camera lens or cutout.
- **phone-safety-glasses:** Just below the phone, the overlapping fingers blend together, making the two-handed grip look fused.
- **remote-help-call:** Beside the woman’s cheek, the phone’s exposed side bows outward below her fingers and then curves back toward the bottom, making the rigid handset look bent.
- **smart-speaker-kitchen:** In the lower-right foreground, the fingertips overlap in a way that makes their outlines hard to separate, and the finger closest to the thumb has a conspicuous blue-purple patch near the nail.
- **video-call-family:** At the bottom center, a hand-like shape protrudes from beneath the tablet. Its knuckles blur together, and there is no clear wrist or forearm connecting it to either person.
- **wifi-mesh-router:** The white cable behind the router tapers to a point and ends in plain view just left of the plant pot.
- **wifi-mesh-router-v2:** In the right-hand framed photo, the boy’s hand blends into the overlapping arms below the girl’s chin, making the fingers and grip look unnatural.

## Lessons

- Close-ups of hands holding small devices fail most often (fused or extra fingers, incomplete controls). `hands-tv-remote` failed three times and was dropped; use a real photo for that shot.
- Devices drawn with no markings look like props. The house style now allows generic button symbols, and prompts should name the camera module on the back of a phone.
- People in background picture frames get malformed. Ask for landscapes in frames, or no frames.
- Naming the exact fix in the prompt (where each hand is, what the cable does) fixed 6 of 7 flagged images in one round.
