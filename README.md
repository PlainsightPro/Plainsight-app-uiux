# Plainsight app UI/UX

One look and one way of working for every Plainsight web app, written so AI coding agents follow it.

**Demo:** https://plainsightpro.github.io/Plainsight-app-uiux/

The brand kit (PlainsightPro/brand-kit) says what Plainsight looks like. This repo says how a Plainsight **app** is built: stack, layout, components, states and checks.

## Install in 30 seconds

**Easiest:** tell your agent

> Install the skill from github.com/PlainsightPro/Plainsight-app-uiux

It reads [`AGENTS.md`](AGENTS.md) and picks the right route.

**Claude Code**

```
/plugin marketplace add PlainsightPro/Plainsight-app-uiux
/plugin install plainsight-app-ui@plainsight-app-uiux
```

**Any repo, with a shell**

```bash
curl -fsSL https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/scripts/install.sh | bash
```

Then add [`CLAUDE.md.snippet`](skills/plainsight-app-ui/assets/CLAUDE.md.snippet) to the repo's `CLAUDE.md`.

## What's inside

| Path | Content |
|---|---|
| `skills/plainsight-app-ui/SKILL.md` | 7 rules and the workflow: orient, plan, build, check |
| `skills/plainsight-app-ui/references/DESIGN.md` | Tokens, type, two densities, app shell, components, states, copy, accessibility, responsive |
| `skills/plainsight-app-ui/references/patterns.md` | Start page, list, detail, form, dashboard, settings and wizard screens |
| `skills/plainsight-app-ui/references/review-checklist.md` | Check before handing over |
| `skills/plainsight-app-ui/references/setup.md` | New and existing repos, shadcn overrides, registry |
| `skills/plainsight-app-ui/assets/plainsight-theme.css` | Tailwind v4 + shadcn/ui theme |
| `docs/` | GitHub Pages demo app |
| `dist/plainsight-app-ui.skill` | Packaged skill for Claude.ai upload |

## The rules in short

1. Components only from shadcn/ui with the Plainsight theme. No second UI library.
2. Every screen is a pattern: start page, list, detail, form, dashboard, settings, wizard.
3. Every data view has loading, empty, error and partial states.
4. Tokens only: no hex values or arbitrary Tailwind values in feature code.
5. The shell carries the brand, the content stays calm. A white sidebar with the blue logo, the app name and the triangle pair on every page except sign-in, next to a cream canvas with white surfaces. Blue headings, near-black text. A blue welcome band on the start page and sign-in only. One orange touch per view. Work screens are compact (13 px base, 32 px rows), reading screens larger (15 px base). Charts, logo and triangles come from the brand kit. An app that carries a client's brand has no Plainsight logo or triangles.
6. No gradients, shadows, emoji, pills or icon circles. No cards with a vague line: a tile is a real destination.
7. Run the review checklist and look at the screen at 1440 and 390 px.

## Client apps

Layout, components, states and copy rules stay the same. Copy `plainsight-theme.css`, set `--primary` and the four band tokens, and check the contrast on the band (see "Client theme" in `references/setup.md`).

An app that carries a client's brand shows the client's logo where ours would sit. It has no Plainsight logo and no triangles anywhere, and no client shape in their place. Apps under the Plainsight name keep both on every page.

## What changed in 2.5

- Client-branded apps: the client's logo, no Plainsight logo and no triangles. Nothing changes for apps under the Plainsight name.

Follows brand kit manifest 1.7.1.

## What changed in 2.4

- Cream canvas with white surfaces, instead of white on white.
- White 248 px sidebar with the logo on top and the triangle pair, user block, language switch and sign-out at the foot, on every page except sign-in.
- Blue welcome band on the start page and sign-in page.
- Blue headings, instead of "at most three blue things per view".
- A reading scale next to the compact work scale, with a rule for which page gets which.
- New pattern: start page.

Moving an app over: see `references/setup.md`.

## Changing the guidelines

Open a pull request. When the brand kit changes, the brand kit wins: update `DESIGN.md` and `plainsight-theme.css` together, rebuild `dist/` with `scripts/package.sh`, and bump the version in `.claude-plugin/`.
