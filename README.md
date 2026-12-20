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
| `skills/plainsight-app-ui/references/DESIGN.md` | Tokens, type, spacing, components, states, copy, accessibility, responsive |
| `skills/plainsight-app-ui/references/patterns.md` | List, detail, form, dashboard, settings and wizard screens |
| `skills/plainsight-app-ui/references/review-checklist.md` | Check before handing over |
| `skills/plainsight-app-ui/references/setup.md` | New and existing repos, shadcn overrides, registry |
| `skills/plainsight-app-ui/assets/plainsight-theme.css` | Tailwind v4 + shadcn/ui theme |
| `docs/` | GitHub Pages demo app |
| `dist/plainsight-app-ui.skill` | Packaged skill for Claude.ai upload |

## The rules in short

1. Components only from shadcn/ui with the Plainsight theme. No second UI library.
2. Every screen is a pattern: list, detail, form, dashboard, settings, wizard.
3. Every data view has loading, empty, error and partial states.
4. Tokens only: no hex values or arbitrary Tailwind values in feature code.
5. Minimal and compact. White and near-black, with Plainsight blue as the primary UI colour. At most three blue things per view. One orange touch per view is allowed for an attention dot or a chart highlight. Status text stays blue or near-black. Use blue for further attention marks. 13 px base, 32 px rows. Charts, logo and triangles come from the brand kit.
6. No gradients, shadows, emoji, pills, icon circles or card grids.
7. Run the review checklist and look at the screen at 1440 and 390 px.

## Client apps

Layout, components, states and copy rules stay the same. Copy `plainsight-theme.css`, change the token values to the client's colours and font, keep the rest.

## Changing the guidelines

Open a pull request. When the brand kit changes, the brand kit wins: update `DESIGN.md` and `plainsight-theme.css` together, rebuild `dist/` with `scripts/package.sh`, and bump the version in `.claude-plugin/`.
