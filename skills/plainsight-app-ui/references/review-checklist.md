# Review checklist

Run before handing over any UI change. Fix every "no". Report what you could not fix and why.

## Structure
- [ ] The screen follows one pattern from patterns.md.
- [ ] One primary button on the view. Its label is verb + object.
- [ ] The line under the page title says something specific (count, status, what changed).
- [ ] Content left-aligned on one edge; widths match DESIGN.md (forms 560, dialogs 420/560).

## Shell
- [ ] White 248 px sidebar on every page except sign-in: blue logo with the app name under it, navigation, blue triangle pair, user block, language switch (if any), sign-out. The pair may be missing only while the sidebar is collapsed to icons or has less than 131 px free.
- [ ] Cream canvas: `getComputedStyle(document.body).backgroundColor` gives `rgb(252, 248, 243)` (in a client theme: the client's `--canvas`) and no white wrapper covers it (setup.md, "Check the canvas"). Cards, tables, forms, dialogs, popovers, inputs, top bar and sidebar are white.
- [ ] The blue welcome band is on the start page and sign-in only. White title, white triangle pair, white focus ring. In a client theme every band pairing reaches 4.5:1.
- [ ] Client-branded app only: the client's logo in the sidebar, the top bar and on the sign-in band; no Plainsight logo and no triangles on any screen, also not recoloured or replaced by a client shape. Read the logo and triangle checks here as for apps under the Plainsight name.
- [ ] Start page: every tile has a destination or the "No link yet" badge, a real tool logo or one outline icon, and one concrete line.

## Components and tokens
- [ ] Every control comes from `components/ui` (shadcn, Plainsight theme). No hand-rolled buttons, inputs, dialogs or menus.
- [ ] No hex values, arbitrary Tailwind values or inline colour/spacing styles in the diff. Search the diff for `#`, `[`, `style=`.
- [ ] No `shadow-*`, `rounded-full` (except avatars), `rounded-xl`/`2xl`, `bg-gradient-*`, `blur`, `backdrop-blur`.
- [ ] Icons are Tabler outline, one size per context, none decorative.
- [ ] Inter, weights 400, 500 and 600 only, no italics, no uppercase buttons. Numbers use `tabular-nums`, names do not.
- [ ] One density per page. Work: 13 px body, 30 px controls, 32 px table rows. Reading: 15 px body, 20 px section titles, 32 px page title.
- [ ] Tables: sortable columns sort from the header label with `aria-sort`; categorical columns filter from the header funnel; active filters appear as chips; a no-match row offers Clear filters.
- [ ] Sort and filter state is in the URL query.

## Colour
- [ ] Page, section, card and dialog titles and tile names are blue (the title on the band is white); body text is near-black. No blue fills outside the band, the primary button and small selected or identity marks.
- [ ] At most one orange touch per view: an attention dot, a chart highlight or the greeting on the band (16 px or larger, weight 600). No orange button bars, headers, section fills, body-size text on white or cream, or decoration. No red, green or yellow.
- [ ] Charts use the brand palette in order, axes blue 55%, gridlines blue 18%, source line bottom-left.
- [ ] Logo and triangles loaded from the brand kit URLs, one logo per view. The blue pair is at the sidebar foot on every page with a sidebar, the white pair on the band, and the blue pair top-right on first-use empty, onboarding, error and about screens. No triangles inside tables, cards, charts, forms or dialogs.
- [ ] Inputs use `border-input` (3.2:1); hairlines use `border-border`.
- [ ] Status is written as a word. Attention text is blue or near-black. The 6 px dot may be orange if the view has no other orange touch. Use blue for further attention dots.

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
- [ ] Tab through the whole screen: order makes sense, focus ring always visible (white on the band), no stop on something hidden or covered, Esc closes overlays and returns focus.
- [ ] Every input has a label; icon-only buttons have `aria-label`.
- [ ] Errors announced (`role="alert"`), toasts in an `aria-live` region.
- [ ] Targets at least 24×24 px. Zoom to 200% still works.

## Responsive and visual check
- [ ] Screenshot at 1440×900 and 390×844 and look at both. Open the menu at 768 and 390 px.
- [ ] Sidebar collapses correctly and the top bar then shows the logo; opened over the page it closes with its button, a tap outside and Esc; tables do not make the page scroll sideways.
- [ ] Compare with one existing screen of the same pattern in another Plainsight app: same spacing, same header, same table. If they differ, the shared component or theme gets fixed, not this screen.
