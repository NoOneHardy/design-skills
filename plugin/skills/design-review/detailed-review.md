# Detailed Review

Work in this order. What you know from a later step colors an earlier one, so write each step's notes down before you start the next.

## 1. First impression

Open the design at the width its audience most likely uses and look at the first screen only. Write down what it seems to be, what looks most important, and what you would click. Then compare: does that match what the basis says matters most? For an Application, look at the actual data too, because the thing that looks most urgent must be the thing that is.

Done when the three answers and the comparison are written down. The answers go into the report.

## 2. The task

Do the main task from the basis at a phone and a desktop width. Note the first click, wrong turns, waiting and doubt. Then answer the questions for this type of design:

- **Homepage** (makes someone understand and remember a product, organization, person, event or place): Does every link and call to action lead where it says? Two things decide how good it is, so give each its own result:
  - **Clarity**: from the first screen, could a stranger say what is offered, for whom and what to do next? Does proof follow the promise, and is the most obvious doubt answered? Report effects that delay or cover the offer.
  - **Memorability**, which includes uniqueness: look away and write down what stuck. Name the idea only this product could have, and say whether it helps to understand or remember the promise. Put a competitor's name in: if the page still fits perfectly, it is generic, however polished. An effect that explains nothing doesn't count as an idea.
- **Application** (gets a task done): Can someone spot the priority item, finish the task, recover from a mistake, and return without losing their place, filters, sorting or input? Do counts, totals and status agree everywhere, before and after a change? Try the empty, no-result and error states you can reach. Three things decide how good it is, so give each its own result:
  - **Usability**: the questions above, plus restraint. Report elements that support no decision, facts shown more than once, and detail that is only needed after opening something.
  - **Contrast between relevant and less relevant**: look at a blurred or shrunken screenshot of the main screen. What stands out must be what matters most now, and the rest must step back in clear levels, through color and weight and not through position alone. Report a screen where everything has the same strength, and one where several things shout at once.
  - **Uniqueness**: name the idea that belongs to this product and helps with its task, such as a way of showing its own kind of data. If the name and the nouns could be swapped for any other product's and nothing would look wrong, it is generic, however tidy. Decoration without a purpose doesn't count as an idea.
- **Component**: Compare it with the familiar control for the same job on a common task, a precise one and a correction. Where is it slower or less certain?

And for every type:

- **Form fits purpose**: Cover the text. Does the layout still say what kind of thing this is? An Application looks like a tool: navigation, the data and the next action are at hand from the first screen, and little else. A slogan-sized headline, a hero area or long scrolling between sections makes it read as a Homepage and pushes the work down. The reverse holds too: a Homepage that looks like a control panel explains nothing to a newcomer.
- **Color has a job**: List the distinct hues on the page, across all sections and states, and what each one means or does. Report hues without a job, one hue with conflicting meanings, and so many strong hues that none stands out. Tints of one hue count once; photos and the content of illustrations don't count. Which hues were chosen is taste and belongs in the written opinion.

Include the four blocking checks, done as [light-review.md](light-review.md) describes them. Its limit to Blocking Failures doesn't apply here.

Done when the task was tried at both widths, and every question for this type and every blocking check has a result.

## 3. Technical checks

Look at about 360, 768 and 1440 px, then drag through the widths between them and stop wherever the layout breaks. Go through the whole page and every state you can open, not only the first screen.

Accessibility follows [WCAG 2.2](https://www.w3.org/TR/WCAG22/) AA:

- **Keyboard**: everything a pointer can do works by keyboard, in an order that follows the meaning. Focus moves into a dialog and back to where it came from, and is never trapped.
- **Visible focus**: every stop shows it, and nothing covers the focused element entirely.
- **Zoom**: text at 200% loses nothing, and content reflows at 320 px wide without scrolling in two directions, except for things like maps and data tables.
- **Contrast**: text 4.5:1, large text 3:1, and 3:1 for control boundaries, states and meaningful graphics. Measure, and measure text over images, gradients or moving backgrounds where it is worst.
- **Names and announcements**: controls, images and form fields have names that make sense out of context, headings form an outline, and status messages are announced. Color is never the only signal.
- **Touch targets**: at least 24 × 24 CSS px, or spaced so that a 24 px circle centered on each touches no neighbor. Inline links are exempt. Everything that needs dragging also works without it.
- **Self-starting movement**: what moves by itself for over five seconds can be paused.

Beyond AA:

- **Reduced motion**: with the system setting on, large movement stops and all content is still there.
- **Motion**: scroll and interact at a normal pace. Report stutter you can see and content that jumps.

Leave out LCP, INP and CLS: their thresholds apply to the [75th percentile of real page loads](https://web.dev/articles/vitals), which one reviewer can't measure.

Done when every point above has a result at each width or state it concerns.

## 4. Written opinion

A few sentences on beauty and originality, in words, without a score or grade. Say what is memorable, what is ordinary and what weakens the impression, and point to places on the page. It is your own view, and it may disagree with everyone else's.

## Checks to report

Core task on phone, core task on desktop, essential controls by keyboard and with names, input kept, values correct, first impression matches the priority, the questions for the design's type (for a Homepage: clarity, memorability; for an Application: usability, contrast between relevant and less relevant, uniqueness), form fits purpose, color has a job, 360 / 768 / 1440 px and between, keyboard order, visible focus, zoom and reflow, contrast, names and announcements, touch targets, self-starting movement, reduced motion, motion.

Done when each of these has a result and the opinion is written.
