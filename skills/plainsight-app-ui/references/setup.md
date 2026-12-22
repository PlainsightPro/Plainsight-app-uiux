# Setting up a repo

## New app

```bash
# Next.js example; Vite works the same with `npm create vite@latest`
npx create-next-app@latest my-app --ts --tailwind --eslint --app --src-dir
cd my-app
npx shadcn@latest init            # style: new-york, base colour: neutral, CSS variables: yes
npm i @tabler/icons-react @fontsource/inter
```

1. In `src/app/globals.css`, remove everything shadcn generated except its `@import` lines: `:root`, `.dark`, `@theme inline` and the `@layer base` block at the end. Put `assets/plainsight-theme.css` from this skill in its place, with the imports at the top of the file and `@import "tailwindcss"` only once. That last `@layer base` block must go: it paints the canvas white (see "Check the canvas").
2. Import the font once in the root layout: `import "@fontsource/inter/400.css"; import "@fontsource/inter/500.css"; import "@fontsource/inter/600.css";`
3. Add the base components every app uses:
   ```bash
   npx shadcn@latest add button input label textarea select checkbox radio-group switch \
     form dialog sheet dropdown-menu popover tooltip tabs table badge separator \
     skeleton sonner breadcrumb sidebar pagination command chart alert
   ```
4. Apply the overrides in "Component overrides" below.
5. Paste `assets/CLAUDE.md.snippet` into the repo's `CLAUDE.md`.
6. Run "Check the canvas" below.

## Existing app

1. Install the theme as above, including the removal of the generated `@layer base` block and the canvas check. Keep the other old CSS until each screen is migrated.
2. Migrate per screen, pattern by pattern, starting with the list screens (highest reuse).
3. Track the remaining hex values and arbitrary values with `grep -rnE "#[0-9a-fA-F]{3,6}|\-\[" src/` and bring them to zero.

## Check the canvas

`shadcn init` ends `globals.css` with its own base layer:

```css
@layer base {
  body { @apply bg-background text-foreground; }
}
```

`--background` is white in this theme, and a later rule in the same layer wins, so this one line turns the cream canvas white. Delete that whole generated block; the theme file has its own.

1. `grep -n "bg-background" src/app/globals.css` finds nothing. Run it again after every `npx shadcn add`, because the CLI may write to this file.
2. In the browser console, `getComputedStyle(document.body).backgroundColor` gives `rgb(252, 248, 243)`. White is `rgb(255, 255, 255)`.
3. Look at the page: the space between two cards is cream. If the body is cream but the page is white, a wrapper covers it. Usual ones: `SidebarInset` in shadcn's sidebar, and a `bg-white` or `bg-background` on the layout or page wrapper.

## Component overrides

shadcn's defaults need these changes once per repo (or once in the Plainsight registry, see below):

