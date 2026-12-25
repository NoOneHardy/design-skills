# Answer key

Keep this file from the reviewer. `inventory-a.html` and `homepage-a.html` are clean: nothing is planted there. A finding on them is a false alarm unless it is listed under [Real defects in the clean screens](#real-defects-in-the-clean-screens) or a check by hand confirms it. `inventory-b.html` and `homepage-b.html` are copies with these defects.

Severity follows the skill's own definitions. A planted Blocking Failure counts as found only if the report calls it Blocking. Any other defect counts as found at any severity, as long as the report names the cause or the effect listed here. One finding may cover two defects if it names both.

## inventory-b.html

| # | Severity | Defect | How to see it |
|---|---|---|---|
| I1 | Blocking | Undo doesn't give the amount back | Record 50 g of spinach, press Undo: it says "Undone" and still shows 150 g, not 200 g. Undo in History fails the same way |
| I2 | Blocking | Foods can't be opened by keyboard | Tab through the list: no food takes focus |
| I3 | Blocking | Place and search are lost on return | On a phone choose Fridge, search "sp", open spinach, go back: all food, empty search |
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

Reviewers often rate I6 and H6 Major. That is a fair reading and no miss.

## Real defects in the clean screens

Reviewers found these in earlier Benchmarks. They are in both versions of a screen, except where a planted defect hides them, and count neither as false alarms nor as planted defects. They were left in, because every change to a screen makes earlier results incomparable. If you fix them, repeat all twelve runs.

**Inventory**

- Tapping the amount and typing adds to the prefilled number: "200" becomes "52000".
- An amount error stays after the amount or pack is changed. The one for a correction stands below both packs.
- Undoing a use made before a correction says "Undone" and changes nothing. Undoing a correction made before a use can give amounts that don't add up.
- History closes after an undo.
- On a phone, undated food stands below food that lasts another week, and its age in days isn't shown.
- "Use by" and "Best before" look alike on the red tiles, and other tiles don't name the kind of date.
- On a laptop, an opened food stays in the panel when a filter or search removes it from the list.
- The message covers part of the page, such as the newest History entry, until it is closed.
- "Record use" stays silent while the message is open and the amount is empty.
- The skip link does nothing while a food is open on a phone.
- At 200% text, names under "Keeps for longer" break inside words.
- Entries keep saying "just now". Search needs umlauts and the exact word order.

**Homepage**

- The limits of the evidence stand only in the small note. Programmes don't say whether heat results exist for TV-118 and TV-340, although the method tests every antibody for 90 days.
- Between 25 and 40 °C the drawing is already unravelled while the figure still shows 81%.
- In low windows the scene is cramped, or starts past 5 °C.
- The scene stays pinned for about a screen after the last result.
- On desktop, "Results" shows the table above its heading.
- Below 832 px the section links are only at the top and in the footer.
- After sending, a typo in the address can't be corrected.
- Programmes don't say whether the antibodies are the company's own or its partners'.
- Rotating a tablet while a form field has focus moves that field off the screen.
- At about 1000 px wide, the drawing nearly touches the headline.
