# Page patterns

Every screen in a Plainsight app is one of these. Pick the pattern first, then fill it. If a screen fits none, it is usually two screens.

All patterns sit inside the same app shell. The start page and content, tile and profile pages use the reading density, all others the work density (DESIGN.md section 4).

```
┌──────────────┬──────────────────────────────────────────┐
│ LOGO (blue)  │ Runs › Sales-daily            [Search /] │  top bar 48 px, white, hairline
│ APP NAME     ├──────────────────────────────────────────┤
│              │ Page title (18 px, blue)  [Export] [Primary]
│ ⌂ Start      │ One line: what this page shows (muted)   │
│ ▤ Overview   │                                          │
│▐▤ Runs     ▌ │ Content (pattern below)                  │  cream canvas, white surfaces
│ + New        │                                          │
│              │                                          │
│  /\   /\     │  triangle pair: brand kit file, blue 12% │
│ /  \ /  \    │                                          │
├──────────────┤                                          │
│ [AP] Name    │                                          │
│ [NL|EN]      │                                          │
│ [Sign out]   │                                          │
└──────────────┴──────────────────────────────────────────┘
  248 px, white, hairline right; active item cream with hairline outline, blue icon and label
```

The sidebar is the same on every page except sign-in, data pages included. The drawing only marks the place of the triangles: always load the asset files (DESIGN.md section 13).

The patterns show an app under the Plainsight name. In a client-branded app, read "logo" as the client's logo and leave out every triangle pair, also on the band, sign-in, empty and error screens. The rest is the same.

## 1. Start page (one per app)

For: the first page after sign-in. Reading density. It answers "where do I go now?".

```
┌──────────────────────────────────────────────────────────┐
│ Good morning, An                (orange, 17 px)      /\  │  blue band, white triangle pair
│ Every pipeline and its tools, in one place.         /  \ │  title 40 px, white
│ One or two lines of lead                                 │  light navy
│ Find a tool or a page                                    │
│ [ search, white, 48 px                 ]                 │
└──────────────────────────────────────────────────────────┘
Daily tools
┌──────────────┬──────────────┬──────────────┬─────────────┐
│ (logo)       │ (logo)       │ (icon)       │ (logo)      │  one bordered strip, hairlines
│ Fabric       │ Power BI     │ Runs         │ Teams       │  name 18 px, blue
│ one line     │ one line     │ one line     │ one line    │
│ ↗ host       │ ↗ host       │ → In DataOps │ ↗ host      │  destination, 13 px muted
└──────────────┴──────────────┴──────────────┴─────────────┘
┌ Pipelines ───────────────┐ ┌ Reporting ─────────────────┐
│ + New pipeline           │ │ ▤ Week overview            │  white cards, rows with hairlines
│   one line               │ │   one line                 │
│   → In DataOps           │ │   → In DataOps             │
├──────────────────────────┤ ├────────────────────────────┤
│ ♪ Notifications …        │ │ ▤ Cost per client [No link yet]
└──────────────────────────┘ └────────────────────────────┘
```

- **Band:** title, at most two lines of lead, and a labelled search when there are more than about eight destinations. The greeting is optional; it is the page's one orange touch, so nothing else on the page is orange. No button in the band. No logo: the sidebar has it.
- **Tool strip:** the three to six destinations people open every day, in one white panel divided by hairlines. Not separate cards.
- **Groups:** everything else, as rows in a white card per group, in two columns where there is room. Group by what people want to do, not by system.
- **A tile or row is a real destination.** It has the real tool logo from the brand kit or one outline icon, the name, one concrete line and where it goes: the host with an `arrow-up-right` icon when it opens in a new tab, "In [app name]" with an `arrow-right` icon when it stays.
- The line says what you find or do there, in words only this tool can have: "Log your hours, 40 per week", not "Manage your time easily". If you cannot write that line, the tile does not belong on the page.
- No tile without a destination. One that is on its way stays, in gray, not clickable, with the outlined badge "No link yet". A handful at most.
- The whole tile is the link. New-tab links say so to screen readers. Hover: `#fafafa` fill and an underlined name.
- States: skeleton in the shape of the strip and the rows; error with Retry under the band; search without a match says so and offers "Clear search".
- Fewer than four destinations: skip this pattern and open the app on its main list or dashboard.

## 2. List (the default)

For: candidates, pipelines, invoices, runs, clients. Most screens.