| Component | Change |
|---|---|
| all | Remove every `shadow-*` class. Replace `font-semibold` on buttons with `font-medium`. |
| `card`, `dialog` titles | `CardTitle`, `DialogTitle` and `SheetTitle` are not always real headings: add `text-primary font-semibold`. |
| `button` | Sizes: default `h-[30px] px-3 text-[13px]`, sm `h-[26px] px-2.5 text-xs`, icon `size-[26px]` (sizes live in the component only). Sentence case, no uppercase. Variants: `default` blue, `outline` with `border-border-strong`, `ghost` with `text-foreground-2`, and `hover:bg-canvas-muted` when it sits on the canvas. Reading screens use size `lg`: `h-9 px-4 text-control`. Remove `destructive`. |
| `input`, `select`, `textarea` | `h-[30px] px-2 text-[13px] border-input`; `aria-invalid:border-foreground aria-invalid:ring-1 aria-invalid:ring-foreground`. |
| `card`, `dialog`, `popover`, `dropdown-menu`, `sheet` | `rounded-md` (6 px), no shadow, `border`. Dialog `max-w-[420px] p-5`. |
| `dialog`, `sheet` overlay | `bg-foreground/30`. |
| `table` | `TableHeader`: `bg-muted`; `TableHead`: `h-8 text-2xs font-medium text-muted-foreground`; `TableRow`: `h-8 hover:bg-accent data-[state=selected]:bg-primary-soft`; `TableCell`: `px-2.5 py-0`. |
| `badge` | `rounded-sm border border-border-strong bg-transparent text-2xs font-medium`. |
| `sidebar` | `--sidebar-*` tokens; width 248 px (`SIDEBAR_WIDTH`), icon width 52 px; menu button `h-10 px-3 gap-2.5 text-control font-semibold`, icon 18 px; active item `bg-sidebar-accent text-sidebar-accent-foreground ring-1 ring-inset ring-border`. `SidebarHeader`: `ps-brand` with the logo and `ps-app-name`. Last in `SidebarContent`: `ps-tri-sidebar` (below). `SidebarFooter`: hairline on top, user block, language switch, sign-out. `SidebarInset`: `bg-canvas` instead of `bg-background`. From 768 to 1023 px and on phones the full sidebar opens as a sheet (DESIGN.md section 12). |
| `data-table` | Add one shared `DataTableColumnHeader` (label as sort button with `arrow-up`/`arrow-down`/`arrows-sort`, funnel button opening a `Popover` with sort items and faceted checkbox values) and `DataTableToolbar` (search, filter chips, Clear all, View). Every table uses these two; no table builds its own header. |
| `tabs` | Underline style: active trigger `border-b-2 border-primary text-foreground`, inactive `text-muted-foreground`. |
| icons | Replace `lucide-react` imports with `@tabler/icons-react`, size 16, stroke 1.5. |

## Shell, band and triangle markup

This is the markup for an app under the Plainsight name; a client-branded app leaves the triangles out (see "Client theme"). The theme file carries the classes, so no app writes these offsets itself. Every image comes from the brand kit URL. If the app's Content Security Policy blocks that host, allow it; if that is not possible, serve unchanged copies of the files.

```html
<!-- Sidebar foot: last child of a flex column, between the navigation and the user block -->
<div class="ps-tri-sidebar" aria-hidden="true">
  <img class="ps-tri-back" src="https://plainsightpro.github.io/brand-kit/assets/graphics/triangle-blue.svg" alt="" aria-hidden="true">
  <img class="ps-tri-front" src="https://plainsightpro.github.io/brand-kit/assets/graphics/triangle-blue.svg" alt="" aria-hidden="true">
</div>

<!-- Welcome band: start page and sign-in only -->
<header class="ps-band">
  <img class="ps-tri-back" src="https://plainsightpro.github.io/brand-kit/assets/graphics/triangle-white.svg" alt="" aria-hidden="true">
  <img class="ps-tri-front" src="https://plainsightpro.github.io/brand-kit/assets/graphics/triangle-white.svg" alt="" aria-hidden="true">
  <div class="ps-band-body">
    <p class="ps-greeting">Good morning, An</p>
    <h1>Every pipeline and its tools, in one place.</h1>
    <p class="ps-band-lead">Open a tool or a page.</p>
  </div>
</header>

<!-- First-use empty state: position the frame relative and hide its overflow -->
<div class="ps-tri-corner" aria-hidden="true">(the same two images, triangle-blue.svg)</div>

<!-- Tool strip, and a card with rows -->
<ul class="ps-tile-strip"><li><a class="ps-tile" href="...">...</a></li></ul>
<ul class="ps-tile-list"><li><a class="ps-tile" href="...">...</a></li></ul>
```

Inside a tile: `ps-tile-glyph` (logo or icon), then a column with `ps-tile-name`, `ps-tile-line` and `ps-tile-dest`. The start page's `<main>` has no padding, so the band runs edge to edge; the part under it gets `ps-reading`.

