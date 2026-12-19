# Plainsight App Design System

Version 1.0, December 2026. Derived from the Plainsight brand manifest v1.5.0 (PlainsightPro/brand-kit). The brand kit is written for decks, documents and pages; this file translates it into rules for software. When the brand kit changes, update this file and `assets/plainsight-theme.css` together.

## 1. Principles

1. **Data first.** Our apps are work tools for people who handle data. Density, scanning and speed matter more than decoration.
2. **Same problem, same solution.** A table, a filter bar, a delete confirmation or an empty state looks and works the same in every Plainsight app.
3. **Calm.** Cream ground, white surfaces, blue text, one orange accent. Nothing moves unless it tells the user something.
4. **Say it in words.** Status, errors and results are written out. Colour and icons only back up the word.
5. **Structure is fixed, the skin is swappable.** For a client-branded app, replace the token values in the theme file with the client's colours and font. Layout, spacing, components, states and copy rules stay the same.

## 2. Stack

| Layer | Choice |
|---|---|
| Framework | React + TypeScript (Next.js or Vite) |
| Styling | Tailwind CSS v4 with CSS variables |
| Components | shadcn/ui (Radix primitives), themed with `plainsight-theme.css` |
| Tables | shadcn `data-table` on TanStack Table |
| Forms | react-hook-form + zod, shadcn `form` |
| Charts | shadcn `chart` (Recharts) with the Plainsight chart palette |
| Icons | Tabler Icons outline (`@tabler/icons-react`) |
| Toasts | shadcn `sonner` |
| Dates | date-fns, locale nl-BE or en-GB, timezone Europe/Brussels |

No second component library (MUI, Ant, Chakra, Bootstrap). No CSS-in-JS. No lucide icons in new code.

## 3. Colour

### Tokens

| Token | Value | Use |
|---|---|---|
| `--background` | cream `#fcf8f3` | App canvas |
| `--card`, `--popover` | white `#ffffff` | Tables, cards, dialogs, menus |
| `--foreground` | dark text `#1a1a3e` | Body text |
| `--primary` | blue `#000075` | Primary buttons, headings, active nav, meaningful borders |
| `--primary-foreground` | white | Text on blue |
| `--muted` | muted cream `#F3ECE4` | Table header band, quiet panels, selected row, skeletons |
| `--muted-foreground` | `#3939A0` | Secondary text, metadata, help text (8.8:1 on cream) |
| `--accent-attention` | orange `#d5693a` | The one thing that needs attention, focus-adjacent highlights |
| `--border` | light gray `#e8e8e8` | Decorative separators only (card edge, row hairline) |
| `--input` | blue `#000075` at 40% | Input borders (meaningful, so not light gray) |
| `--ring` | blue `#000075` | Focus ring |
| `--sidebar` | blue `#000075` | App navigation ground |
| `--sidebar-foreground` | white / light navy `#b0b0d0` | Nav text active / inactive |

### Rules
- Ground is cream. Surfaces are white. The sidebar is blue. No other backgrounds.
- **Orange is never text on a light ground.** It fails AA (3.36:1). On cream or white, orange is for borders, icons, badges, the 2 px marker on a selected tab, chart highlights, and text from 18.66 px bold up. On blue, orange text is fine.
- Text on an orange fill is blue, never white (except 24 px+).
- Light gray borders are decorative. A border that carries meaning (input, table header rule, chart baseline, selected state) is blue.
- **No red, green or yellow.** Status is a word. "Failed", "Behind", "Needs review" get the orange marker; "OK", "On track", "Done" stay in blue or dark text. A client brand may add a semantic red for destructive or failed states, but only in that client's theme file.
- No dark mode unless the brief asks for one.

## 4. Typography

- Inter only. Fallback Segoe UI, Calibri, Arial, sans-serif. Load with `next/font` or `@fontsource/inter` (400 and 700 only).
- Two weights: 400 for reading, 700 for headings, labels, numerals and buttons. No 500/600, no italics.
- Numbers in tables, KPIs and anything that lines up: `tabular-nums`.

