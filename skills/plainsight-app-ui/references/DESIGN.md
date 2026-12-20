# Plainsight App Design System

Version 2.3, 2026-12-19. Apps use a white canvas, neutral grays and near-black text. Plainsight blue `#000075` is the primary UI colour. One orange touch per view is allowed for an attention status dot or a chart highlight.

The `apps` section of the [Plainsight brand kit](https://plainsightpro.github.io/brand-kit/) manifest (`assets/templates/brand.json`, version 1.6.0) is the source for these app rules. If the skill and the brand kit disagree, the brand kit wins. Apps use the brand kit logo, Inter, the voice, the chart palette (section 6) and triangle graphics on welcome screens (section 13).

## 1. Principles

1. **Data first.** Our apps are work tools. Density, scanning and speed matter more than decoration.
2. **Same problem, same solution.** A table, a filter bar, a delete confirmation or an empty state looks and works the same in every Plainsight app.
3. **Quiet.** White ground, near-black text, gray for everything secondary, blue only where the eye should go. If you notice the UI, there is too much of it.
4. **Compact by default.** 13 px base, 32 px table rows, 30 px controls. Comfortable mode is an exception the user switches on, never the default.
5. **Say it in words.** Status, errors and results are written out. Colour and icons only back up the word.
6. **Structure is fixed, the skin is swappable.** For a client-branded app, replace the accent token with the client's colour. Layout, spacing, components, states and copy rules stay the same.

## 2. Stack

| Layer | Choice |
|---|---|
| Framework | React + TypeScript (Next.js or Vite) |
| Styling | Tailwind CSS v4 with CSS variables |
| Components | shadcn/ui (Radix primitives), themed with `plainsight-theme.css` |
| Tables | shadcn `data-table` on TanStack Table |
| Forms | react-hook-form + zod, shadcn `form` |
| Charts | shadcn `chart` (Recharts) with the brand kit chart palette (section 6) |
| Icons | Tabler Icons outline (`@tabler/icons-react`), 16 px, stroke 1.5 |
| Toasts | shadcn `sonner` |
| Dates | date-fns, locale nl-BE or en-GB, timezone Europe/Brussels |

No second component library (MUI, Ant, Chakra, Bootstrap). No CSS-in-JS. No lucide icons in new code.

## 3. Colour

### Tokens

| Token | Value | Use |
|---|---|---|
| `--background` | `#ffffff` | App canvas, cards, tables, dialogs |
| `--subtle` (`--muted`) | `#fafafa` | Sidebar, table header, code blocks, quiet panels |
| `--hover` (`--accent`) | `#f5f5f5` | Row and item hover, active nav, skeletons |
| `--foreground` | `#0a0a0a` | Text, headings, KPI figures |
| `--foreground-2` | `#525252` | Secondary text that still needs reading (body of a dialog, nav items) |
| `--muted-foreground` | `#6b6b6b` | Labels, metadata, help text, table header (5.3:1 on white) |
| `--border` | `#ebebeb` | Hairlines: card edge, row separator, section divider |
| `--border-strong` | `#d4d4d4` | Secondary button, chip, filter outline |
| `--input` | `#8f8f8f` | Input borders (3.2:1, the WCAG minimum for a control boundary) |
| `--primary` | Plainsight blue `#000075` | Primary button, focus ring, selected tab underline, active nav icon, attention text and blue attention marks, checkbox fill |
| `--primary-soft` | `#f0f0f8` | Selected table rows |
| `--attention` | Plainsight orange `#d5693a` | The one attention status dot when the view has no other orange touch |

### Rules
- **Blue is the primary UI colour.** Use at most one orange touch per view for an attention status dot or the one highlighted chart point. Use white, gray and near-black as neutrals. No cream, red, green or yellow in the UI.
- At most three blue things per view. Use blue sparingly for the primary button, focus, selection and further attention marks.
- **Status is a word with a 6 px dot.** Normal states (Succeeded, Done, On target) get a light gray dot and secondary text. Running gets a dark gray dot. An attention status (Failed, Behind, Needs review) keeps its written word in blue or near-black at weight 500. Its dot may be orange. Orange has 3.55:1 contrast on white. It meets the 3:1 non-text minimum and fails WCAG AA for body-size text. Use `data-attention="blue"` for blue dots when the view already uses its orange touch, including in a chart.
- Form errors: input border turns near-black and 2 px, message below in near-black with a blue `alert-circle` icon. Never colour alone.
- Destructive actions are secondary buttons with a confirmation dialog, never a red button. A client theme may add a semantic red only in that client's theme file.
- No dark mode unless the brief asks for one.

## 4. Typography

- Inter only (from the brand kit). Fallback Segoe UI, Calibri, Arial, sans-serif. Load 400, 500 and 600 with `@fontsource/inter` or `next/font`.
- Three weights: 400 for reading, 500 for UI (buttons, nav, names, labels), 600 for titles and KPI figures. No 700, no italics.
- Base size 13 px. Sentence case everywhere except table headers and section labels in forms and panels (11 px uppercase, gray).
- `tabular-nums` on numbers, times and money. Not on names: Inter's tabular hyphens look spaced.

| Role | Size / line height | Style |
|---|---|---|
| Page title | 18 / 26 | 600, tracking -0.01em |
| Card, dialog, chart title | 13-14 / 20 | 600 |
| Body (default) | 13 / 19 | 400 |
| Small, help, metadata | 12 / 16 | 400, muted |
| Table header | 11 / 16 | 500, muted, sentence case |
| Section label | 11 / 16 | 500, muted, uppercase, tracking 0.04em |
| Button, nav item | 13 / 16 | 500, sentence case |
| KPI figure | 24 / 32 | 600, tracking -0.02em, tabular |

- Emphasis comes from weight 500 or the near-black colour against gray, never from bold body text.
- Numbers and their units never break: `€&nbsp;107`, `12&nbsp;GB`. One number format per app via `Intl.NumberFormat`.

## 5. Space, grid, shape

- 4 px base unit. Tailwind spacing steps 1, 1.5, 2, 2.5, 3, 4, 5, 6, 8 (4 to 32 px). No arbitrary values.
- Inside components: 6 to 12 px. Between related blocks: 16 px. Between sections: 24 to 32 px.
- **App shell:** sidebar 208 px (collapsed 52 px) on `--subtle` with a hairline right border; top bar 48 px, white, hairline bottom; content padding 20 px top, 24 px sides (14 px on mobile).
- **Content width:** tables and dashboards fluid up to 1440 px; forms max 560 px; dialogs 420 px (confirm) or 560 px (form).
- **Control heights:** 30 px default buttons and inputs, 26 px small (toolbars, tables, bulk bars), 28 px search and filter controls.
- Left-aligned on one edge. Centre only a lone empty-state message on mobile.
- Detail pages: 8/4 split (main + properties panel).
- **Radius:** 4 px on buttons, inputs, chips, nav items. 6 px on cards, tables, dialogs, panels. Avatars and status dots round. No pills.
- **Elevation:** no shadows. Separation comes from hairlines and the white/`#fafafa` difference. Dialogs get a near-black overlay at 32%.

## 6. Components

Use shadcn/ui components, restyled by the theme. Specific rules:

**Buttons**
- One primary (blue fill, white text) per view. Secondary: white with `--border-strong` outline and near-black text. Ghost: no border, `--foreground-2` text, gray hover.
- Label = verb + object, sentence case: "Save pipeline", "Invite consultant". Never "OK", "Submit".
- Icons in buttons 15 px, before the label. Icon-only buttons 26 px square with `aria-label` and a tooltip.
- Loading: keep the label, add a 12 px spinner, disable. Never replace the label with "...".

**Forms**
- One column, max 560 px. Label above the field (500), help text below (12 px muted). Mark optional fields "(optional)".
- Sections separated by a hairline and an 11 px uppercase muted label.
- Validate on blur and on submit. Errors as in section 3. On submit, focus the first error and show a summary alert at the top (hairline border, 2 px blue left edge, `#fafafa` fill).
- Primary action bottom-left, ghost Cancel next to it.

**Tables** (the most-used component)
- 1 px `--border` outline, 6 px radius, white body.
- Header: `#fafafa`, 11 px muted sentence case, hairline below. Sticky.
- Rows: 32 px, hairline separators, no zebra. Hover `#f5f5f5`. Selected `--primary-soft` with a blue checkbox.
- Name column at weight 500 near-black, with its context (client, type) after it in muted text.
- Numbers right-aligned, tabular, unit in the header ("Cost (€)").
- **Sort and filter live in the column headers.** Every column that holds comparable values is sortable; every column with a limited set of values (status, owner, client, type) is filterable.
  - Click the header label to sort: ascending, descending, then back to the default order. The active column shows a blue `arrow-up` or `arrow-down` and near-black label, and sets `aria-sort` on the `<th>`. Inactive columns show a faint `arrows-sort` icon on hover only. One sort column at a time.
  - Filterable columns have a small `filter` icon button after the label, visible on header hover, on keyboard focus and whenever a filter is active. Active: `filter-filled` icon in blue with the number of selected values ("▼ 1").
  - The filter icon opens a 228 px popover: "Sort A to Z" and "Sort Z to A" (or "Newest first", "Highest first" for dates and numbers), a hairline, then the values as checkboxes with their counts, a search box when there are more than 6 values, and "Clear" and "Done" at the bottom. Checking a value filters the table at once; there is no Apply button. Esc or a click outside closes it.
  - Numeric and date columns get sort only, unless the user needs a range; then the popover shows "from" and "to" inputs.
  - Build it with TanStack Table (`getSortedRowModel`, `getFilteredRowModel`, `getFacetedUniqueValues` for counts) and one shared `DataTableColumnHeader` component, so every table in every app behaves the same.
  - With server-side data, sort and filter on the server and keep the same header UI; put sort and filters in the URL query so a filtered view can be shared and survives a refresh.
- Toolbar above the table: search (220 px) on the left, then every active filter as an outlined chip ("Status Succeeded ×", "Owner Sofie Maes ×"), plus fixed scope chips such as "Period Last 7 days", then a ghost "Clear all" when any filter is on, and a ghost "View" button (columns, density) at the far right. Header filters and chips are the same state: removing a chip clears that header filter.
- When filters leave no rows: keep the header and chips, show one row "No runs match these filters." with a "Clear filters" button. The footer says "5 of 20 runs match".
- Page-level actions (Export, New) sit in the page header, not the toolbar.
- Selecting rows swaps the toolbar for a bulk bar: "2 selected", small secondary buttons, ghost Cancel.
- Row actions in a `dots` menu at the end, faded until the row is hovered.
- Pagination below, 12 px muted: "Showing 1 to 20 of 1,284", default 20 rows per page.

**Navigation**
- Sidebar on `#fafafa`: blue logo (brand kit asset) with the app name after a hairline divider, then groups with 11 px muted labels, items 30 px high, 500 weight, gray icons.
- Active item: white fill with a hairline outline, near-black text, blue icon. Nothing else in the sidebar is blue.
- Counts right-aligned in 11 px muted.
- Top bar: breadcrumbs left (muted links, current page in near-black 500), search with a `/` shortcut hint and the user avatar (blue circle, white initials) right.
- Tabs: muted labels, the active one near-black with a 2 px blue underline.

**Feedback**
- Toasts bottom-right: near-black fill, white 12 px text, 5 s, with "Undo" where possible.
- Inline alerts: `#fafafa` fill, hairline border, 2 px blue left edge, blue icon.
- Badges: 4 px radius, hairline outline, 11 px text. A badge is a word.

**Dashboards and charts**
- KPI row: one bordered strip with at most four cells divided by hairlines. Each cell: 11 px uppercase label, 24 px figure, comparison in 12 px muted, status word with dot. The figure that needs attention is blue.
- Charts follow the brand kit chart page (https://plainsightpro.github.io/brand-kit/charts.html):
  - Default: every bar or line in blue `#000075`. Most charts use one colour.
  - 2 to 4 series with no semantic difference: `#000075`, `#3939A0`, `#7373AA`, `#ADADD4` in that order. Never a new hue.
  - Actual vs target: actual `#000075`, target `#ADADD4` or a thin blue line.
  - The one bar or point the title is about may use orange `#d5693a` as the view's orange touch. Use blue if the view already uses its orange touch. Orange is reserved for a single point in the chart palette.
  - Axes and axis labels in blue at 55% (`rgba(0,0,117,.55)`), gridlines in blue at 18%, only where values must be read off. No other colour in the plot area.
  - Sort bars by value unless the axis is time. Round axis numbers (€42K, not €42,137.50). Label data directly and drop the legend when labels fit.
- Every chart has a title that states the finding and a source line below, bottom-left, 10 px uppercase muted.
- No pies over three slices, no donuts, no gauges, no 3D.

## 7. States

Every data view implements all of these:

| State | How |
|---|---|
| Loading (first) | Skeleton rows in the shape of the content, `#f5f5f5` bars, slow opacity pulse. Show after 300 ms. |
| Loading (refresh) | Keep old data visible, small spinner in the toolbar. Never blank the screen. |
| Empty (no data yet) | Inside the table frame: a 20 px muted Tabler icon, one-line title (600), one sentence, one primary action. No illustration. |
| Empty (filtered) | "No runs match these filters." plus a secondary "Clear filters" button. |
| Error | Same frame, blue icon: what failed, what the user can do, a Retry button. Technical detail behind a "Details" disclosure. |
| Partial | Show what loaded, mark what did not, inline. |
| Permission | Say who can grant access. No generic 403 page. |
| Destructive confirm | Dialog naming the object and the consequence: "Delete pipeline Sales-daily? Its 214 runs are deleted too. This cannot be undone." For irreversible bulk actions, type the name to confirm. |
| Unsaved changes | Warn on leave. |

## 8. Copy

- Follows the Plainsight voice: clear, concrete, confident. Short sentences.
- Sentence case for everything a user reads, buttons included.
- Use the user's words for objects (consultant, run, invoice), the same word everywhere.
- Numbers, dates and names instead of vague words: "Last refresh 14:05 CET", not "Recently updated".
- No em dashes or en dashes as separators. No emoji. None of the banned words in the brand kit (leverage, seamless, robust, unlock, empower, elevate, delve, utilize, cutting-edge, game-changer, and the rest).
- Times always in Europe/Brussels with CET or CEST shown.

## 9. Never

Cream, red, green or yellow in the UI. More than one orange touch per view. Orange for button bars, headers, section fills, body-size text on white or decoration. Gradients. Shadows, glow, glass or blur. Emoji. Icons in tinted circles. An icon above every heading. Rows of identical cards with an icon, title and vague line. Coloured left borders on cards (the 2 px blue edge is for alerts only). Uppercase buttons. Bold (700) text. Pills and large radii. Dark themes. Rainbow charts. Illustrations and stock images. Centred page layouts. 40 px+ rows or controls as the default. Lorem ipsum.

## 10. Motion

- Only for feedback and orientation: dialog and sheet in/out, toast in, accordion open. 150 to 200 ms, ease-out, transform and opacity only.
- No page transitions, bouncing, parallax or auto-play.
- Respect `prefers-reduced-motion`.

## 11. Accessibility (WCAG 2.2 AA, non-negotiable)

- Every pairing in the theme meets AA: near-black 19.8:1, `#525252` 7.8:1, `#6b6b6b` 5.3:1, blue 16.7:1 on white; input borders 3.2:1.
- Visible focus on everything: 2 px blue ring, 2 px offset (inputs: inset ring).
- Full keyboard use: logical tab order, Esc closes overlays, Enter submits, arrows in menus.
- Every input has a label. Icon-only buttons have `aria-label`.
- Errors `role="alert"`, toasts in an `aria-live` region.
- Targets at least 24×24 px (26 px icon buttons, 14 px checkboxes inside a 32 px row cell).
- Information never by colour alone.

## 12. Responsive

- Desktop first, works at 390 px.
- Under 1024 px the sidebar collapses to 52 px icons; under 768 px it becomes a sheet behind a menu button.
- Tables under 768 px keep the name and status columns; the rest moves into the detail page.
- Dialogs become full-screen under 640 px.

## 13. Brand assets in apps

Load assets from the brand kit URL, never from a copy in the app repo, so apps follow brand kit updates. Never redraw, recolour or fill them.

**Logo** (https://plainsightpro.github.io/brand-kit/logos.html)
- `https://plainsightpro.github.io/brand-kit/assets/logos/plainsight-logo-blue.svg` on white and `#fafafa` (sidebar, sign-in). The white version only on a blue ground, which apps do not use.
- Minimum 80 px wide on screen (sidebar: 96 px). Clear space at least the height of the "P" on every side. No shadow, outline, stretch or tagline.
- The app name sits after the logo behind a 1 px hairline divider, 11 px muted, never as part of the wordmark.

**Triangles** (https://plainsightpro.github.io/brand-kit/graphics.html)
- `https://plainsightpro.github.io/brand-kit/assets/graphics/triangle-blue.svg`, outline only, as an asymmetric pair bleeding off the top-right corner, 10 to 15% opacity, `pointer-events: none`, `aria-hidden="true"`, `alt=""`. Keep 60% of each triangle visible.
- Only on welcome moments: the sign-in page, the first-use empty state ("No items yet"), onboarding steps, 404 and 500 pages, and an About or release-notes screen.
- Never on screens with data: lists, tables, dashboards, charts, forms, detail pages, dialogs. Never as an icon, bullet or status mark. Never larger than a third of the area it sits in.
- Rockets are not used in apps.

**Tool logos** (https://plainsightpro.github.io/brand-kit/assets/logos/tools/tools.json)
- To name a platform or tool (Microsoft Fabric, Databricks, Azure, Power BI), place its logo from `tools.json` at 14 to 16 px, unaltered, with the product name beside it. Only next to the name, never as decoration or as a navigation icon.
