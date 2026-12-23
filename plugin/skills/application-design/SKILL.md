---
name: application-design
description: Designs one main task of an application, on phone and desktop, as three finished prototypes to choose from. Use only when the user asks for this skill or for an application design, or another skill calls it.
---

# Application Design

An Application is a set of screens where someone gets a task done. Design it so that they see what matters, decide, act and come back, on their first visit and on their hundredth.

Three factors decide, and the result must also be appealing:

- **Uniqueness**: an idea only this product could have, doing work in the task.
- **Usability**: the task is quick, safe to get wrong and easy to resume.
- **Contrast**: color and weight separate what matters now from what doesn't.

They pull against each other. A stripped-down screen is usable and forgettable; one where everything is special has no contrast. When they conflict, **overview wins**: someone who opens the screen grasps its order at a glance. [Appeal at first sight falls as visual complexity rises](https://kgajos.seas.harvard.edu/papers/reinecke13aesthetics.pdf), more than color can make up for.

**Read [../../shared/creating-flow.md](../../shared/creating-flow.md) now and follow it from its step 1 to its step 7.** The sections below add what is specific to Applications, under the step they belong to.

## Scope, before step 1

One run designs **one main task with every screen it needs**, phone apps included.

- Asked for a whole app: name its tasks, recommend the one that matters most, and let the user pick.
- Asked for a public page that presents a product: that is a Homepage and belongs to `homepage-design`. If that skill isn't installed, say so.

## Step 1: the Brief

Add to it:

- **Three questions** people need answered most often, in their words, ranked by how often they come up, how urgent they are and what a wrong answer costs.
- **Pattern of use**: how often the task is done, how many items it involves, and whether items are compared.

## Step 3: designing the Prototypes

Plan all three on paper before you build one.

### The unique idea

Start from what the product's data is in the real world: its material, how people hold, measure, sort or mark it, the tools and paper forms of the trade, the words used on site. The idea can lie in how something is shown, ordered, named, grouped or operated. Write down at least eight candidates, strike those another product in the field already uses or could take over unchanged, and give each Prototype a different one.

It earns its place when

- someone reads something from it faster or more surely than from text alone, with the exact value still at hand;
- it carries through the task, and is loud in one place only: where the decision or the change happens. Elsewhere it is a quiet echo or absent, because an idea drawn in full on every row turns into a pattern people have to look past;
- swapping in another product's nouns would make it nonsense.

**Put it beside the plain version.** Where the idea shows an amount, a share or a status, render the ordinary form too, such as a simple bar or the bare number, at real size and as often as it repeats on the screen. If the plain one is read as fast, use it there and let the idea work elsewhere in the task. One idea is enough for a design: everything around it stays calm and plain, and a part borrowed from another Prototype brings its function along, not a second drawing.

### Structure

Structure follows the operation at the heart of the task:

- **Comparing**: aligned rows with the compared values in columns
- **Inspecting one after another**: a list with the detail beside it
- **Choices that depend on each other**: a sequence
- **A real question about a trend**: a chart
- **Placing things in time or space**: the timeline, plan or map itself

Three different structures come from three answers to: what is the main object on the first screen, what is it ordered by, and where does the action happen? The same list in three skins is one structure.

**Overview comes first.** The first screen has one lead item, then a few clearly named groups, then calm, uniform rows. A row holds what identifies the item and what the decision needs, usually three or four facts in at most two lines; everything else waits until the item is opened. Count the facts and graphics on one row and justify each. If you can't, it goes.

**Density follows the pattern of use.** Frequent use with comparison gets dense, aligned rows. Occasional use gets more room and guidance.

**It looks like a tool.** The data and the next action are on the first screen, headings are sized to label the work instead of announcing it, and what is used together is reachable without scrolling through sections.

**Each device gets its own layout.** Design the main device named in the Brief first and give it the most care. The other one gets a sound layout for the whole task, not a stretched or squeezed copy. On the phone, the main action lies within thumb reach and each row leads with what identifies and what decides. On the desktop, the added width shows more of what people compare, or detail beside the list.

### Contrast

Rank everything on the screen in three levels: what needs attention now, what the task works with, and what is only context. The current scope, the status, the exceptions and the next action stay visible; what explains them is one step away. Give the strongest color and weight to the first level alone, and few enough items that it stays an exception. Group with space and alignment first; add a line or a surface where [space alone isn't enough](https://www.nngroup.com/articles/visual-hierarchy-ux-definition/). Stacked items of several lines are such a place: a subtle divider shows where one ends and the next begins. Color always has a second signal beside it.

Every element supports a decision, and every fact appears once: a tile that repeats a count, or a date shown as badge and text and heading, goes.

Test: blur a screenshot until the text is unreadable. What stands out must be the answer to the first question in the Brief, going by the data and not by its place on the page. The groups must still be recognizable as groups. Then show the sharp screenshot for a moment and name what you saw: if you list more than about five things, take something away.

### Appeal

Give it the finish of a product people like to open: a pairing of color and type chosen as [color-and-type.md](color-and-type.md) and the shared file it builds on describe, icons that earn their place, generous and regular spacing, and motion that shows what a person's action changed. Choose each for this product and say why. A look you could hand to any other app, such as white rounded cards with one accent color, a cream page with serif headlines, or near-black with one neon tone, is where you start over.

**Icons** come from one well-made set, in one size and line weight, matched to the weight of the text beside them. Use one where a picture is found faster than a word: a familiar action, a kind of thing, an exception. Three checks:

- **Recognized alone.** Cover the label: would someone new to the product still name it? If not, take a familiar one or use the word only.
- **Tells rows apart.** An icon that is the same on nearly every row says nothing there; keep it for the rows that differ.
- **Drawn to match.** Draw one yourself only if the set has none for something the product depends on. Give it the set's grid, line and corners, and look at it at its real size next to the others.

### Behavior

Each Prototype works, for the whole task:

- **Finishing, correcting, resuming.** Reversible changes happen at once and [can be undone](https://www.nngroup.com/articles/ten-usability-heuristics/); a wrong entry can also be corrected later. Going into a detail and back, also with the browser's back button, keeps place, filters, sorting and input.
- **No accidental commitment.** A button that finalizes something doesn't appear where the button that led to it was, and a double tap triggers one step only.
- **Agreement.** Totals, counts and status come from the same data as the rows, so they are right after every change.
- **Nothing to remember.** What someone needs for a decision is on the screen where they decide.
- **Keyboard and names.** Native controls where one exists, visible focus, a name for every control, changes announced.
- **Pending and failed.** An action that takes time shows that it is running; one that fails says so where it was started.
- **Sizes.** From 320 px up without sideways scrolling, except inside a table that needs it. Text at 200% loses nothing.

Try each with a goal that [doesn't hint at the way](https://www.gov.uk/service-manual/user-research/using-moderated-usability-testing), taken from the Brief: a situation and a wanted result, followed by a mistake to correct. Follow only what the screen tells you.

Step 3 is done when the flow's own condition is met and each Prototype passes the blur test, the swapped-nouns test and that trial at both widths.

## Step 6: the states

Go through this list and design each state that can occur in this task: first use, loading, empty, no results for a filter or search, partial failure, outdated data, a change by someone else, missing permission, very long text. Each one says what happened and offers the next step; a failed action keeps the input and can be retried.

Done when every state on the list is reachable, by use or by the switch, or listed as impossible here with the reason, for the record in step 7.
