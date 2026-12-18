# Design brief: the new RAETEC site

Date: 2026-12-17. Start here before building anything.

## What RAETEC is now

An in-home tech help service for older people and anyone who finds technology hard:
- smart home installation (Ring, Alexa, HomePod, Google)
- Wi-Fi setup
- in-home tech lessons
- remote help
- simplifying TVs and remotes

The business agent is still researching the offer. Final copy, services and pricing will come from `agents/business/notes/`. Nothing from the old AI-automation site carries over except the logo.

## Who the site is for

Serving the Orlando, Florida area. Run by two founders; no clients yet, so there are no testimonials or client photos.

Two audiences, and the site has to work for both:

1. **Older adults** reading on a desktop, tablet or phone, often with weaker eyesight and little patience for confusing websites.
2. **Their adult children**, who often find and book the service for a parent, usually on a phone.

## What that means for the design

- **Readable:**
  - Body text at least 18px, generous line spacing, short lines.
  - High contrast that meets WCAG 2.2 AA at minimum, and aim for AAA on body text.
- **Simple:**
  - One clear path: what we do → why trust us → how to book.
  - Few menu items, no hidden menus on desktop.
  - No carousels, autoplaying video or animation that moves on its own. Respect `prefers-reduced-motion`.
- **Easy to act:**
  - A phone number visible at the top of every page and tappable on mobile. Many in this audience would rather call than fill in a form.
  - A short booking or contact form as the second option.
  - Buttons that are large (at least 44×44px), clearly labeled ("Call us", "Book a visit") and look like buttons.
- **Trustworthy:**
  - Warm, calm and human rather than "techy".
  - Real photos of real people when available; until then, clearly marked placeholders.
  - Trust signals (insured, background-checked, local, clear prices) only once the business confirms they're true.
- **Accessible:** semantic HTML, visible focus states, alt text, full keyboard use, and it has to work at 200% zoom.

## Photos and video

The founder wants to generate stock photos, and maybe video, for the site.

- **Generated images are fine for scenes**, for example hands on a TV remote, a doorbell camera on a porch, or a tablet on a kitchen table.
- **Never present a generated person as a real client or as one of the founders.** For this audience, trust is the product. A fake "happy customer" photo that gets noticed costs more than it gains.
- **Founders:** use real photos of the two founders as soon as they exist. A friendly face is the strongest trust signal for this audience.
- **Check generated images closely for AI mistakes:** extra fingers, warped text on screens, garbled logos. Don't show real brand logos (Ring, Amazon, Apple, Google) in generated images.
- **How to get an image, in order:**
  1. **Licensed stock first:** `design-taste-frontend` can fetch photos from Wikimedia Commons and Unsplash (via picsum) with license details. Record the source and license in `notes/images.md`.
  2. **Generate if no stock photo fits:** run `scripts/generate-image.sh <name> "<scene>" [format]`. It uses ChatGPT's image model through the Codex CLI (about one minute per image, no API key needed), adds the house style to the prompt, saves to `public/images/<name>.png` and logs the prompt in `notes/images.md` automatically. Describe the scene only; the script adds the lighting, setting and no-logo rules.
  3. **Review every generated image** with `scripts/review-image.sh public/images/<name>.png`. It asks Codex, in a separate read-only session, for a pass or regenerate verdict. Only "pass" images go on the site. To fix one, regenerate under a `-v2` name with the specific fix written into the scene, then rename the winner.
  4. **Prompt tips from the first round:** avoid close-ups of hands on small devices; name details that make devices look real (camera module on a phone's back, symbols on buttons); keep people out of background picture frames.
- **Only show services the business offers.** Check `agents/business/MEMORY.md` before picking a scene.
- **Optimize before launch:** generated PNGs are about 2 MB each. Convert them to WebP or AVIF at the sizes the layout uses.
- **Video:** only if it starts when the visitor presses play, has captions, and has a still image before it plays. No background or autoplay video. The best video is a short, real introduction by the two founders, which needs filming rather than generating.

## Brand assets (in `public/`)

| File | Use |
|---|---|
| `logo-color.svg` | Main logo on light backgrounds. Prefer the SVGs: they're sharp at any size. |
| `logo-white.svg` | Logo on dark or orange backgrounds |
| `logo-light.png` | PNG fallback, color logo (5934×3584 with lots of empty space around it; crop before use) |
| `logo-dark.png` | PNG fallback, white logo (same padding) |

- **Logo colors:** orange `#F36019`, slate navy `#414E67`, plus a muted brown `#AC694D` where the two overlap.
- **Contrast:** orange on white is too low-contrast for body text, so use it for accents and large elements only, and check the contrast of any text set in it.
- **Missing:** there's no favicon yet. Make one from the "R" mark.
- **Wordmark:** the "A" has no crossbar. Make sure "RAETEC" also appears as plain text nearby (page title, header text or alt text) so nobody misreads it.

## Stack

Bun + Tailwind CSS. The framework isn't chosen yet; record the choice in `MEMORY.md` when you make it. Hosting is a Render Static Site (`render.yaml`).

## Before you start

The founder is adding design skills for you to use. Check `MEMORY.md` for which skills to load, and load them before writing code.
