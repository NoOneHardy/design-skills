# Foundation

Decisions shared by all four skills, agreed with the user on 2026-12-21 and extended on 2026-12-22 and 2026-12-23. Terms in capitals are defined in [GLOSSARY.md](../GLOSSARY.md).

## Goal

Homepages that are beautiful, impressive and memorable. Applications that are usable, modern and purposeful. The user's bar for "1,000 times better than average":

- In a blind comparison on the same Brief, the user clearly prefers the result over the Baseline.
- The Baseline is Claude Code with Anthropic's `frontend-design` plugin. The result should also beat what the user can make in Claude Design; the user makes that comparison version by hand.
- There are no Blocking Failures.

## The skills

| Skill | Purpose | Build order |
|---|---|---|
| `design-review` | Judge a design and report | 1 |
| `application-design` | Design one main task of an Application with all its screens | 2 |
| `homepage-design` | Design a Homepage | 3 |
| `creative-component` | Design one component | 4 |

`design-review` comes first because the others need a way to tell good from bad. Homepage and Application are split by the visitor's purpose, not by technology. A request for both is two runs.

## Flow of a Creating Skill

The full text ships with the plugin in [creating-flow.md](../plugin/shared/creating-flow.md), one file that every Creating Skill reads. In short:

1. **Brief.** Claude fills in what it can from the project and asks only about gaps. Design Wishes are listed separately. **Stop: the user approves both.** Only then does Claude read Personal Taste, so that it can't leak into the Brief.
2. **Prototypes.** Claude builds three with a finished look that differ in structure, not just in color or type.
3. **Light Review** of all three. Claude fixes the Blocking Failures before showing them.
4. **Stop: the user chooses one**, may borrow a named part from another, or rejects all three. After a second rejection the run returns to the Brief.
5. **`DESIGN.md`.** Claude proposes entries from the chosen Prototype and writes those the user approves.
6. **Detailed Review** of the chosen one, once its remaining states are built. Claude fixes the findings once and retests them itself. Then the user reviews the result, with anything still open listed. Further reviews cost more time and tokens than their findings were worth.
7. **Handover.** The user judges the beauty and approves the result. Claude saves the record and may propose Personal Taste entries.

**Homepages are chosen in two stages.** Three directions show the opening through the first proof section, and the user chooses one; three full pages in that direction follow, and the user chooses again. Steps 2 and 4 therefore happen twice, and the Light Review runs only on the full pages. A second rejection returns to the Brief from the first stage and to the choice of direction from the second. Extend skips the first stage, because the look is settled.

**First-glance test, for Homepages.** A fresh agent sees only a phone and a desktop screenshot of an opening and, if it moves, the frames of its movement, without the Brief, and says what is offered, for whom, what to do next, what stuck and which frames look wrong. Claude fixes an opening that is misunderstood before the user sees it. The result is an approximation and is never reported as user research.

The same agent writes the Brief, builds and fixes. Only reviews and the first-glance test run in separate, fresh agents. A reviewer receives the Brief and the design, never the designer's reasoning.

## Rules

