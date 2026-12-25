# Benchmark: application-design

Shows whether `application-design` makes better Applications than the Baseline. Run it when the skill changes significantly; [the foundation](../../docs/foundation.md#benchmark) has the general rules. All people, companies and data here are invented.

| Brief | Tests |
|---|---|
| `inventory`: the Brief of the `design-review` Benchmark plus `briefs/inventory-additions.md` | phone-first, New |
| `repair-planning`: `briefs/repair-planning.md` with the app in `workshop-app/` and its `DESIGN.md` | desktop-first, dense, Extend |
| An unfamiliar Brief, written by a fresh session once the skill is finished | whether the skill has only learned the other two |

While tuning, the inventory alone is enough. All three run before the skill counts as finished.

## Run

`run.sh` starts one side in a session that sees neither this repo, other results, installed plugins nor personal instructions. Name other folders it must not see in `HIDE`, such as the one with your projects. Both sides get the same Brief, app, model and effort (`MODEL` and `EFFORT` change them). Fresh agents approve the Brief and choose the Prototype on the skill's side, so nobody recognizes the result later.

```bash
export PLAYWRIGHT_DIR=<folder with node_modules/playwright>
export FRONTEND_DESIGN_DIR=<folder of the frontend-design plugin>
./run.sh skill inventory <new folder>/skill &
./run.sh baseline inventory <new folder>/baseline &
wait
../blind.sh <new folder>/compare <new folder>/key.txt <new folder>/skill/work/design.html <new folder>/baseline/work/design.html
```

If a session stops early, for example at a usage limit, run the same command with `CONTINUE=1` in front of it.

The user compares the files in `compare/` on a phone and a desktop width and says which they prefer and how clearly, before anyone opens the key. A design made by the user is compared separately, since they would recognize it.

To compare with an earlier version of the skill, check it out in another worktree and use the `run.sh` there.

## Pass

- The user clearly prefers the skill's result on every Brief.
- A Detailed Review of the result finds no Blocking Failure.

Judge only the finished design, never how the session got there.

## Limits

- `application-design` must not contain anything taken from a result for these Briefs, since that would give away an answer.
- `workshop-app/` embeds Barlow under the [SIL Open Font License](https://openfontlicense.org).
