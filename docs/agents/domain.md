# Domain Docs

How the engineering skills should consume this repo's domain documentation when exploring it.

## Before exploring, read these

- **`GLOSSARY.md`**: the project's terms.
- **`docs/foundation.md`**: decisions shared by all four skills.
- **`drafts/<skill>/README.md`**: context and open questions for a skill that doesn't exist yet. Each draft is deleted once its skill exists.
- **`docs/adr/`**: ADRs that touch the area you're about to work in.

If any of these don't exist, **proceed silently**. Don't flag their absence; don't suggest creating them upfront. The `/domain-modeling` skill (reached via `/grill-with-docs` and `/improve-codebase-architecture`) creates the glossary and ADRs lazily when terms or decisions actually get resolved.

The Alexandria idea linked in the foundation is background only. Where it disagrees with the foundation, the foundation wins.

## Layout

Single-context: one `GLOSSARY.md` and one `docs/adr/`, both for the whole repo.

## Use the glossary's vocabulary

When your output names a domain concept (in an issue title, a skill, a proposal, a test name), use the term as defined in `GLOSSARY.md`. Don't drift to synonyms the glossary explicitly avoids.

If the concept you need isn't in the glossary yet, that's a signal: either you're inventing language the project doesn't use (reconsider) or there's a real gap (note it for `/domain-modeling`).

## Flag conflicts

If your output contradicts the foundation or an existing ADR, surface it explicitly rather than silently overriding:

> _Contradicts ADR-0007 (event-sourced orders), but worth reopening because…_
