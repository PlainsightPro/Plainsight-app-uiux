# Review checklist

Run before handing over any UI change. Fix every "no". Report what you could not fix and why.

## Structure
- [ ] The screen follows one pattern from patterns.md.
- [ ] One primary button on the view. Its label is verb + object.
- [ ] The line under the page title says something specific (count, status, what changed).
- [ ] Content left-aligned on one edge; widths match DESIGN.md (forms 720, dialogs 480/640).

## Components and tokens
- [ ] Every control comes from `components/ui` (shadcn, Plainsight theme). No hand-rolled buttons, inputs, dialogs or menus.
- [ ] No hex values, arbitrary Tailwind values or inline colour/spacing styles in the diff. Search the diff for `#`, `[`, `style=`.
- [ ] No `shadow-*`, `rounded-full` (except avatars), `rounded-xl`/`2xl`, `bg-gradient-*`, `blur`, `backdrop-blur`.
- [ ] Icons are Tabler outline, one size per context, none decorative.
- [ ] Inter, weights 400 and 700 only, no italics. Numbers use `tabular-nums`.

## Colour
- [ ] Orange appears at most once per view and never as small text on cream or white.
- [ ] Meaningful borders (inputs, table header rule) are blue, not light gray.
- [ ] Status is written as a word; colour only backs it up. No red/green/yellow in the Plainsight theme.

## States
- [ ] Loading: skeleton after 300 ms, refresh keeps old data.
- [ ] Empty: one sentence plus a create action. Filtered empty: clear filters.
- [ ] Error: what failed, what to do, Retry. Technical detail hidden behind Details.
- [ ] Destructive actions confirm with the object name and the consequence.
- [ ] Buttons show a spinner while busy and cannot be double-submitted.

## Copy
- [ ] Short, concrete, the same word for the same object everywhere.
- [ ] No em/en dashes as separators, no emoji, no banned brand words, no lorem ipsum.
- [ ] Numbers formatted with `Intl.NumberFormat` in one locale; units do not wrap (`&nbsp;`).
- [ ] Times in Europe/Brussels with CET/CEST.

## Accessibility
- [ ] Tab through the whole screen: order makes sense, focus ring always visible, Esc closes overlays.
- [ ] Every input has a label; icon-only buttons have `aria-label`.
- [ ] Errors announced (`role="alert"`), toasts in an `aria-live` region.
- [ ] Targets at least 24×24 px. Zoom to 200% still works.

## Responsive and visual check
- [ ] Screenshot at 1440×900 and 390×844 and look at both.
- [ ] Sidebar collapses correctly; tables do not make the page scroll sideways.
- [ ] Compare with one existing screen of the same pattern in another Plainsight app: same spacing, same header, same table. If they differ, the shared component or theme gets fixed, not this screen.