```
Page title                            [Export] [New item]
1.284 runs, 12 need review

[Search……………]  [Period Last 7 days ×] [Status Failed ×]  Clear all   [View]
┌──────────────────────────────────────────────────────────┐
│ □ Pipeline ⏷      Status ⏷1     Owner ⏷  Updated   Cost (€)↓│  #fafafa, 11 px muted; click label = sort, ⏷ = filter
│ □ Sales-daily     • Failed      Sofie    14:05     12,40  … │  32 px rows, one orange attention dot, blue status text
│ □ Finance-month   · Succeeded   Wout     Yesterday  3,10  … │
└──────────────────────────────────────────────────────────┘
Showing 1 to 50 of 1.284                     ‹ 1 2 3 … 26 ›
```

- The line under the title states the count and what needs attention.
- Sort by clicking a column label; filter with the funnel icon in the header (DESIGN.md, Tables). Active filters also show as chips in the toolbar.
- Selecting rows shows a bulk action bar replacing the filter row: "3 selected  [Rerun] [Delete] Cancel".
- Row click opens the detail page (or a side sheet for quick edits).
- States: skeleton rows, empty with create action, filtered-empty with clear filters, error with retry.

## 3. Detail

For: one object with its properties and related items.

```
Runs / Sales-daily
Sales-daily                          [Edit] [Rerun]
Failed at 14:05 CEST, step 3 of 5: source table missing.

[Overview] [Runs] [Lineage] [Settings]          tabs: muted, active near-black with 2 px blue underline
┌───────────────────────────────┐ ┌───────────────────┐
│ main content (8 cols)         │ │ PROPERTIES (4)    │
│ timeline, logs, related table │ │ Owner   Sofie     │
│                               │ │ Created 3 Nov     │
└───────────────────────────────┘ └───────────────────┘
```

- The line under the title is the current status in one sentence, the most useful sentence on the page.
- Properties as a definition list in the side column (card title blue, label muted, value dark text). Both columns are white cards.
- Destructive actions live under the Settings tab or a `…` menu, never next to the primary button.

## 4. Form (create / edit)

```
Consultants / New consultant
New consultant

PERSONAL
First name
[……………………]
Email
[……………………]
We send the onboarding mail here.

CONTRACT
Day rate (€)
[……………]
Start date (optional)
[……………]

[Create consultant]  Cancel
```

- On a white card. Max 560 px wide, one column, sections divided by a hairline and an 11 px uppercase muted label.
- Long forms: sticky footer with the actions and a section index on the right above 1280 px.
- Edit uses the same layout with "Save changes". Warn on leave with unsaved changes.
- Short create flows (3 fields or fewer) open in a dialog from the list instead.

## 5. Dashboard

```
Billability, week 50
Billability dropped 4 points to 78%, mostly the data engineering team.   ← one line: what changed

┌──────────────────────────────────────────────────────────┐
│ BILLABILITY     REVENUE         OPEN JOBS      MARGIN     │  one bordered strip
│ 78%             € 142.300       14             17,2%      │
│ -4 pt vs wk 49  +6% vs wk 49    +3 vs wk 49    On target  │
│ • Behind        · On track      · On track     · On track │  blue figure, dot and status word
└──────────────────────────────────────────────────────────┘
Billability per team dropped most in data engineering        ← chart title = finding
[bar chart, blue bars, the team in question in orange (the view's one orange touch)]
Source: Power BI Billability model, refreshed 19 Dec 14:00 CET
```

- At most four figures, each with comparison, period and status word. The one that needs attention is blue.
- Below: detail charts, each with a finding as title and a source line.
- Filters (period, team) in the page header, applied to everything on the page.
- No card grids, no gauges, no donuts.

## 6. Settings

- Left: vertical list of setting groups. Right: one form per group, max 720 px, saved per group.
- Dangerous settings in a final "Danger zone" group: a bordered panel, each action as a secondary button with its consequence written out, always confirmed.

## 7. Wizard (multi-step)

Only when steps depend on each other (onboarding, import, connection setup). Otherwise use a form.

```
Import candidates                                   Step 2 of 4
1 Upload   ●2 Map columns   3 Review   4 Import      ← step list, current near-black 500 with blue dot

[content of step]

[Next: review]  Back                                 Save and exit
```

- Steps named after what happens, not "Step 2". Never lose input when going back.
- The last step shows a summary and the consequence before the final action.

## Sign-in and error pages

- Sign-in: no sidebar. The blue welcome band across the page with the white logo, "Sign in to [app name]" in white, one line of lead and the white triangle pair top-right. Under it on the cream canvas, on the same left edge, a 360 px white panel with one line on which account to use, the Microsoft Entra button as primary and who to ask for access.
- First-use empty state: the blue triangle pair at 12% inside the empty-state frame, top-right, cropped by the frame.
- 404 / 500: one sentence what happened, one link back, and the blue triangle pair at 12% in the top-right corner of the page. No illustrations.
