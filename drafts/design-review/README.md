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
- Public pages in production: LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1 at the 75th percentile, mobile and desktop separately.

**Limits.** Claude's review does not replace real users. It must not claim user testing.

## Benchmark starting point

A known-good screen and a copy with planted defects, for example a missing accessible name, a filter that is lost on return and a misleading visual priority. The reviewer must have the access needed to find each one.

## Open questions

1. What does it do without a Brief, for example on a live app? Suggestion: ask only for the audience and the main task.
2. Who starts the fresh agent? Suggestion: always `design-review` itself, so callers cannot forget.
3. Which browser tooling does it use, and what happens when none is available? Google Chrome is installed on the user's machine.
4. How does it handle live apps that need a login or contain real data? It must not change that data.
5. Does the second round recheck only the fixes or the whole design?
6. What exactly does the Light Review check, and what is its token limit?
7. Where does a standalone review's report go: the chat, a file or both?
8. Which screens become the first benchmark?

## Sources

- [Anthropic: generator and evaluator experiments](https://www.anthropic.com/research/harness-design-long-running-apps)
- [WCAG 2.2](https://www.w3.org/TR/WCAG22/)
- [Core Web Vitals](https://web.dev/articles/vitals)
- [Playwright visual comparisons](https://playwright.dev/docs/test-snapshots)
