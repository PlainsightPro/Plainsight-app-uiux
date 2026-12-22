# Instructions for AI agents

You were pointed at this repository to install or use the Plainsight app UI/UX skill. Follow these steps. Do not ask the user which route to take unless none of them works.

## What this repo contains

- `skills/plainsight-app-ui/` is a skill in the Agent Skills format (a `SKILL.md` with YAML frontmatter plus reference files). It tells you how to build the front-end of a Plainsight web app.
- `docs/` is a live demo of an app built with these rules: https://plainsightpro.github.io/Plainsight-app-uiux/

## Install

Pick the first route that fits your environment.

### 1. Claude Code (plugin, preferred)

```
/plugin marketplace add PlainsightPro/Plainsight-app-uiux
/plugin install plainsight-app-ui@plainsight-app-uiux
```

### 2. Any agent with a shell, inside an app repo (project scope)

```bash
curl -fsSL https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/scripts/install.sh | bash
```

This writes the skill to `./.claude/skills/plainsight-app-ui/`. For all projects on the machine use `SCOPE=user`:

```bash
curl -fsSL https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/scripts/install.sh | SCOPE=user bash
```

### 3. Skills CLI (Claude Code, Codex, Cursor and others)

```bash
npx skills add PlainsightPro/Plainsight-app-uiux
```

### 4. No shell, only web fetch

Fetch these files and save them under `.claude/skills/plainsight-app-ui/` with the same relative paths (or load them into your context directly):

- https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/skills/plainsight-app-ui/SKILL.md
- https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/skills/plainsight-app-ui/references/DESIGN.md
- https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/skills/plainsight-app-ui/references/patterns.md
- https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/skills/plainsight-app-ui/references/review-checklist.md
- https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/skills/plainsight-app-ui/references/setup.md
- https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/skills/plainsight-app-ui/assets/plainsight-theme.css
- https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/skills/plainsight-app-ui/assets/CLAUDE.md.snippet

### 5. Claude.ai or Claude desktop

Download `dist/plainsight-app-ui.skill` and upload it under Settings, Capabilities, Skills (if the organization allows custom skills).

## After installing

1. Add the content of `assets/CLAUDE.md.snippet` to the app repo's `CLAUDE.md` (or `AGENTS.md`), unless it is already there.
2. If the app has no Plainsight theme yet, follow `references/setup.md`.
3. Tell the user which route you used and where the skill now lives.

## Using it

For any UI task in a Plainsight app: read `SKILL.md`, then `references/DESIGN.md`, pick a pattern and its density from `references/patterns.md`, build, and run `references/review-checklist.md` before handing over. If the app carries a client's brand, also follow "Client theme" in `references/setup.md`: the client's logo, no Plainsight logo and no triangles.

## Updating

Run the same install command again. Do not edit the installed copy in an app repo; changes go to this repository.
