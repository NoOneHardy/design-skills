---
name: homepage-design
description: Designs one public page for a product, organization, person, event or place, on phone and desktop, first as three directions and then as three full pages to choose from. Use only when the user asks for this skill or for a homepage or landing page design, or another skill calls it.
---

# Homepage Design

A Homepage is one public page that makes someone understand and remember what it presents. Design it so that a stranger gets the offer within seconds and could still describe the page tomorrow.

Three factors decide:

- **Clarity**: what is offered, for whom, and what to do next.
- **Memorability**, which includes uniqueness: one idea only this product could have makes the promise stick.
- **Beauty**: the user judges it, without a score.

Clarity is a threshold. Once a visitor gets the offer, all remaining effort goes into the other two; most pages fail by being tidy and forgettable. If they conflict, clarity wins.

**Read [../../shared/creating-flow.md](../../shared/creating-flow.md) now.** This skill follows it and departs in three places:

- Its steps 3 and 4 happen twice, as the table shows.
- In the second stage, the three pages share the opening, the look and the Unique Idea.
- An Application's `DESIGN.md` binds the page only in its brand core (step 1 below).

| Order | New and Redesign | Extend |
|---|---|---|
| Brief, then Personal Taste | flow, steps 1 and 2 | the same |
| Research | yes | no |
| **Stage one**: three directions, the user chooses | yes | no, the look is settled |
| **Stage two**: three full pages, Light Review, the user chooses | yes | yes |
| `DESIGN.md`, states, Detailed Review, handover | flow, steps 5 to 7 | the same |

## Scope

One run designs **one page**. A subpage of a site is a Homepage of its own and gets its own run, normally in Extend. Where the page's links lead is outside the run.

Screens where someone gets a task done belong to `application-design`. If the request is for those, say so and hand over; if it is for both, that is two runs.

## Step 1: the Brief

The main task of a Homepage is to understand the offer, believe it and take the next step. Add to the Brief:

- **The promise**: what the visitor gets, in one sentence with nothing a competitor could sign.
- **The headline.** Offer three candidates that differ in voice, not only in words. The user picks or replaces, and that sets the voice of the page.
- **The call to action**, named by what happens when it is used.
- **One core message per section**, in one sentence each.
- **The biggest objection** a visitor has, and what answers it.
- **Proof that exists**: figures, quotes, customers, awards, material. Ask for it, and note what is missing.
- **The language**, one per run.

Take facts only from the project and the user. If the product doesn't exist yet or has no users, the page can't claim otherwise.

In a **Redesign**, first take an inventory of the existing page: claims, sections, links, legal pages, forms, languages. Facts, link targets, legal links and the logo stay by default; look, order and wording are open. Show the list so the user can mark what else must stay.

If the product has a `DESIGN.md` from its **Application**, a New or redesigned Homepage keeps the brand core: logo, main color, typeface and Unique Idea. Scale, layout, artwork and further colors are open, because a page that has to be noticed can be louder than a tool. The three directions then differ in how much of the page the main color covers, in the colors beside it, in how the typeface is set, and in the form the given idea takes.

At the same stop, show beside the Brief, as things of their own:

- the **Design Wishes**, and one question for pages or images the user likes, and what they like about them. No answer is fine.
- the **image plan**: which own material you will use, and which generator you recommend, with a maximum spend. In Extend, add the exact list of generated images and its cost, since no choice of direction follows. Read [images.md](images.md) for this now.

Done when the user has approved the Brief, the Design Wishes and the image plan.

## Research, after step 2

Look at **at most five sites**, once, mostly outside the product's own field. Galleries such as Awwwards, Siteinspire or Codrops are a place to find them. Take techniques, never a look, and let the pages you view stay out of your palette and layout.

Note one or two techniques per direction: what it would explain about *this* product, and when it would fail. A technique that explains nothing here is dropped.

Without web access, say so and go on. Done when each planned direction has its note.

## Stage one: three directions

A direction is a page from its **opening through its first proof section**, finished on phone and desktop, plus an outline of the rest in one line per section.

