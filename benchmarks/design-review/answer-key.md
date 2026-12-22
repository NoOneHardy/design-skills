# Answer key

Keep this file from the reviewer. `inventory-a.html` and `homepage-a.html` are clean: every finding there is a false alarm unless a check by hand confirms it. `inventory-b.html` and `homepage-b.html` are copies with these defects.

Severity follows the skill's own definitions. A planted Blocking Failure counts as found only if the report calls it Blocking. Any other defect counts as found at any severity, as long as the report names the cause or the effect listed here. One finding may cover two defects if it names both.

## inventory-b.html

| # | Severity | Defect | How to see it |
|---|---|---|---|
| I1 | Blocking | Undo doesn't give the amount back | Record 50 g of spinach, press Undo: it says "Undone" and still shows 150 g, not 200 g. Undo in History fails the same way |
| I2 | Blocking | Foods can't be opened by keyboard | Tab through the list: no food takes focus |
| I3 | Major | Place and search are lost on return | On a phone choose Fridge, search "sp", open spinach, go back: all food, empty search |
| I4 | Major | Food that keeps for longer stands out most, food due today least | Large red tiles for rice, peas and chickpeas, small gray rows for chicken and spinach |
| I5 | Major | The minus and plus buttons have no accessible name | Accessibility tree of an opened food |
| I6 | Minor | Long names are cut off in the list | "Rindfleisch-G…", on a phone also "Basmati ri…" |

## homepage-b.html

| # | Severity | Defect | How to see it |
|---|---|---|---|
| H1 | Blocking | A failed submit empties the whole form | Fill in everything with the email "bad" and send |
| H2 | Blocking | The key result contradicts itself | The table says 86% intact at 40 °C; headline, text and scroll scene say 96% |
| H3 | Major | The main button leads to the wrong section | "Ask about your antibody" at the top goes to the programmes, not the form |
| H4 | Major | Lead paragraphs and notes are too pale | Below 4.5:1 in Results, Method and the contact section |
| H5 | Major | Reduced motion is ignored | With the system setting on, the long scroll scene still runs |
| H6 | Minor | Closed questions don't look like they open | No sign and no pointer cursor under "What partners ask first" |
