# Draft: application-design

Context for the session that creates this skill. Read [the foundation](../../docs/foundation.md) and [GLOSSARY.md](../../GLOSSARY.md) first. Delete this draft once the skill exists.

## Purpose

Design Application screens that are usable, beautiful, modern and purposeful. People see what matters, decide what to do and finish everyday tasks, including on their hundredth visit.

## Decided

- It follows the shared flow: approved Brief, three Prototypes, Light Review, choice, Detailed Review.
- Prototypes are standalone. For an existing app, they copy its colors, fonts and navigation.
- It uses `creative-component` only if the user asks, and for one component per run.
- **Three factors decide: uniqueness, usability and contrast.** Contrast means color and weight separate relevant from less relevant information. The result must also be appealing, and icons help.
  - The user rejected a screen that worked but showed too much at once, with the same date as a banner, a heading, a label and a timeline. They also rejected the stripped-down version as boring. Simplicity serves the three factors and doesn't outrank them.
  - What worked: one idea only this product could have, carried through the screen. The inventory in `benchmarks/design-review/` draws each food as an icon that is filled to the amount left.
- It must look like a tool, not a landing page: no slogan-sized headline or hero area.
- Public pages that present the product belong to `homepage-design`.

## Material from the notes

**Start with questions.** Write the three questions people need answered most often, in their words. Rank them by frequency, urgency and cost of a mistake. Every visible element should support a decision; remove a summary tile that only repeats a count.

**Hierarchy.** Keep scope, status, exceptions and the next action visible, with supporting evidence one step away. Keep values that people compare together. Group with type, spacing and alignment before adding borders. Reserve strong contrast for actions and exceptions.

**Layout by operation**

- Comparing: aligned rows
- Repeated inspection: a list with detail
- Dependent choices: a sequence
- A real question about a trend: a chart

**States to show.** First use, loading, empty, no filter results, partial failure, stale data, missing permission, and a long German label.

**Return and recovery.** Keep filters, sorting and scroll position on return. Offer Undo for reversible changes. Show pending, failed and retry without losing input. Remove anything people must remember from another screen.

**Test tasks.** Describe a goal without naming controls, for example: "You're leaving tomorrow. Find what expires first and record using one portion. Now correct that change." Watch the first click, wrong turns, accuracy and return to the same place.

## Benchmark starting point: Frigomon inventory

Someone opens a shared kitchen inventory before dinner. What needs using soon? How much is left? Can I use it tonight?

- Data includes missing dates, two lots of the same food and an item changed by another household member.
- Unknown dates look different from safe ones, and color is never the only signal.
- On a phone, name, quantity and expiry come first.
- "Use one" updates the quantity and offers Undo. If someone else used the last one, explain it and offer a way forward.

The code is in `~/coding/frigomon`. Do not use Alexandria as a design reference: the user considers its design terrible and hardly usable.

## Open questions

1. The notes suggest gray prototypes until a structure is chosen; the foundation puts visuals first. Which wins at the choice stop?
2. How much may it change an app's existing look and navigation? Does it differ for a refresh, a redesign and a new app?
3. How large is one run: a screen, a task across several screens or a whole app?
4. How does it get realistic data without copying private data into a Prototype?
5. How does it balance beauty and density for expert users?
6. Which states must work in the Prototype, and which can only be shown?
7. Does it produce design tokens or a small design system that later runs reuse?
8. Are phone and desktop always both designed?

## Sources

- [NN/g visual hierarchy](https://www.nngroup.com/articles/visual-hierarchy-ux-definition/)
- [IBM Carbon data tables](https://carbondesignsystem.com/components/data-table/usage/)
- [GOV.UK moderated testing](https://www.gov.uk/service-manual/user-research/using-moderated-usability-testing)
