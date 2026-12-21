# Draft: design-review

Context for the session that creates this skill. Read [the foundation](../../docs/foundation.md) and [GLOSSARY.md](../../GLOSSARY.md) first. Delete this draft once the skill exists.

## Purpose

Judge a design against its Brief and report what is wrong, with evidence. The other three skills rely on it, and the user can run it alone.

## Decided

- It reviews Prototypes, live interfaces and screenshots.
- It only reports. The Creating Skill does the fixing.
- The review runs in a fresh agent without the designer's reasoning.
- Two depths: a Light Review of all candidates together, looking only for Blocking Failures, and a Detailed Review of one design.
- Checks are pass, fail or Unverified. A check that was not performed is never reported as passed.
- No beauty scores. Beauty and originality get a written opinion.

**Starting a review**

- `design-review` runs in the calling session and always starts the fresh reviewer itself, so callers cannot forget. It passes on only the Brief or Review Context, the design's location, the depth and any access notes.
- Without a Brief, it infers the audience and main task and asks the user to confirm or correct both in one message. The report states this Review Context as its basis.

**Access**

- Playwright with a clean, throwaway profile is the default. If it is missing, ask before installing anything.
- Without a browser, review screenshots or source, mark every check that needs interaction Unverified and say so at the top of the report.
- Live pages are in scope, but the reviewer never submits, saves or deletes anything on them.
- If a login is needed, the user either logs in themselves through Claude in Chrome or provides screenshots. Never ask for a password. Leave personal data out of the report.
- Prototypes always use fake data.

**Light Review.** One agent reviews all three Prototypes, with no opinion on beauty, no ranking and no token limit. It checks only for Blocking Failures:

1. The core task can be finished at one phone width and one desktop width.
2. Essential controls work by keyboard and have accessible names.
3. Input isn't lost during the task.
4. Values shown match the Brief.

**Second round.** A new agent reviews the whole design without seeing the old report, then gets the old findings and retests each one. The report marks findings as fixed, still open or new.

**Severity**

- Blocking: a Blocking Failure.
- Major: noticeably slows, misleads or excludes people.
- Minor: worth fixing but costs little if left.

Creating Skills fix Blocking and Major findings. They fix a Minor one when that is simple and otherwise list it for the user.

**Unverified blocking checks** don't reject a design but never count as cleared. The user sees them before choosing a Prototype.

**Personal Taste.** The reviewer does not read it, so its opinion stays independent.

**Report.** The three biggest issues come first, then the rest by severity. A standalone review reports in the chat, and in a file only if the user asks. When a Creating Skill calls it, the report goes back to that skill.

## Material from the notes

**Order of work.** First state what looks most important and what you would click. Then attempt the task. Separate what was observed from what was inferred.

**Each finding:** viewport, state, evidence, consequence for the user, smallest fix, how to retest. Rank the three biggest issues.

**Questions by type**

- Homepage: is the offer clear at once, and the next action? Is there a detail specific to this product? Swap in a competitor's name: if the page still fits perfectly, it is generic.
- Application: can someone spot the priority item, finish the task, recover from a mistake and return without losing their place?
- Component: how does it compare with the familiar control on common, precise and correction tasks?

**Technical checks**

- Widths such as 360, 768 and 1440 px, plus wherever the layout breaks.
- Keyboard order and visible focus, zoom, contrast, accessible names, reduced motion, touch targets (WCAG 2.2 AA: generally at least 24 × 24 CSS px, with exceptions).
- Visible stutter and layout jumps. No LCP, INP or CLS: those thresholds need data from real visitors.

**Limits.** Claude's review does not replace real users. It must not claim user testing.

## Benchmark screens

Two standalone HTML screens with invented data, stored in this repo:

- An inventory list with details, modeled on the Frigomon scenario in the `application-design` draft.
- A homepage for an invented company, similar in kind and ambition to <https://www.polpharmabiologics.com/> but not traceable to it: its own name, text, colors and visuals.

Each has a clean version, which the user approves before defects are planted, and a copy with about six planted defects of mixed severity, for example a missing accessible name, a filter that is lost on return or a misleading visual priority. Keep the answer key where the reviewer isn't given it. The reviewer must have the access needed to find each defect.

A Brief for the same invented company later serves the `homepage-design` Benchmark. That skill never sees the finished page.

The pass bar is in the foundation.

## Sources

- [Anthropic: generator and evaluator experiments](https://www.anthropic.com/research/harness-design-long-running-apps)
- [WCAG 2.2](https://www.w3.org/TR/WCAG22/)
- [Playwright visual comparisons](https://playwright.dev/docs/test-snapshots)