- **The Brief contains goals only**, no design choices, so it cannot steer the reviewer. Design Wishes are kept apart from it, and the reviewer never sees them.
- **Which rule wins:** the Brief, then Design Wishes, then `DESIGN.md`, then Personal Taste, and last the skills' own advice on color, type and look. Contrast, readability and a working task are never traded for any of them.
- **The mode says how much may change.** New leaves everything open, Extend keeps look and navigation, Redesign opens both except for what the Brief lists. An existing product gets Extend unless the user says otherwise.
- **Sample data is invented.** Only its structure comes from the project, never from databases, exports or logs.
- **Invented claims are marked.** On a Homepage, an invented quote, figure, customer or award is allowed only as a sample: worded as one, with a visible "Sample" tag, marked in the code and listed in the record under "Replace before launch". It never names a real company or person.
- **On a Homepage, clarity is a threshold.** Once the offer is understood, the effort goes into memorability, which includes uniqueness, and beauty. If they conflict, clarity wins.
- **Images:** the user's own material first, then artwork made in code, then photos with a free license, then generated images. Generated ones are stand-ins with "AI-generated" written in the image. The user approves the generator and a maximum spend at the Brief stop, and the exact list for the full pages together with the direction, or in Extend at the Brief stop.
- **A Homepage for a product with an Application keeps the brand core** from its `DESIGN.md`: logo, main color, typeface and Unique Idea. The rest is open.
- **Prototypes are standalone** and open in any browser. They may use whatever technology suits them, whatever the project uses.
- **Visuals matter more than code.** Clean code and coding standards do not count in a Prototype.
- **No skill edits production code.** Production work starts later, from `/to-spec` and `/implement`, which the user runs.
- **Skills are framework independent**, because the user works with several frameworks and the repo is meant to be published.
- **Beauty gets no score.** Checkable things are pass, fail or Unverified. Taste is described in words, and the user decides.

## What a run leaves behind

In the project, under `docs/design/<name>/`: the Brief, the chosen Prototype and a record with why it won, its states and controls, and what is still open. Delete the rejected Prototypes and keep no screenshots of them; the user expects those to cause confusion.

The Prototype stays only until it is implemented. Whoever implements it deletes it as the last step; the Brief and the record stay.

## Design Guidelines

A project's own style lives in a `DESIGN.md` in that project, versioned and shared with it. It follows the [open format from Google Labs](https://github.com/google-labs-code/design.md), which is still alpha, so the skills describe the parts they need and don't depend on its tool. Every entry needs the user's approval. An entry meant only for Homepages is labeled as such, so that it doesn't change the Application.

In a Detailed Review, the reviewer sees `DESIGN.md` only after its report is complete, and then checks only whether the design follows it. The guidelines never excuse a defect.

## Personal Taste

A private file outside this public repo, `~/.claude/design-taste.md`. Skills read it after the Brief is approved and skip it if it doesn't exist. Claude may propose exact entries at the end of a run and adds only those the user explicitly approves. Project-specific styles never go in, they belong in `DESIGN.md`; the approval exists to catch them.

## Starting a skill

The user wants to start these skills by hand and also have other skills call them, including a possible later skill that bundles all four. Claude Code cannot enforce that combination: `disable-model-invocation: true` also blocks calls through the Skill tool. So **leave the skills callable** and word each description so that it applies only when the user asks for the skill or another skill calls it. That wording is a request to Claude, not a guarantee.

## Benchmark

Run one when a skill changes significantly, not after every edit.

- **Creating Skills:** the same fixed Brief goes to the old version, the new version and the Baseline, each in a fresh session with the same model and materials. The user compares the results blind. Keep the change only if the new version wins. A fresh agent approves the fixed Brief and chooses the Prototype during these runs, for an Application by uniqueness, usability, contrast and its clarity and appeal at first glance, for a Homepage by clarity, memorability, beauty and first impression, because the user would recognize a result they had picked.
- **`design-review`:** give it screens with known, planted defects. Count missed defects and false alarms, and check that severe ones rank first. It passes when, over three fresh runs per screen:
  - every planted Blocking Failure is found in all three runs,
  - at least 80% of the other planted defects are found on average,
  - there is no false Blocking Failure and at most two other false alarms per clean screen. Check a finding outside the answer key by hand before counting it, since it may be a real defect.

Each skill's own session writes its test Briefs. Keep one unfamiliar Brief back to catch a skill that has only learned its test cases. Before a Baseline run, check that the `frontend-design` plugin is installed.

## Repo

One plugin with all four skills, public, MIT license.

## Source

The Alexandria idea "Better ways to design with Claude" (id `2314aeaa-cc67-4ef5-b321-1372957b3173`), readable through the Alexandria connector. Its notes were written by ChatGPT. The linked sources have not been checked; read them before relying on a claim. Where the notes and this file disagree, this file wins.