## Client theme

For an app that carries a client's brand. Copy the theme file and change these tokens, nothing else in that file:

```css
--primary: /* the client's colour */;
--band: /* the client's colour, or a darker shade of it */;
--band-foreground: #ffffff;
--band-lead: #ffffff;
--band-greeting: #ffffff;
/* Optional, only when the client has a light canvas of its own: */
--canvas: #fcf8f3;
--canvas-muted: #f3ece4;
```

1. Changing `--primary` alone is not enough: the band would stay Plainsight blue. Changing `--band` alone is not enough either: on `#0055aa` the Plainsight greeting orange reaches only 2.05:1 and the lead lavender 3.46:1.
2. Check every pairing on the band: `--band-foreground`, `--band-lead` and `--band-greeting` on `--band`, each at least 4.5:1. If white fails, use a darker `--band`.
3. White lead at reduced opacity is fine only if the resulting colour still reaches 4.5:1.
4. Check `--primary` as text on `--background` and `--canvas`, and `--primary-foreground` on `--primary`, each at least 4.5:1.
5. Put the client's logo where the Plainsight logo would sit: in the sidebar, in the top bar on small screens and on the sign-in band. Use the client's own file, unaltered, in a version that reads well on that background.
6. Leave out the Plainsight logo and every triangle: no `ps-tri-sidebar`, no `ps-tri-corner`, and no `ps-tri-back` or `ps-tri-front` images in `ps-band`. The triangles are Plainsight's mark, so do not recolour them or put a client shape in their place. The band and the sidebar work without them.
7. With a canvas of the client's own, "Check the canvas" expects that colour instead of cream, and the text and border contrasts in DESIGN.md section 11 need a new check on it.

## Moving an app from v2.3

1. Replace the theme file and delete any later `@layer base` rule that sets `bg-background` on `body`, also the one `shadcn init` left behind. The canvas turns cream and headings turn blue. Run "Check the canvas".
2. Give every content block that relied on the white page its own white surface: `bg-card border rounded-md`.
3. Rebuild the sidebar: logo, app name, navigation, triangles, user block. Take the avatar out of the top bar.
4. Rebuild sign-in with the band. Add a start page if the app has four or more destinations.

## The Plainsight registry (recommended, one-time)

Instead of every repo re-applying the overrides, publish them once:

1. Create repo `PlainsightPro/ui` with a shadcn registry (`registry.json`, see ui.shadcn.com/docs/registry).
2. Registry items:
   - `plainsight-theme` (registry:style): the CSS from `assets/plainsight-theme.css` and the font setup.
   - Every overridden component above (registry:ui).
   - Shared blocks (registry:block): `app-shell`, `welcome-band`, `tile-strip`, `data-table` with toolbar and states, `kpi-row`, `empty-state`, `error-state`, `confirm-dialog`, `page-header`.
3. Host it on Azure Static Web Apps or GitHub Pages behind Entra, and register it in each app's `components.json`:
   ```json
   "registries": { "@plainsight": "https://ui.plainsight.pro/r/{name}.json" }
   ```
4. Install with `npx shadcn@latest add @plainsight/data-table`.

Once the registry exists, this skill tells Claude to install from `@plainsight` first and from shadcn only for what the registry lacks.

## Getting and updating this skill

The source is github.com/PlainsightPro/Plainsight-app-uiux. See its `AGENTS.md` for every install route. In short:

- Claude Code plugin: `/plugin marketplace add PlainsightPro/Plainsight-app-uiux` then `/plugin install plainsight-app-ui@plainsight-app-uiux`.
- Per repo (travels with the code): `curl -fsSL https://raw.githubusercontent.com/PlainsightPro/Plainsight-app-uiux/main/scripts/install.sh | bash`
- Update: run the same command again. Never edit the skill inside an app repo; change it in Plainsight-app-uiux and reinstall.
