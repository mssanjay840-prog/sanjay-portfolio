# Sanjay M S — Portfolio Website

This is **Sanjay M S's approved portfolio website**. It is live and finished.

**The current design is LOCKED.** Do not redesign, restyle, restructure, or "improve"
the look of this site unless Sanjay explicitly asks for a redesign in that session.
If a request is ambiguous, ask before changing anything visual.

## Where things are

```
Website/
├─ site/                 ← the deployable site (this is what gets published)
│  ├─ index.html         ← the entire site: markup + CSS + JS in one file
│  └─ assets/            ← WebP images only
├─ designs/              ← archived early direction explorations, not published
├─ CLAUDE.md             ← this file
├─ README.md
└─ open-website-agent.command
```

`site/index.html` is deliberately a single self-contained file. There is no build
step, no framework, and no dependencies. Serve `site/` and it works.

## What must be preserved

- **Datum identity** — near-black base (`#0A0E10`), teal (`#3FD9C0`) as the primary
  signal colour, amber (`#E8B455`) only as a restrained accent for state changes.
- **Refined Concept 2 hero/background system** — the `hero-fabric2-*` artwork, the
  two-layer hero scrim (proportional gradient + pixel-anchored wash), and the hero
  media layer that bleeds past the hero's bottom edge and dissolves inside About.
  That bleed is what makes the hero flow into the next section instead of stopping
  at a hard seam. Do not "tidy" it back inside the hero.
- **The hero portrait is a transparent cut-out** (`portrait-*.webp` carries alpha),
  cut from `~/Desktop/SP/WhatsApp-Ready/Sanjay-01.png` with macOS Vision subject
  lifting. It shows in colour, has no border, its lower and outer edges dissolve
  into the page via CSS masks, and a soft dark falloff (`.portrait::before`) sits
  behind it. Its caption carries its own dark plate because it sits on the live
  contour field — without it the caption measured 1.28:1. Do not put the portrait
  back in a bordered box or drop the caption plate.
- **WebP-only image pipeline.** Never reintroduce AVIF — the AVIF encoder available
  on this machine produced files that decode to pure black. WebP is verified.
- **Project 1 and the System Evidence screenshot.** The screenshot is the proof the
  whole case study rests on. It must stay large, unmasked, and never behind an overlay.
- **Sections:** About, Projects, System Evidence, Contact.
- **Accessibility work:** skip link, `inert` mobile menu, 44px touch targets,
  reduced-motion / reduced-transparency / high-contrast paths, canvas fallback.

## Allowed without asking

Small copy fixes · LinkedIn and contact updates · SEO fixes · deployment fixes ·
accessibility fixes · image-rendering fixes · small responsive bugs.

## Requires confirmation first

Anything visual: layout, typography, colour, spacing, hero artwork, section order,
new sections, new dependencies, or replacing the hosting setup.

## Never

- **Do not invent facts.** No employers, clients, metrics, users, adoption numbers,
  performance gains, time savings, awards, publications, or outcomes that are not
  already in this repo. The project is framed as *algorithm-assisted review*, never
  as full automation, and never as replacing engineers. If a number is not
  documented here, it does not go on the site.
- Do not commit secrets, tokens, API keys, or credentials.

## Verify before saying "done"

Run the local server and check all of these — do not report success without them:

1. **Desktop and mobile** at 360, 390, and 1440 px.
2. **Images render** — decode each to a canvas and check luminance. `img.complete`
   and `naturalWidth > 0` are NOT sufficient; a fully black image passes both.
3. **No horizontal overflow** at any width.
4. **Console clean.**
5. **All links and anchors resolve** (`#about`, `#work`, `#evidence`, `#contact`,
   the LinkedIn URL, the mailto).
6. **Text contrast** over the hero artwork — headline ≥3:1 (large text),
   body ≥4.5:1, measured through the filter, blend, opacity and both mask layers.
7. **Deployment status** after pushing.

## Local preview

```bash
cd site && python3 -m http.server 8747
```

Then open http://localhost:8747 — hard-reload (⌘⇧R) if you have visited before,
because the browser caches this page aggressively.

## Deployment

Hosted on **GitHub Pages** from the `mssanjay840-prog/sanjay-portfolio` repo,
published from the `main` branch, `/site` folder. Custom domain
`sanjaysomasundaram.com` is set via `site/CNAME`.

Deploy = commit and push to `main`. Pages rebuilds automatically.

```bash
git add -A && git commit -m "..." && git push
gh api repos/mssanjay840-prog/sanjay-portfolio/pages   # check build status
```
