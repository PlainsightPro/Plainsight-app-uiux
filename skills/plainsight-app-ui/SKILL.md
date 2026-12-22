---
name: plainsight-app-ui
description: Build or change the front-end of any Plainsight web app (internal tools, client apps, portals, dashboards, admin screens) so every app looks and behaves the same. Use for any React/Next.js/Vite UI work, new screens, components, tables, forms, dashboards, or "make this look better" requests in a Plainsight repo. Not for decks, documents or marketing pages (use plainsight-branding) or D8A-branded products (use d8a-branding).
---

# Plainsight App UI

Version 2.5, 2026-12-22.

Plainsight apps share one look and one way of working. The brand kit says what Plainsight looks like. This skill says how a Plainsight **app** is built: stack, shell, layout, components, states and checks. Follow it for every screen, also for small changes.

## The rules in one screen

1. **Use the shared components.** Every button, input, table, dialog, menu and toast comes from shadcn/ui themed with `assets/plainsight-theme.css`. Never hand-roll a component that exists. Never add a second UI library.
2. **Start from a page pattern.** Every screen is one of the patterns in `references/patterns.md`: start page, list, detail, form, dashboard, settings, wizard. Pick it before writing code.
3. **Build every state.** Loading, empty, error, partial and success. A screen with only the happy path is not done.
4. **Tokens only.** No hex values, no arbitrary Tailwind values (`p-[13px]`, `text-[#123]`), no inline styles for colour or spacing. If a token is missing, add it to the theme, not to the component.
5. **The shell carries the brand, the content stays calm.** Every page except sign-in has a white sidebar with the blue logo, the app name and the blue triangle pair at its foot, next to a cream canvas with white surfaces. The pair is left out only when the sidebar is collapsed to icons or too short for it (DESIGN.md section 13). An app that carries a client's brand has the client's logo instead, and no triangles anywhere. Headings are blue, white on the band, body text near-black. The start page and the sign-in page open with the blue welcome band; no other page has one. At most one orange touch per view: an attention dot, a chart point or the greeting on the band. Work screens are compact (13 px base, 32 px rows, 30 px controls); reading screens use the larger scale (DESIGN.md section 4).
6. **No AI look.** No gradients, shadows, glow, emoji, icon-in-a-circle, pills, coloured left borders, traffic-light dots. No rows of identical cards with a vague line: a tile on a start page is a real destination with its own logo or icon and one concrete line, or it is not there. See `references/DESIGN.md` section 9.
7. **Check before you hand over.** Run `references/review-checklist.md` and look at the screen in a browser at 1440 px and 390 px wide.

## Workflow

### 1. Orient (every task)
- Read `references/DESIGN.md` once per session. It wins over your own taste and over generic design skills.
- Read the repo's `components.json` and `src/components/ui/` to see which components are installed.
- If the repo has no Plainsight setup yet, follow `references/setup.md` first.
- If the app is for a client with its own brand, keep every structural rule, swap the token values, use the client's logo and leave out the Plainsight logo and all triangles (DESIGN.md section 1, principle 6; setup.md, "Client theme").

### 2. Plan the screen
Write down, in 3 to 6 lines, before coding:
- the page pattern, and its density: work or reading
- the one question the user comes to this screen to answer, or the one task they come to finish
- the primary action (one) and the secondary actions
- the data states: loading, empty, error, partial
- what, if anything, gets the one orange touch

### 3. Build
- Add missing components with the CLI (`npx shadcn@latest add <name>`, or from the Plainsight registry). Never copy component code from elsewhere.
- Compose screens from components. Put screen-specific layout in the page, not in `components/ui/`.
- Icons: Tabler outline (`@tabler/icons-react`), stroke 1.5, one size per context. Only where an icon helps recognition.
- Copy follows the voice rules in DESIGN.md section 8: short, concrete, verbs on buttons, no banned words, no em dashes.

### 4. Check
- Run through `references/review-checklist.md` and fix every miss.
- If the Vercel `web-design-guidelines` skill is installed, run it on the changed files as well.
- Open the screen in a browser (or Playwright) at 1440 and 390 wide, tab through it with the keyboard, and fix what you see.
- Report to the user: pattern used, states covered, any token or component you added, and anything you could not meet.

## When other skills disagree

- `frontend-design` and similar taste skills: use them only for questions this skill and DESIGN.md leave open. Never for colours, type, radius, shadows or layout grid.
- `plainsight-branding`: the `apps` section of the Plainsight brand kit manifest (`assets/templates/brand.json`, version 1.7.1) is the source for these app rules. If the skill and the brand kit disagree, the brand kit wins. Regenerate `assets/plainsight-theme.css` when the brand kit changes.
- shadcn defaults (rounded-xl cards, shadows, lucide icons, 14 px base, 36 px controls) are overridden by this skill.
- Apps use the brand kit logo, chart palette, triangle graphics and tool logos (DESIGN.md sections 6 and 13). The triangles are core brand: never drop them to make a screen quieter. The one exception is an app that carries a client's brand: no Plainsight logo and no triangles there.

## Files

| File | Read when |
|---|---|
| `references/DESIGN.md` | Always, once per session. Tokens, type, densities, shell, components, states, copy, accessibility. |
| `references/patterns.md` | Before building or restructuring a screen. |
| `references/review-checklist.md` | Before handing over any UI change. |
| `references/setup.md` | New repo, or a repo without the Plainsight theme. |
| `assets/plainsight-theme.css` | Copy into the app's global CSS. Never edit values per app. |
| `assets/CLAUDE.md.snippet` | Paste into each app repo's CLAUDE.md. |
