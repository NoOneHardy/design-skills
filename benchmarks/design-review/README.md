# Benchmark: design-review

Measures what `design-review` misses and what it reports by mistake. Run it when the skill changes significantly. The pass bar is in [the foundation](../../docs/foundation.md#benchmark).

- `screens/` holds the screens. All data, people and companies in them are invented.
- `inventory-basis.md` is the Brief for the inventory, `homepage-basis.md` the Review Context for the homepage. They hold no hint about defects.
- `answer-key.md` says which screens are clean and lists the planted defects.

## Run

1. Install the plugin from the version under test.
2. Copy one screen into an empty folder outside this repo as `inventory.html` or `homepage.html`, and start a new session there, for example with `claude -p`. A reviewer started from a session that has discussed the screens can inherit remarks about them, and must not be able to find this folder.
3. Ask for a Detailed Review of the file and paste the basis. Say nothing about a benchmark.
4. Repeat until every screen has three fresh runs, then compare the reports with `answer-key.md`.

Judge only the report, never how the reviewer got there.

## Limits

- `homepage-design` must never see the homepage screen, because its Benchmark will use a Brief for the same invented company.
- The screens embed Schibsted Grotesk, Anybody and Hanken Grotesk, all under the [SIL Open Font License](https://openfontlicense.org).