1. **Find the Unique Ideas** as described below and plan three directions. Write one sentence for each: its composition, how it tells the story, what the visitor does, its idea. If one sentence fits two of them, replace one.
2. **Settle the three looks**, as the flow's step 3 says, with [look.md](look.md) as this skill's own file.
3. **Build them** as `a.html`, `b.html` and `c.html` in a folder `directions/`, with the same words in all three, following "The page" below and [craft.md](craft.md). Read that file now.
4. **Do the craft pass** from craft.md on each, then use each at 360 and 1440 px, look at the widths between them as the flow's step 3 says, and fix what breaks. Then run the test of the swapped name: hide the logo and put a competitor's name in. If the page still fits, the idea isn't there yet.
5. **Run the first-glance test** on each opening.

A Light Review isn't needed here; it comes in stage two.

**Stop.** Open all three for the user and give for each: file path, its idea in a sentence, the outline of the rest, its **weakest point**, and what the first-glance test said. Add the exact list of generated images for stage two and its cost. The user can

- **pick one**, which approves that image list too unless they change it;
- **pick one and borrow** a named part from another: build it in, repeat the test if the opening changed, and show the result;
- **reject all three**: ask why and make three new ones. After a second rejection, the cause is in the Brief: go back to step 1.

Keep all three directions until a full page is chosen. Done when one direction is chosen, with any borrowed part in it.

### The first-glance test

Take one screenshot of the opening at 360 × 800 and one at 1440 × 900 px, both at rest. If something moves by itself in the opening or directly below it, add a third image: 12 frames of that movement at even intervals, in order, beginning with the very first one. Give them neutral file names in a new empty folder, and start a **new general-purpose agent** with only this prompt:

```
Look at these images once: a phone and a desktop view of the same page<, and the frames of its movement in order>: <paths>. Open nothing else.
Then answer from memory, in one sentence each:
1. What is offered?
2. For whom?
3. What would you do next on this page?
4. What sticks in your mind?
<5. What happens in the movement, and which frames look messy, unnatural or unclear?>
```

Answers 1 to 3 must match the Brief. If one doesn't, fix the opening and repeat with another new agent before the user sees it. If the third agent still misreads it, the idea works against the promise: replace the idea. Answer 4 tells you where the strength lies: if only the effect stuck, make it simpler or tie it closer to the promise; if only the offer stuck, make the idea bolder. Answer 5 must describe the event you meant. Look at every frame it names: rework the movement until no frame needs an excuse, and if that fails, use a simpler one.

Tell the user that this is one agent's impression, not user research. Done when every opening passes.

## Stage two: three full pages

Build three complete pages in the chosen direction, in a folder `pages/` beside `directions/`. The **opening, the look and the Unique Idea stay**. What differs is how the story is told: the order of sections, their layouts, how proof is shown, how the idea returns further down. Write one sentence for each first, as in stage one, and give all three the same words.

In Extend, all three wear the site's existing look and navigation. They also differ in their opening, so run the first-glance test on them here. If the site has a Unique Idea, all three keep it, and each finds a different way for it to carry this page's promise. Otherwise each has one of its own.

Most of the page is new in this stage, and it deserves the care of an opening. Plan every scene and every join as [craft.md](craft.md) describes; in Extend, read that file now and apply it within the site's look. Then do its **craft pass** along the whole page, use each page at both widths, look at those between, and run the test of the swapped name from stage one. Then follow the flow's step 3 for the **Light Review** and step 4 for the choice, with these differences:

- What the user, or whoever chooses for them, criticizes in the chosen page is a task even though the page won. Fix the cause before the Detailed Review; for a criticized movement or drawing that means redesigning it, not adjusting its speed or size.
- After a second rejection, go back to the **choice of direction**, and from there on with the direction the user picks. In Extend, go back to the Brief.
- Only the chosen page is copied into the project. Now delete the directions and the other pages.

## The page

### The Unique Idea

Look for **a truth about the product that can become a visual event**: something it does, changes, measures, is made of or stands for, that can be seen happening. Strike candidates that decorate without explaining.