| Role | Size / line height | Style |
|---|---|---|
| Page title | 24 / 32 | 700, sentence case |
| Section heading | 13 / 20 | 700, uppercase, tracking 0.06em, blue |
| Card / dialog title | 16 / 24 | 700, sentence case |
| Body (default in apps) | 14 / 20 | 400 |
| Small / help / metadata | 12 / 16 | 400, muted-foreground |
| Table header | 12 / 16 | 700, uppercase, tracking 0.06em |
| Button label | 13 / 16 | 700, uppercase, tracking 0.04em |
| KPI figure | 32 / 40 | 700, tabular |

- Emphasis comes from colour (blue) or a small uppercase label, never bold body text.
- Numbers and their units never break: `€&nbsp;107`, `12&nbsp;GB`. One number format per app: Dutch `15.000` and `4,0`, English `15,000` and `4.0`, via `Intl.NumberFormat`.

## 5. Space, grid, shape

- 4 px base unit. Use Tailwind spacing steps 1, 2, 3, 4, 6, 8, 12, 16 (4 to 64 px). No other values.
- Inside components: 8 to 16 px. Between related blocks: 24 px. Between sections: 32 to 48 px.
- **App shell:** sidebar 240 px (collapsed 64 px), top bar 56 px, content padding 24 px (16 px under 768 px).
- **Content width:** tables and dashboards fluid up to 1440 px; forms and reading content max 720 px; dialogs 480 px (confirm) or 640 px (form).
- Everything left-aligned on one edge. Centre only a lone empty-state message, never a page.
- Prefer asymmetric splits for detail pages: 5/7 or 8/4 (main + side panel). Equal columns only for equal content.
- **Radius:** 2 px on buttons, inputs, badges, checkboxes. 8 px on cards, dialogs, popovers, tables. Nothing round except avatars and radio buttons. No pills.
- **Elevation:** no shadows. Separate with the white-on-cream contrast, a 1 px border or space. Dialogs and sheets get a blue overlay at 40% behind them. Menus and popovers get a 1 px border.

## 6. Components

Use shadcn/ui components, restyled by the theme. Specific rules:

**Buttons**
- One primary (blue fill) per view. Secondary is outline (blue border, blue text). Tertiary is ghost (blue text).
- Label = verb + object: "Save pipeline", "Invite consultant". Never "OK", "Submit", "Click here".
- Heights: 36 px default, 32 px in tables and toolbars. Minimum target 24×24 px.
- Destructive actions are secondary buttons named after what they destroy ("Delete 3 runs") and always confirm (see states). Never a red fill in the Plainsight theme.
- Loading: keep the label, add a spinner, disable. Never replace the label with "...".

**Forms**
- One column. Label above the field, help text below it. Mark optional fields "(optional)"; required is the default.
- Validate on blur and on submit, not on every keystroke. Error text below the field in dark text with a Tabler `alert-circle` icon in orange; input border turns orange. Focus moves to the first error on submit, and a summary appears at the top for forms longer than one screen.
- Primary action bottom-left, aligned with the fields. Secondary next to it. Sticky footer for long forms.
- Never disable the submit button to signal invalid input; let it validate and explain.

**Tables** (the most-used component in our apps)
- White surface, 8 px radius, 1 px border.
- Header: muted cream band, 12 px uppercase bold, 2 px blue bottom rule. Sticky on scroll.
- Rows: 40 px (32 px compact), 1 px light gray hairline between rows. No zebra striping. Hover: muted cream. Selected: muted cream plus a 2 px blue left marker on the checkbox column.
- Text left-aligned, numbers right-aligned with tabular figures and the unit in the header ("COST (€)"), dates in one format.
- Toolbar above the table: search left, filters next to it, primary action right. Active filters shown as removable chips (2 px radius, not pills).
- Pagination or virtualisation from 50 rows. Show the total ("1.284 runs").
- Row actions in a `…` menu at the end of the row; the main action on click of the row.
- Status column: a word, optionally with an orange 6 px square marker when it needs attention.

**Navigation**
- Left sidebar on blue, max 7 top-level items, grouped with uppercase labels. Active item: white text and a 2 px orange left marker. Inactive: light navy.
- Logo top of sidebar: white variant. App switcher below it if the user has several Plainsight apps.
- Breadcrumbs on detail pages. Page title always visible in the content area.
- Tabs for sibling views of one object; the active tab gets a 2 px blue underline.

