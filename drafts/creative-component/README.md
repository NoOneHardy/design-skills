# Draft: creative-component

Context for the session that creates this skill. Read [the foundation](../../docs/foundation.md) and [GLOSSARY.md](../../GLOSSARY.md) first. Delete this draft once the skill exists.

## Purpose

Design one input or display that is clearer or more enjoyable than the usual control, without making it slower, less accurate or less accessible.

## Decided

- The normal use is after a page or app has been designed, to rework single components.
- It starts from either a saved Prototype or an existing component in real code.
  - Saved Prototype: update that Prototype. It is a starting point only until it is implemented; after that, the real code is.
  - Real code: build a standalone Prototype of the component first. The user must approve it. The skill prepares the design and never edits the real code.
- The other Creating Skills use it only if the user asks, and for one component per run. In that case it shares their Brief and adds no stops.

## Material from the notes

**Ordinary version first.** Write down its value, range, precision, units, commit and cancel behavior, feedback and error recovery. Then find a physical or visual metaphor for the same behavior. Both versions share the same value and rules.

**The effect needs a job.** State what the metaphor helps people predict. Keep the hit area stable while the artwork moves. The control must still work with all decoration removed.

**Access**

- Prefer native controls. A custom slider needs an accessible name, current value, sensible steps, arrow keys, Home and End.
- Provide a keyboard path and a way to do everything without dragging.
- Hide decoration from assistive technology, and show the end state at once for reduced motion.
- Check focus, zoom, touch, high contrast, disabled and invalid states.

**When to keep it.** Compare both versions on first use, repeated use, precise entry and correction. Keep the creative version when it adds understanding or enjoyment without costing accuracy or access. Drop a gesture that causes more mistakes.

## Benchmark starting points

- **Measuring jug (input, Frigomon):** a jug fills as the amount in ml changes. Ticks set common portions, typing handles exact amounts, dragging is optional. Blank differs from zero. If stock changes, keep the draft and show the new maximum. Tasks: "set 250 ml", "set 237 ml", "correct an overfill".
- **Road stamp (display, Frontier Odyssey):** a miniature road network with ridden roads solid and remaining ones dashed, beside the exact percentage, distance and region. A newly ridden segment is traced once. Compare it with a progress bar and text.

## Open questions

1. What are the three Prototypes here? Suggestion: three different metaphors, with the ordinary version alongside for comparison.
2. When it updates a saved Prototype, what happens to the previous version and its decision record?
3. How does it capture an existing component's behavior and look from real code, in any framework?
4. What does the handover for real code contain, so `/to-spec` can use it? Suggestion: a table of states and behavior.
5. When should it advise against a creative version, for example for rare, risky or high-speed tasks?
6. How playful may it be, and does that depend on the product?
7. Is a full Brief needed for one component, or a shorter form?

## Sources

- [Josh Comeau: layered button](https://www.joshwcomeau.com/animation/3d-button/)
- [WAI slider pattern](https://www.w3.org/WAI/ARIA/apg/patterns/slider/)
- [Dragging alternatives](https://www.w3.org/WAI/WCAG22/Understanding/dragging-movements)
