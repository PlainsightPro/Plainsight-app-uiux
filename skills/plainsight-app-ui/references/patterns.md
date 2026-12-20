# Page patterns

Every screen in a Plainsight app is one of these. Pick the pattern first, then fill it. If a screen fits none, it is usually two screens.

All patterns sit inside the same app shell:

```
┌──────────┬──────────────────────────────────────────────┐
│ LOGO|App │ Runs › Sales-daily              [Search /] AP│  top bar 48 px, white, hairline
│          ├──────────────────────────────────────────────┤
│ Monitor  │ Page title (18 px)        [Export] [Primary] │  page header
│ Overview │ One line: what this page shows (muted)       │
│ ▢Runs    │                                              │
│ Build    │ Content (pattern below)                      │  white canvas, 20/24 px padding
│ New      │                                              │
│          │                                              │
│ Settings │                                              │
└──────────┴──────────────────────────────────────────────┘
  208 px, #fafafa, hairline right; active item white with blue icon
```

## 1. List (the default)

For: candidates, pipelines, invoices, runs, clients. Most screens.

```
Page title                            [Export] [New item]
1.284 runs, 12 need review

[Search……………]  [Period Last 7 days ×] [Status Failed ×]  Clear all   [View]
┌──────────────────────────────────────────────────────────┐
│ □ Pipeline ⏷      Status ⏷1     Owner ⏷  Updated   Cost (€)↓│  #fafafa, 11 px muted; click label = sort, ⏷ = filter
│ □ Sales-daily     • Failed      Sander   14:05     12,40  … │  32 px rows, one orange attention dot, blue status text
│ □ Finance-month   · Succeeded   Bo       Yesterday  3,10  … │
└──────────────────────────────────────────────────────────┘
Showing 1 to 50 of 1.284                     ‹ 1 2 3 … 26 ›
```

- The line under the title states the count and what needs attention.
- Sort by clicking a column label; filter with the funnel icon in the header (DESIGN.md, Tables). Active filters also show as chips in the toolbar.
- Selecting rows shows a bulk action bar replacing the filter row: "3 selected  [Rerun] [Delete] Cancel".
- Row click opens the detail page (or a side sheet for quick edits).
- States: skeleton rows, empty with create action, filtered-empty with clear filters, error with retry.

## 2. Detail

For: one object with its properties and related items.

```
Runs / Sales-daily
Sales-daily                          [Edit] [Rerun]
Failed at 14:05 CEST, step 3 of 5: source table missing.

[Overview] [Runs] [Lineage] [Settings]          tabs: muted, active near-black with 2 px blue underline
┌───────────────────────────────┐ ┌───────────────────┐
│ main content (8 cols)         │ │ PROPERTIES (4)    │
│ timeline, logs, related table │ │ Owner   Sander    │
│                               │ │ Created 3 Nov     │
└───────────────────────────────┘ └───────────────────┘
```

- The line under the title is the current status in one sentence, the most useful sentence on the page.
- Properties as a definition list in the side column (label muted, value dark text).
- Destructive actions live under the Settings tab or a `…` menu, never next to the primary button.

## 3. Form (create / edit)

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

- Max 560 px wide, one column, sections divided by a hairline and an 11 px uppercase muted label.
- Long forms: sticky footer with the actions and a section index on the right above 1280 px.
- Edit uses the same layout with "Save changes". Warn on leave with unsaved changes.
- Short create flows (3 fields or fewer) open in a dialog from the list instead.

## 4. Dashboard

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

## 5. Settings

- Left: vertical list of setting groups. Right: one form per group, max 720 px, saved per group.
- Dangerous settings in a final "Danger zone" group: a bordered panel, each action as a secondary button with its consequence written out, always confirmed.

## 6. Wizard (multi-step)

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

- Sign-in: white canvas, a 340 px bordered panel with the blue logo, title, one line and the Microsoft Entra button as primary. A triangle pair from the brand kit top-right at 12% opacity (DESIGN.md section 13).
- First-use empty state: the same triangle pair inside the empty-state frame, top-right, cropped by the frame.
- 404 / 500: one sentence what happened, one link back. No illustrations.
