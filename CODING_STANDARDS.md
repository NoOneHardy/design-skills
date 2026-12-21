# Coding Standards

`/code-review` checks changes against this file. The product here is mostly prose that agents execute, so a skill's instructions are held to the standard other repos apply to code.

This file holds judgement calls. If a tool can check a rule, add the check instead.

## Skills

- Write and review skills with the `writing-for-agents` skill.
- Every step ends on a condition the agent can check, so it can tell done from not done.
- A skill follows `docs/foundation.md`. A change that departs from it updates the foundation in the same change, after the user agrees.
- The description says that the skill applies when the user asks for it or another skill calls it (foundation, "Starting a skill").
- Instructions name outcomes, not a framework's way to reach them. A framework appears only as a labeled example.
- A rule that comes from one project or one person's taste stays out of the skill. Test: would it make two unrelated products look alike?
- A claim taken from a source links to it, and the source has been read.

## Shared material

- Each rule has one home. Terms live in `GLOSSARY.md`, shared decisions in `docs/foundation.md`, and everything else in the one skill that needs it.
- Installed skills can't rely on this repo's docs being present. Whatever a skill needs while it runs ships with the plugin.

## Prototypes

- A Prototype is judged by its visuals and interaction (foundation, "Rules"). Skip code smells and code style when reviewing one.
- Sample data is invented or clearly labeled as a sample.

## Scripts

- Add a script only for work that must come out the same every time. Leave judgement to the skill's instructions.
- A failing script exits non-zero and says what the agent can do next.
- A check that could not run reports Unverified, never a pass.

## Public repo

- Personal Taste entries, private data and paths from someone's machine stay out of skills, examples and benchmark material.
