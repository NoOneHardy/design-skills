# Flow of a Creating Skill

The order every Creating Skill works in. The skill that sent you here says what each step means for its kind of design; keep both in view. Where it departs from a step, it says so, and then the skill holds.

You write the Brief, build the Prototypes and fix them yourself. Reviews go through the `design-review` skill, which starts a fresh reviewer, because you know too much about the design to see its defects. Give it a copy in a new folder with nothing else in it, since a Brief draft, Design Wishes or an old record lying beside the design would tell the reviewer your reasons.

A run changes only its own files and the project's `DESIGN.md`. Production code stays as it is; implementing the design is separate work the user starts later.

`creative-component` is used only if the user asks for it, for one component per run. If it isn't installed, say so.

**Which rule wins**, strongest first: the Brief, the Design Wishes, the project's `DESIGN.md`, Personal Taste, and last the skills' own advice on color, type and look. Contrast, readability and a working task are never traded for any of them. In a Redesign, `DESIGN.md` describes the old look and doesn't restrict the new one.

## 1. Brief and Design Wishes

Fill in what the request and the project already answer: code, documents, `DESIGN.md`. Then ask the user about the gaps, all in one message.

The **Brief** holds goals and limits, because the reviewer judges against it and must not be steered:

- **Audience** and the situation they are in
- **Main task**, one per run
- **Questions** people need answered, in their words
- **Content**: the real wording and the sample data every Prototype will show
- **Mode**: *New* leaves everything open. *Extend* keeps the existing look and navigation. *Redesign* opens both, except for what the Brief says must stay. Something that already exists gets Extend unless the user says otherwise.
- **Main device**: `phone-first` or `desktop-first`. The main task works on both.
- **Limits**, including hard requirements the user phrased as a wish
- **Success**: how someone would notice that the design works

**Design Wishes** are everything the user said about how it should look, feel or differ between the Prototypes. Keep them in a list of their own, outside the Brief.

**Sample data is invented.** Take its structure from types, schemas and labels, and leave databases, exports and logs closed. Include the awkward cases that can occur: a missing value, a very long name (German ones are good at this), near-duplicates, very small and very large amounts, a change made by somebody else.

If `DESIGN.md` and the running product disagree on something this design needs, ask which one holds.

Keep the working files in a new temporary folder outside the project.

**Stop.** Show the Brief and the Design Wishes together, separately labeled. Done when the user has approved both.

## 2. Personal Taste

Now read `~/.claude/design-taste.md`, if it exists. It comes after the approval so that it can't leak into the Brief.

Done when you have read the file or know that there is none.

## 3. Three Prototypes

Build three with a finished look: the surface as well as the structure, since the user judges both.

- **Same content and data** in all three, so only the design differs.
- **A different structure and a Unique Idea of its own** in each: the one idea only this product could have, doing a job in the design. Write down at least eight candidates and strike those another product in the field already uses or could take over unchanged. Before building, write one sentence per Prototype that says how it is organized and what its idea is. If one sentence would describe two of them, replace one.
- **One HTML file each**, with scripts, styles, fonts and icons embedded, that works offline. Embed only fonts and icons whose license allows it. Name the files `a.html`, `b.html` and `c.html`.
- In New and Redesign, each also has **its own look**. Read [color-and-type.md](color-and-type.md) with the file your skill adds to it, and settle the three pairings of color and type on its specimen first. In Extend, all three wear the existing one, read from `DESIGN.md` or, without that file, from the code and design documents.

Use each one yourself before the review: do the main task at 360 and 1440 px, look at the screenshots, and rework what breaks, overlaps, is cut off or looks unfinished. Then put screenshots of the whole page at 320, 430, 500, 600, 768 and 1024 px side by side and do the same: layouts and drawings break most often just before the width where they change.

Then call `design-review` for a **Light Review** of all three together, with the Brief. Fix every Blocking Failure and repeat its retest steps.

Done when no Blocking Failure is left and you know which blocking checks are Unverified.

## 4. The user chooses

Open all three for the user and give, for each of A, B and C: its file path, one sentence on its structure, one on its weakest point, and any Unverified blocking check. **Stop.** The user can

- **pick one**;
- **pick one and borrow** a named part from another: build that part in before you go on, and show the result;
- **reject all three**: ask why, then repeat step 3 with three new directions. If they reject the second set too, the cause is in the Brief, so go back to step 1.

Done when one Prototype is chosen and any borrowed part is in it. Copy it to `docs/design/<name>/prototype.html` in the project, where `<name>` is the task in a few hyphenated words. A later run on the same task updates the same folder. Delete the rejected Prototypes.

## 5. Design Guidelines

Read [design-md.md](design-md.md) and follow it: it covers which parts of the chosen Prototype become entries in the project's `DESIGN.md`, and in what form. The user approves each entry.

Done when the approved entries are written, or there was nothing to propose.

## 6. Complete and review

1. Build the states that the chosen Prototype doesn't show yet. Those that normal use can't reach get a **switch outside the design**: a small, closed control at the edge of the page, labeled as belonging to the Prototype, covering nothing.
2. Call `design-review` for a **Detailed Review** with the Brief. If `DESIGN.md` describes this design, name that file too, so that the reviewer checks conformity once its report is complete.
3. Fix Blocking and Major findings, and Minor ones where that is simple. Fix by changing or removing something before you add something, and look at the whole screen afterwards: several small additions can bury a clear design.
4. Check the fixes yourself: repeat the retest steps of each fixed finding, then do the main task once more at 360 and 1440 px and look at the widths between them again, in case a fix broke something else. A Blocking finding is fixed only when its retest passes: keep working on that one, if needed by replacing the part that causes it. If it still fails, the design isn't finished, and that is the first thing you tell the user in step 7.

There is one review and one round of fixes; the user judges the result next. Another review happens only if they ask for it.

Where the design departs from `DESIGN.md`, correct the design, or note the departure as a change to propose in step 7.

Done when every Blocking and Major finding passes its retest or is noted as open.

## 7. Handover

Write the approved Brief to `docs/design/<name>/brief.md` and the record to `record.md` beside it. The record comes last, because it holds the reasoning a reviewer must not find. It contains:

- **Why this one won**, in the user's words where possible, and any borrowed part with its origin
- **States and controls**, a table: each state, when it occurs and what it shows; each control, what it does, and what happens when that fails or is undone
- **Open findings**: everything from the review that wasn't fixed, including Unverified checks
- **For the implementer**: "This Prototype shows look and behavior; its code is throwaway. Delete `prototype.html` as the last step of the implementation, and keep the Brief and this record."

An older record in the folder is history. The running product and `DESIGN.md` are what count.

Then **stop** and show the user the finished Prototype, what the review found and you fixed, in a few lines, everything still open, and, if there are any, changed `DESIGN.md` entries to approve. The user judges its beauty; if they want changes, make them and update the record.

You may also propose entries for Personal Taste: things the user liked or rejected that hold for any project, in the exact wording to be added. Add only what they approve.

Done when the user accepts the result and Brief, Prototype and record are in the project. Delete the temporary folder. Implementation starts from these files, for example with `/to-spec`.
