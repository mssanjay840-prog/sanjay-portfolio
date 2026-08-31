# sanjaysomasundaram.com

Portfolio of **Sanjay M S** — mining engineer building AI and data-driven systems
for mining, drilling telemetry, and field data workflows.

Live: https://sanjaysomasundaram.com/

## Structure

| Path | What it is |
|---|---|
| `site/` | The deployable site. This is what GitHub Pages publishes. |
| `site/index.html` | The whole site — markup, CSS and JS in one self-contained file. |
| `site/assets/` | Images. **WebP only.** |
| `designs/` | Archived early direction explorations. Not published. |
| `CLAUDE.md` | Working rules for Claude Code. Read this before changing anything. |
| `open-website-agent.command` | Double-click launcher for future website work. |

No build step, no framework, no dependencies.

## Run locally

```bash
cd site && python3 -m http.server 8747
```

http://localhost:8747 — hard-reload with ⌘⇧R, the page caches hard.

## Deploy

Push to `main`. GitHub Pages rebuilds from the `/site` folder automatically.

```bash
git add -A && git commit -m "your message" && git push
```

## Working on it again

Double-click `open-website-agent.command`. It opens Terminal in this folder and
starts Claude Code, which reads `CLAUDE.md` for the project rules — so you don't
have to re-explain the project.

## Ground rules

The design is locked. Copy, SEO, links, accessibility and deployment fixes are
fine; visual redesign needs an explicit request. Nothing on this site may claim a
fact that is not already documented here.