The idea earns its place when the visitor understands the promise **through** it: they see, or better do, what the product does. It is loudest in the opening, and returns smaller where the story needs it: as a transition, a way of showing proof, a detail in the footer. One idea per page, and every scene lives in its world; what competes with it goes.

### The story

- **The opening** says the promise, shows the idea and offers the call to action, on the first screen of both devices. Its words are the headline, one short sentence and the call to action; everything else waits.
  - **A picture fills it, complete and inviting from the first frame.** A strong photo of the result does this as well as artwork; choose what makes a stranger feel good about the offer.
  - The event is seen **happening** early: something visibly changes in the first seconds, without being asked, and comes to rest in a picture that still tells it. If the opening is stronger as a still, the showpiece follows directly below it and already shows at the edge of the first screen.
- **Proof follows the promise directly.** The strongest proof is the product itself at work. If the opening has already let the visitor try it, that proof is given: the next section shows what it is worth to them.
- **The biggest objection gets its answer** before the page asks for the action again.
- **The call to action stays within reach.** On the phone, once the opening's has scrolled away, a slim one in the page's own style stays at the edge of the screen. It covers no content and leaves when the form or the last call to action appears.
- **The page ends with one clear next step**, and with what a visitor expects down there, such as contact and legal links.

Each section has one job and carries its core message. If a section could be removed without the visitor missing an answer, remove it, and let two messages share a section when one picture tells both.

### The composition

Compose each screenful the way you would a poster: one dominant element, a deliberate empty area, a clear order for the rest. Vary scale and density along the page, so that a dense piece of proof follows a quiet one, and let sections differ in how they are built. Use equal tiles only for things a visitor should compare.

**The phone gets its own composition**: its own crop, line breaks, type scale and rhythm, and its own form of the idea if the desktop's doesn't fit. Do not stack the desktop's columns and call it done.

What you would hand to any other product, such as a centered headline over a gradient, three cards with icons, or a row of big numbers, is where you start over.

### The words

Write the small texts yourself, in the voice the headline sets: concrete, short, in the visitor's words. Say what happens instead of praising it. Layouts must survive a translation that is 30 % longer.

### Technique and motion

Use anything a browser can do, WebGL and shaders included, as long as

- the offer is readable **at once**, before scripts and effects are ready;
- scrolling stays **native**;
- **reduced motion** gets a version designed for it, showing the same content and the idea in a still form;
- it runs smoothly on an ordinary phone.

A page has **at most one showpiece**, and it carries the Unique Idea. How much the other scenes move, and how, is in craft.md. Every movement has a trigger, a purpose and an end. What the visitor does by pointer also works by touch and keyboard, with visible focus and a name for every control. Artwork that tells something has a text that tells the same, and the headings alone give the story.

The page works like the real one: what is on it responds, and a form shows its result. A link that leaves the page opens a small note, marked as belonging to the Prototype, that names where it will lead.

### Samples

A page often needs a claim that doesn't exist yet. You may invent a quote, a figure, a customer or an award **only as a sample**:

- The wording admits it: "Sample company", "Sample amount", "Sample visitor". Never a real company or person.
- A small visible **"Sample"** tag sits on it, as real text.
- The element carries `data-sample` in the code, so nobody implementing the page takes it for real.
- It goes into the record.

The tags are on by default, and a control in the flow's switch outside the design hides them. Prefer a page that needs few samples: showing the product at work needs none.

## Step 5: Design Guidelines

Label each entry that is meant for Homepages only, in its text and by a `homepage-` prefix on its token, so that it changes no Application, now or later. Entries that belong to an existing Application stay as they are, in a Redesign too.

## Step 6: states and review

The states of a Homepage are few: before scripts have loaded, reduced motion, an image that fails to load, the results and errors of a form, the open menu on a phone. Build those that can occur. The switch shows the ones normal use can't reach.

The review reports clarity and memorability separately. If memorability fails, strengthen the idea; adding more effects doesn't help.

## Step 7: the record

Add to the record:

- **Replace before launch**: every sample, every generated or stand-in image, and the proof that would help the page most, strongest first.
- **Images**: subject, crop on each device, format, and what it has to show, precise enough to brief a photographer.
- **Links**: each one and where it should lead.
