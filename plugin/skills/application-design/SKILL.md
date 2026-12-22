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

They pull against each other. A stripped-down screen is usable and forgettable; one where everything is special has no contrast. Hold all three.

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
- it carries through the task: overview, detail, the moment something changes, the empty screen;
- swapping in another product's nouns would make it nonsense.

### Structure

Structure follows the operation at the heart of the task:

- **Comparing**: aligned rows with the compared values in columns
- **Inspecting one after another**: a list with the detail beside it
- **Choices that depend on each other**: a sequence
- **A real question about a trend**: a chart
- **Placing things in time or space**: the timeline, plan or map itself

Three different structures come from three answers to: what is the main object on the first screen, what is it ordered by, and where does the action happen? The same list in three skins is one structure.

**Density follows the pattern of use.** Frequent use with comparison gets dense, aligned rows. Occasional use gets more room and guidance.

**It looks like a tool.** The data and the next action are on the first screen, headings are sized to label the work instead of announcing it, and what is used together is reachable without scrolling through sections.

**Each main device gets its own layout.** On the phone, the main action lies within thumb reach and each row leads with what identifies and what decides. On the desktop, the added width shows more of what people compare, or detail beside the list.

### Contrast

Rank everything on the screen in three levels: what needs attention now, what the task works with, and what is only context. The current scope, the status, the exceptions and the next action stay visible; what explains them is one step away. Give the strongest color and weight to the first level alone, and few enough items that it stays an exception. Group with space and alignment first; add a line or a surface where [space alone isn't enough](https://www.nngroup.com/articles/visual-hierarchy-ux-definition/). Color always has a second signal beside it.

Every element supports a decision, and every fact appears once: a tile that repeats a count, or a date shown as badge and text and heading, goes.

Test: blur a screenshot until the text is unreadable. What stands out must be the answer to the first question in the Brief, going by the data and not by its place on the page.

### Appeal

Give it the finish of a product people like to open: a typeface with character that stays readable in small sizes and has figures that align, one family of icons, a palette with a reason in the subject, and motion that shows what a person's action changed. Choose each for this product and say why. A look you could hand to any other app, such as white rounded cards with one accent color, a cream page with serif headlines, or near-black with one neon tone, is where you start over.

### Behavior

Each Prototype works, for the whole task:

- **Finishing, correcting, resuming.** Reversible changes happen at once and [can be undone](https://www.nngroup.com/articles/ten-usability-heuristics/); a wrong entry can also be corrected later. Going into a detail and back, also with the browser's back button, keeps place, filters, sorting and input.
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
