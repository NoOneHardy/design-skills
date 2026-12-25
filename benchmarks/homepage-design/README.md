# Benchmark: homepage-design

Shows whether `homepage-design` makes better Homepages than the Baseline. Run it when the skill changes significantly; [the foundation](../../docs/foundation.md#benchmark) has the general rules. All people, companies and places here are invented.

| Brief | Tests |
|---|---|
| A private Brief for a product of the maintainer, kept outside this repo | phone-first, New, no proof yet |
| `listening-tunnel` | phone-first, New, a place, in German |
| `boat-course`, with the site and `DESIGN.md` in its `material/` | desktop-first, a subpage in Extend |
| An unfamiliar Brief without images, written by a fresh session once the skill is finished | whether the skill has only learned the others |

While tuning, the private Brief alone is enough. All four run before the skill counts as finished.

## Run

Each Brief is a folder with `brief.md` and `material/`. The first three have three generated images in `material/images/`, labeled "AI-generated", and both sides get the same files. No session has an image generator. Both sides can use the web.

`run.sh` starts one side in an isolated session, as [../session.sh](../session.sh) describes. Fresh agents approve the Brief and make both choices on the skill's side.

```bash
export PLAYWRIGHT_DIR=<folder with node_modules/playwright>
export FRONTEND_DESIGN_DIR=<folder of the frontend-design plugin>
./run.sh skill listening-tunnel <new folder>/skill &
./run.sh baseline listening-tunnel <new folder>/baseline &
wait
../blind.sh <new folder>/compare <new folder>/key.txt <new folder>/skill/work/design.html <new folder>/baseline/work/design.html
```

If a session stops early, for example at a usage limit, run the same command with `CONTINUE=1` in front of it.

The user compares the files in `compare/` on a phone and a desktop width and says which they prefer and how clearly, before anyone opens the key. The skill's "Sample" tags are hidden in these files, because they would reveal the side. Wording such as "Sample visitor" stays and can still give a hint. A design made by the user is compared separately, since they would recognize it. For the same reason, a repeated comparison gets a new Baseline.

## Pass

- The user clearly prefers the skill's result on every Brief.
- A Detailed Review of the result finds no Blocking Failure.

Judge only the finished page, never how the session got there.

## Result, December 2026

| Brief | The user preferred |
|---|---|
| The private Brief, `listening-tunnel`, `boat-course` | the skill; `boat-course` only on its second run |
| Two unfamiliar Briefs | the Baseline, both times narrowly |

No Detailed Review of the skill's pages found a Blocking Failure.

**The first pass criterion isn't met.** The skill was tuned between these runs, so the three wins say less than the two losses. Fresh agents made both choices in every run, and style was a main reason for both losses.

The maintainer accepted the skill after a run by hand instead: a page for a real product, where they approved the Brief and made both choices. They preferred that page to the Baseline's, which they found overloaded with interaction. That was one page, not blind, and compared before its Detailed Review.

## Limits

- `homepage-design` must not contain anything taken from a result for these Briefs, since that would give away an answer.
- `boat-course/material/` contains Hanken Grotesk under the [SIL Open Font License](https://openfontlicense.org).