**Feedback**
- Toasts (sonner) bottom-right for completed actions, 5 s, with "Undo" where possible.
- Inline alerts (white, 1 px border, 2 px orange top rule when it needs attention) for persistent page-level messages.
- Badges: 2 px radius, muted cream fill, 12 px text. A badge is a word, never a dot.

**Charts**
- Palette in order: `#000075`, `#3939A0`, `#7373AA`, `#ADADD4`. The series the title is about in orange `#d5693a`. Nothing else coloured.
- Label data directly; drop the legend when labels fit. Bars sorted by value unless the axis is time.
- No pies over three slices, no donuts, no gauges, no 3D.
- Every chart has a title that states the finding, and a source and refresh line below it in small muted text.

## 7. States

Every data view implements all of these:

| State | How |
|---|---|
| Loading (first) | Skeleton in the shape of the content, muted cream blocks, no shimmer gradient. Show after 300 ms, not before. |
| Loading (refresh) | Keep old data visible, small spinner in the toolbar. Never blank the screen. |
| Empty (no data yet) | One sentence saying what will appear here, one primary action to create the first item. No illustration. |
| Empty (filtered) | "No runs match these filters." plus a "Clear filters" button. |
| Error | What failed, in plain words, and what the user can do: "Could not load invoices. Yuki did not respond. Try again in a minute." plus a Retry button. Technical detail behind a "Details" disclosure. |
| Partial | Show what loaded, mark what did not, inline. |
| Permission | Say who can grant access. No generic 403 page. |
| Destructive confirm | Dialog naming the object and the consequence: "Delete pipeline Sales-daily? Its 214 runs are deleted too. This cannot be undone." For irreversible bulk actions, type the name to confirm. |
| Unsaved changes | Warn on leave. |

## 8. Copy

- Follows the Plainsight voice: clear, concrete, confident. Short sentences.
- Sentence case for titles, buttons in uppercase via CSS only (write the label in sentence case in code).
- Use the user's words for objects (consultant, run, invoice), the same word everywhere.
- Numbers, dates and names instead of vague words: "Last refresh 14:05 CET", not "Recently updated".
- No em dashes or en dashes as separators. No emoji. None of the banned words in the brand kit (leverage, seamless, robust, unlock, empower, elevate, delve, utilize, cutting-edge, game-changer, and the rest).
- Language: the app's language consistently. Dutch apps use "je/jij" unless the client asks for "u".
- Times always in Europe/Brussels with CET or CEST shown.

## 9. Never (the AI look)

Gradients (also on text and buttons). Shadows, glow, glass or blur effects. Emoji. Icons in tinted circles or squares. An icon above every heading. Rows of three or four identical cards with an icon, title and vague line. Cards with a coloured left border. Check and cross marks or traffic-light dots instead of words. Pills and large rounded corners. Dark slate or charcoal themes. Rainbow charts. Stock or AI-generated illustrations and people. Centred everything. Hover animations that move layout. Placeholder lorem ipsum in a delivered screen.

Use instead: KPI rows of at most four figures, each with comparison, period and status word; comparison tables instead of card grids; words for status.

## 10. Motion

- Only for feedback and orientation: dialog and sheet in/out, toast in, accordion open. 150 to 200 ms, ease-out, transform and opacity only.
- No animated page transitions, no bouncing, no parallax, no auto-playing anything.
- Respect `prefers-reduced-motion`: drop to instant.

## 11. Accessibility (WCAG 2.2 AA, non-negotiable)

- Every pairing in the theme meets AA. Do not invent new pairings.
- Visible focus on everything focusable: 2 px blue ring with 2 px offset (white ring on the blue sidebar).
- Full keyboard use: tab order follows reading order, Esc closes overlays, Enter submits forms, arrow keys in menus and tables.
- Every input has a `<label>`. Icon-only buttons have `aria-label` and a tooltip.
- Status and errors are announced (`aria-live="polite"` for toasts, `role="alert"` for form errors).
- Targets at least 24×24 px. Text resizable to 200% without loss.
- Information never by colour alone.

## 12. Responsive

- Desktop first (our users work at a desk), but every screen works at 390 px.
- Under 1024 px the sidebar collapses to icons; under 768 px it becomes a sheet behind a menu button.
- Tables under 768 px: keep the first column and status, move the rest into an expandable row or a card list. Never horizontal-scroll a whole page.
- Dialogs become full-screen sheets under 640 px.
