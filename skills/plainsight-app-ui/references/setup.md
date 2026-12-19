# Setting up a repo

## New app

```bash
# Next.js example; Vite works the same with `npm create vite@latest`
npx create-next-app@latest my-app --ts --tailwind --eslint --app --src-dir
cd my-app
npx shadcn@latest init            # style: new-york, base colour: neutral, CSS variables: yes
npm i @tabler/icons-react @fontsource/inter
```

1. Replace the `:root` / `@theme inline` block that shadcn generated in `src/app/globals.css` with `assets/plainsight-theme.css` from this skill. Remove the `.dark` block.
2. Import the font once in the root layout: `import "@fontsource/inter/400.css"; import "@fontsource/inter/500.css"; import "@fontsource/inter/600.css";`
3. Add the base components every app uses:
   ```bash
   npx shadcn@latest add button input label textarea select checkbox radio-group switch \
     form dialog sheet dropdown-menu popover tooltip tabs table badge separator \
     skeleton sonner breadcrumb sidebar pagination command chart alert
   ```
4. Apply the overrides in "Component overrides" below.
5. Paste `assets/CLAUDE.md.snippet` into the repo's `CLAUDE.md`.

## Existing app

1. Install the theme as above, keep the old CSS until each screen is migrated.
2. Migrate per screen, pattern by pattern, starting with the list screens (highest reuse).
3. Track the remaining hex values and arbitrary values with `grep -rnE "#[0-9a-fA-F]{3,6}|\-\[" src/` and bring them to zero.

## Component overrides

shadcn's defaults need these changes once per repo (or once in the Plainsight registry, see below):

| Component | Change |
|---|---|
| all | Remove every `shadow-*` class. Replace `font-semibold` on buttons with `font-medium`. |
| `button` | Sizes: default `h-[30px] px-3 text-[13px]`, sm `h-[26px] px-2.5 text-xs`, icon `size-[26px]` (sizes live in the component only). Sentence case, no uppercase. Variants: `default` blue, `outline` with `border-border-strong`, `ghost` with `text-foreground-2`. Remove `destructive`. |
| `input`, `select`, `textarea` | `h-[30px] px-2 text-[13px] border-input`; `aria-invalid:border-foreground aria-invalid:ring-1 aria-invalid:ring-foreground`. |
| `card`, `dialog`, `popover`, `dropdown-menu`, `sheet` | `rounded-md` (6 px), no shadow, `border`. Dialog `max-w-[420px] p-5`. |
| `dialog`, `sheet` overlay | `bg-foreground/30`. |
| `table` | `TableHeader`: `bg-muted`; `TableHead`: `h-8 text-2xs font-medium text-muted-foreground`; `TableRow`: `h-8 hover:bg-accent data-[state=selected]:bg-primary-soft`; `TableCell`: `px-2.5 py-0`. |
| `badge` | `rounded-sm border border-border-strong bg-transparent text-2xs font-medium`. |
| `sidebar` | `--sidebar-*` tokens; width 208 px; menu button `h-[30px] font-medium`; active item `bg-sidebar-accent ring-1 ring-border` with the icon in `text-primary`. |
| `data-table` | Add one shared `DataTableColumnHeader` (label as sort button with `arrow-up`/`arrow-down`/`arrows-sort`, funnel button opening a `Popover` with sort items and faceted checkbox values) and `DataTableToolbar` (search, filter chips, Clear all, View). Every table uses these two; no table builds its own header. |
| `tabs` | Underline style: active trigger `border-b-2 border-primary text-foreground`, inactive `text-muted-foreground`. |
| icons | Replace `lucide-react` imports with `@tabler/icons-react`, size 16, stroke 1.5. |

## The Plainsight registry (recommended, one-time)

Instead of every repo re-applying the overrides, publish them once:

1. Create repo `PlainsightPro/ui` with a shadcn registry (`registry.json`, see ui.shadcn.com/docs/registry).
2. Registry items:
   - `plainsight-theme` (registry:style): the CSS from `assets/plainsight-theme.css` and the font setup.
   - Every overridden component above (registry:ui).
   - Shared blocks (registry:block): `app-shell`, `data-table` with toolbar and states, `kpi-row`, `empty-state`, `error-state`, `confirm-dialog`, `page-header`.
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
