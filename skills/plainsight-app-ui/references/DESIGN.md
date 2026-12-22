# Plainsight App Design System

Version 2.5, 2026-12-22. Apps have a cream canvas with white surfaces, a white sidebar that carries the logo and the triangles, blue headings and near-black text. Plainsight blue `#000075` is the primary UI colour. The start page and the sign-in page open with a blue welcome band. One orange touch per view is allowed. This describes an app under the Plainsight name. An app that carries a client's brand keeps the structure and drops the Plainsight logo and triangles (section 1, principle 6).

The `apps` section of the [Plainsight brand kit](https://plainsightpro.github.io/brand-kit/) manifest (`assets/templates/brand.json`, version 1.7.1) is the source for these app rules. If the skill and the brand kit disagree, the brand kit wins. Apps use the brand kit logo, Inter, the voice, the chart palette (section 6) and the triangle graphics (section 13).

## 1. Principles

1. **Data first.** Our apps are work tools. Density, scanning and speed matter more than decoration.
2. **Same problem, same solution.** A table, a filter bar, a delete confirmation or an empty state looks and works the same in every Plainsight app.
3. **Character in the shell, calm in the content.** The sidebar, the canvas and the welcome band make an app under the Plainsight name recognisably Plainsight. Inside a table, card, chart or form nothing decorates: near-black text, gray for everything secondary, blue headings.
4. **Density follows the task.** Work screens are compact: 13 px base, 32 px table rows, 30 px controls. Reading screens use the larger scale. Section 4 says which is which.
5. **Say it in words.** Status, errors and results are written out. Colour and icons only back up the word.
6. **Structure is fixed, the skin is swappable.** For a client-branded app, set `--primary` to the client's colour and set the four band tokens with it: `--band`, `--band-foreground`, `--band-lead` and `--band-greeting`. Every text pairing on the band must reach 4.5:1, and `--primary` must reach it on white and on cream. Safe default for a client: white title, white greeting and white lead text; soften the lead only as far as it still passes. The Plainsight orange and lavender are chosen for `#000075` and fail on many other blues. The canvas stays cream, or takes the client's own light canvas through `--canvas` and `--canvas-muted`. The white sidebar, the welcome band on start and sign-in, layout, spacing, components, states and copy rules stay the same.
   - **The client's logo, not ours.** It sits in the sidebar where the Plainsight logo would sit, and also in the top bar on small screens and on the sign-in band.
   - **No Plainsight logo and no triangles anywhere:** not at the sidebar foot, not on the welcome band, not on sign-in, empty, onboarding, error or about screens. The triangles are Plainsight's mark, so never recolour them for a client or replace them with a client shape.
   - Apps under the Plainsight name, internal tools and Plainsight products alike, keep logo and triangles on every page (section 13).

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
| `--canvas` | `#fcf8f3` | Brand cream: the page behind every surface, and the fill of the active nav item |
| `--canvas-muted` | `#f3ece4` | Hover for ghost buttons, pagers and links that sit directly on the canvas |
| `--background` (`--card`, `--popover`, `--sidebar`) | `#ffffff` | Surfaces: sidebar, top bar, cards, tables, dialogs, popovers, inputs |
| `--subtle` (`--muted`) | `#fafafa` | Quiet areas inside a white surface: table header, code blocks |
| `--hover` (`--accent`) | `#f5f5f5` | Row and item hover inside a white surface, skeletons |
| `--foreground` | `#0a0a0a` | Body text, names in tables, KPI figures |
| `--foreground-2` | `#525252` | Secondary text that still needs reading (body of a dialog, nav items) |
| `--muted-foreground` | `#6b6b6b` | Labels, metadata, help text, table header (5.3:1 on white, 5.0:1 on cream) |
| `--border` | `#ebebeb` | Hairlines: card edge, row separator, section divider |
| `--border-strong` | `#d4d4d4` | Secondary button, chip, filter outline |
| `--input` | `#8f8f8f` | Input borders (3.2:1 on white, 3.1:1 on cream; WCAG asks 3:1). Not on a gray fill |
| `--primary` | Plainsight blue `#000075` | Headings, tile names, links, primary button, focus ring (white on the band), selected tab underline, active nav item, attention text and blue attention marks, checkbox fill |
| `--band` | `#000075` | The welcome band, on the start page and the sign-in page only. Its own value, not linked to `--primary` |
| `--band-foreground` | `#ffffff` | Title and focus ring on the band (16.7:1) |
| `--band-lead` | `#b0b0d0` | Lead text and labels on the band (7.9:1) |
| `--band-greeting` | `#d5693a` | The greeting on the band (4.70:1), the one orange touch of that view |
| `--primary-soft` | `#f0f0f8` | Selected table rows |
| `--attention` | Plainsight orange `#d5693a` | The one orange touch of the view: an attention dot or a chart point (on the start page: the greeting, `--band-greeting`) |

### Rules
- **Cream canvas, white surfaces.** The page is cream. Everything that holds content is a white surface with a hairline edge. Only page headers, toolbars, tabs, section titles and pagination sit directly on the canvas. No cream fill inside a white surface, except the active nav item.
- **Blue has fixed jobs.** Headings (page, section, card and dialog titles, tile names and their icons), links, the primary button, selection, focus, the active nav item and written attention statuses. On the welcome band the title and the focus rings are white. Never blue body text. Never a blue fill outside the welcome band, the primary button and small selected or identity marks: a checked box, the chosen language, the user's initials. Charts follow section 6.
- **One orange touch per view:** an attention status dot, the one highlighted chart point, or the greeting on the welcome band. White, gray and near-black are the neutrals. No red, green or yellow in the UI.
- **Orange as text only on the band.** On blue it reaches 4.70:1, which passes AA (4.5:1) with little to spare, so use it from 16 px at weight 600 upward. On white (3.55:1) and on cream (3.36:1) it fails for body-size text.
- **Status is a word with a 6 px dot.** Normal states (Succeeded, Done, On target) get a light gray dot and secondary text. Running gets a dark gray dot. An attention status (Failed, Behind, Needs review) keeps its written word in blue or near-black at weight 500. Its dot may be orange. As a dot, orange meets the 3:1 non-text minimum on white and on cream. Use `data-attention="blue"` for blue dots when the view already uses its orange touch, including in a chart.
- Form errors: input border turns near-black and 2 px, message below in near-black with a blue `alert-circle` icon. Never colour alone.
- Destructive actions are secondary buttons with a confirmation dialog, never a red button. A client theme may add a semantic red only in that client's theme file.
- No dark mode unless the brief asks for one.

## 4. Typography

- Inter only (from the brand kit). Fallback Segoe UI, Calibri, Arial, sans-serif. Load 400, 500 and 600 with `@fontsource/inter` or `next/font`.
- Three weights: 400 for reading, 500 for UI (buttons, names, labels), 600 for titles, tile names, nav items and KPI figures. No 700, no italics.
- Sentence case everywhere except the app name in the sidebar and section labels in forms and KPI strips (11 px uppercase, gray).
- Headings are blue. Body text is near-black.
- `tabular-nums` on numbers, times and money. Not on names: Inter's tabular hyphens look spaced.

### Two densities, one rule

Ask what the user does on the page. **Acting on records or comparing them is work. Reading, or choosing where to go, is reading.** If the main content is a table, a filter bar, a chart or a form, it is a work screen. One page has one density; never mix them. The shell has one size on both.

| | Work (default) | Reading |
|---|---|---|
| Pages | List, record detail, form, dashboard, settings, wizard | Start page, tile and overview pages, content pages, profile pages |
| Body | 13 / 19 | 15 / 24 |
| Page title | 18 / 26 | 32 / 40; on the welcome band 40 / 48 (32 / 40 on a phone) |
| Lead under the title | 13 / 19, muted | 17 / 26 |
| Section or card title | 14 / 20 | 20 / 28 |
| Tile name | not used | 16 / 24 in a list, 18 / 26 in the tool strip |
| Short description | 12 / 16 | 14 / 22 |
| Metadata | 12 / 16 | 13 / 20 |
| Buttons and inputs | 30 px high, 13 px text | 36 px high, 14 px text; the search on the band 48 px, 17 px text |
| Rows | 32 px | 16 px above and below the content |
| Content padding | 20 px top, 24 px sides (14 px on a phone) | 40 px (24 px on a phone) |

Reading screens set `ps-reading` on the content wrapper and use `text-meta`, `text-control`, `text-body`, `text-lead`, `text-heading`, `text-title` and `text-display`. A work screen never uses these.

### Work scale in detail

| Role | Size / line height | Style |
|---|---|---|
| Page title | 18 / 26 | 600, blue, tracking -0.01em |
| Card, dialog, chart title | 13-14 / 20 | 600, blue |
| Body (default) | 13 / 19 | 400 |
| Small, help, metadata | 12 / 16 | 400, muted |
| Table header | 11 / 16 | 500, muted, sentence case |
| Section label | 11 / 16 | 500, muted, uppercase, tracking 0.04em |
| Button | 13 / 16 | 500, sentence case |
| KPI figure | 24 / 32 | 600, tracking -0.02em, tabular |

- Emphasis comes from weight 500 or the near-black colour against gray, never from bold body text.
- Numbers and their units never break: `€&nbsp;107`, `12&nbsp;GB`. One number format per app via `Intl.NumberFormat`.

## 5. Space, grid, shape

- 4 px base unit. Tailwind spacing steps 1, 1.5, 2, 2.5, 3, 4, 5, 6, 8 (4 to 32 px). No arbitrary values.
- Inside components: 6 to 12 px. Between related blocks: 16 px. Between sections: 24 to 32 px.
- **App shell:** white sidebar 248 px (collapsed 52 px) with a hairline right border, on every page except sign-in; top bar 48 px, white, hairline bottom; cream canvas; content padding per density (section 4). The start page has no top bar on a desktop: the band starts at the top edge.
- **Welcome band:** full width of the content area. Padding 64 px top, 40 px sides, 56 px bottom (40, 24 and 36 px on a phone). Text at most 768 px wide, lead 672 px, search 576 px.
- **Content width:** tables and dashboards fluid up to 1440 px; forms max 560 px; dialogs 420 px (confirm) or 560 px (form).
- **Control heights on work screens:** 30 px default buttons and inputs, 26 px small (toolbars, tables, bulk bars), 28 px search and filter controls.
- Left-aligned on one edge. Centre only a lone empty-state message on mobile.
- Detail pages: 8/4 split (main + properties panel).
- **Radius:** 4 px on buttons, inputs, chips, nav items. 6 px on cards, tables, dialogs, panels. Status dots round, the user's avatar square with 4 px. No pills.
- **Elevation:** no shadows. Separation comes from hairlines and white on cream. Dialogs get a near-black overlay at 32%.

## 6. Components

Use shadcn/ui components, restyled by the theme. Specific rules:

**Buttons**
- One primary (blue fill, white text) per view. Secondary: white with `--border-strong` outline and near-black text. Ghost: no border, `--foreground-2` text, gray hover.
- Label = verb + object, sentence case: "Save pipeline", "Invite consultant". Never "OK", "Submit".
- Icons in buttons 15 px, before the label. Icon-only buttons 26 px square with `aria-label` and a tooltip.
- Loading: keep the label, add a 12 px spinner, disable. Never replace the label with "...".

**Forms**
- One column, max 560 px, on a white card. Label above the field (500), help text below (12 px muted). Mark optional fields "(optional)".
- Sections separated by a hairline and an 11 px uppercase muted label.
- Validate on blur and on submit. Errors as in section 3. On submit, focus the first error and show a summary alert at the top (hairline border, 2 px blue left edge, white fill).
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
- White sidebar, on every page except sign-in, from top to bottom:
  1. The blue logo, 128 px wide, 30 px from the top and 24 px from the left. The app name 8 px under it: 12 px, 600, uppercase, tracking 0.08em, blue. Together they link to the start page. In a client-branded app the client's logo takes this place.
  2. Navigation, 36 px lower: items 40 px high, 14 px text at weight 600 in `--foreground-2`, an 18 px gray outline icon, 2 px between items. More than eight items: 32 px high. Groups may have an 11 px muted label.
  3. The blue triangle pair in the free space (section 13). In a client-branded app this space stays empty.
  4. A hairline, then the user block: a 32 px square blue avatar with white initials and the name at 14 px, 600. Under it the language switch, when the app has more than one language (chosen language blue with white text, `aria-pressed`), and a small secondary "Sign out" button.
- Active item: cream fill, hairline outline, blue icon and blue label.
- Counts right-aligned in 11 px muted.
- Top bar: breadcrumbs left (muted links, current page in near-black 500), search with a `/` shortcut hint right. The user block lives in the sidebar, not here.
- Tabs: muted labels, the active one near-black with a 2 px blue underline.

**Feedback**
- Toasts bottom-right: near-black fill, white 12 px text, 5 s, with "Undo" where possible.
- Inline alerts: white fill, hairline border, 2 px blue left edge, blue icon.
- Badges: 4 px radius, hairline outline, 11 px text. A badge is a word.

**Dashboards and charts**
- KPI row: one bordered strip with at most four cells divided by hairlines. White, like every surface. Each cell: 11 px uppercase label, 24 px figure, comparison in 12 px muted, status word with dot. The figure that needs attention is blue.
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

Red, green or yellow in the UI. Cream inside a white surface (the active nav item is the exception), or white as the canvas. A blue band on a list, detail, form, dashboard or settings page. Blue body text. More than one orange touch per view. Orange for button bars, headers, section fills, body-size text on white or cream, or decoration. Triangles inside tables, cards, charts, forms or dialogs, or a Plainsight app's shell without them. A Plainsight logo or triangles in a client-branded app. Gradients. Shadows, glow, glass or blur. Emoji. Icons in tinted circles. An icon above every heading. Rows of identical cards with an icon, title and vague line (start page tiles follow patterns.md section 1: real destinations, concrete lines, one bordered strip or rows in a card). Coloured left borders on cards (the 2 px blue edge is for alerts only). Uppercase buttons. Bold (700) text. Pills and large radii. Dark themes. Rainbow charts. Illustrations and stock images. Centred page layouts. 40 px+ rows or controls on a work screen (sidebar items are the exception). Lorem ipsum.

## 10. Motion

- Only for feedback and orientation: dialog and sheet in/out, toast in, accordion open. 150 to 200 ms, ease-out, transform and opacity only.
- No page transitions, bouncing, parallax or auto-play.
- Respect `prefers-reduced-motion`.

## 11. Accessibility (WCAG 2.2 AA, non-negotiable)

- Every pairing in the theme meets AA (4.5:1 for text, 3:1 for control edges and marks):

| | on white | on cream `#fcf8f3` | on `#f3ece4` |
|---|---|---|---|
| Near-black `#0a0a0a` | 19.80 | 18.72 | 16.90 |
| Blue `#000075` | 16.71 | 15.80 | 14.27 |
| `#525252` | 7.81 | 7.39 | 6.67 |
| `#6b6b6b` | 5.33 | 5.04 | 4.55 |
| Input border `#8f8f8f` | 3.23 | 3.06 | 2.76, not used |
| Orange `#d5693a`, marks only | 3.55 | 3.36 | 3.03 |

  On the blue band: white 16.71, light navy `#b0b0d0` 7.93, orange 4.70.
- Visible focus on everything: 2 px blue ring, 2 px offset (inputs: inset ring). On the welcome band the ring is white.
- Full keyboard use: logical tab order, Esc closes overlays, Enter submits, arrows in menus.
- Every input has a label. Icon-only buttons have `aria-label`.
- Errors `role="alert"`, toasts in an `aria-live` region.
- Targets at least 24×24 px (26 px icon buttons, 14 px checkboxes inside a 32 px row cell).
- Information never by colour alone.

## 12. Responsive

- Desktop first, works at 390 px.
- Under 1024 px the sidebar collapses to 52 px icons, with the avatar and an icon-only sign-out button at the foot. A menu button in the top bar opens the full sidebar over the page. Under 768 px the icons go too and only the menu button stays.
- The open sidebar behaves like a sheet. A dimmed backdrop (`bg-foreground/30`) covers the page, focus moves into the sidebar and the page behind it is `inert`. It closes with its own close button, a click or tap outside, Esc, or by choosing a page. On close, focus returns to the menu button, or moves to the new page. The menu button has `aria-expanded`. If the window grows past 1024 px, the sheet closes by itself.
- Nothing invisible is focusable. Collapsed to icons, the logo block is removed (`display: none`), not only its image. Hidden under 768 px, the closed sidebar is `inert` or not in the page.
- Sign-in replaces the shell, it does not cover it: no control of the app stays reachable, and the URL says sign-in as long as the page shows it.
- While the sidebar is collapsed or hidden, the top bar shows the blue logo at 96 px, on the start page too.
- Start page tiles stack under 640 px, with the logo or icon beside the name.
- Tables under 768 px keep the name and status columns; the rest moves into the detail page.
- Dialogs become full-screen under 640 px.

## 13. Brand assets in apps

Load assets from the brand kit URL, never from a copy in the app repo, so apps follow brand kit updates. Never redraw, recolour or fill them.

The logo and triangle rules below are for apps under the Plainsight name. A client-branded app has the client's logo in the same places and no triangles at all (section 1, principle 6). The tool logo rules hold for every app.

**Logo** (https://plainsightpro.github.io/brand-kit/logos.html)
- `https://plainsightpro.github.io/brand-kit/assets/logos/plainsight-logo-blue.svg` at the top of the white sidebar.
- `https://plainsightpro.github.io/brand-kit/assets/logos/plainsight-logo-white.svg` on the blue welcome band, only on a page without a sidebar, such as sign-in. One logo per view: the band on the start page has none, the sidebar already carries it.
- Minimum 80 px wide on screen (sidebar and band: 128 px, top bar: 96 px). Clear space at least the height of the "P" on every side. No shadow, outline, stretch or tagline.
- The app name sits 8 px under the logo as its own label (section 6, Navigation), never as part of the wordmark.

**Triangles** (https://plainsightpro.github.io/brand-kit/graphics.html)
- The triangles are what makes an app recognisably Plainsight. In an app under the Plainsight name every page carries them in the shell: at the sidebar foot, or on the band of the sign-in page. Never drop them to make a screen quieter.
- Files: `https://plainsightpro.github.io/brand-kit/assets/graphics/triangle-blue.svg` on light, `triangle-white.svg` in the same folder on the band. Outline only, always an asymmetric pair cropped by the edges, `pointer-events: none`, `aria-hidden="true"`, `alt=""`. No triangle is wider than a third of the page. The back triangle always shows at least 60% of its height. **Named exception, sidebar foot only:** the front triangle there shows about 46%, so the pair rises from behind the user block.

| Where | File, opacity | Width | Back triangle | Front triangle |
|---|---|---|---|---|
| Sidebar foot, every page with a sidebar (`ps-tri-sidebar`) | blue, 12% | 190 px, at most 33% of the page | 64 px past the left edge, 70 px past the bottom | 28 px from the left edge, 118 px past the bottom |
| Welcome band (`ps-band`) | white, 8% | 300 px, at most 33% of the band | 128 px past the top, 78 px past the right edge | 50 px past the top, 56 px from the right edge |
| First-use empty state, onboarding, 404 and 500, about (`ps-tri-corner`) | blue, 12% | 150 px, at most 33% of the frame | 62 px past the top, 34 px past the right edge | 26 px past the top, 56 px from the right edge |

- The offsets are for the full width. A smaller triangle scales them along, so the crop stays the same. The theme does this with `translate` percentages. On the band that gives 300 px on a 1440 px page, 236 px at 768 px and 124 px at 375 px.
- At the sidebar foot the pair fills the space between the navigation and the user block and never overlaps either. With less than 131 px free the back triangle would show less than 60%, so the pair is left out. It is also left out while the sidebar is collapsed to icons.
- Never inside a table, card, chart, form or dialog. Never as an icon, bullet or status mark. Never larger than a third of the page.
- Rockets are not used in apps.

**Tool logos** (https://plainsightpro.github.io/brand-kit/assets/logos/tools/tools.json)
- To name a platform or tool (Microsoft Fabric, Databricks, Azure, Power BI), place its logo from `tools.json` at 14 to 16 px, unaltered, with the product name beside it. On a start page tile: 30 px in the tool strip, 22 px in a list. Only next to the name, never as decoration or as an icon in the sidebar.
