# Writing `DESIGN.md`

`DESIGN.md` holds a project's Design Guidelines: the style its designs share, versioned with the project. It lies in the project's root and follows the open [DESIGN.md format](https://github.com/google-labs-code/design.md), so other tools can read it. That format is still in alpha; what you need of it is described here.

## What becomes an entry

Take entries from the chosen Prototype only, and only what the project's next design should repeat: the palette and what each color means, type, spacing, shapes, recurring components, wording, and the product's unique idea with where it applies. A choice that only makes sense on these screens stays out.

A Design Wish or a Personal Taste entry becomes a guideline only if the user approves it as one for this project.

- **No `DESIGN.md` yet**: propose the file.
- **Extend**: propose only what is new.
- **Redesign**: propose replacements for the entries the new look overturns.

**Stop.** Show the entries as a numbered list, in the wording to be written, so the user can approve or strike each one. Write the approved ones and leave the rest of an existing file unchanged. With nothing to propose, skip the question.

## Form

YAML front matter with the tokens, then Markdown sections that say why and when:

```markdown
---
version: alpha
name: <project>
colors:
  primary: "#1F3A5F"
  on-primary: "#FFFFFF"
typography:
  body:
    fontFamily: <family>
    fontSize: 1rem
    fontWeight: 400
    lineHeight: 1.5
rounded:
  sm: 4px
spacing:
  md: 16px
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    rounded: "{rounded.sm}"
---

## Overview

## Colors
```

- `name` is required, and `colors` needs a `primary`. Quote hex values and references. Sizes use `px`, `em` or `rem`.
- `motion` tokens have `duration`, `delay` (both in `ms`) and `timingFunction`.
- Components take `backgroundColor`, `textColor`, `typography`, `rounded`, `padding`, `size`, `height` and `width`. A variant is an entry of its own, such as `button-primary-hover`.
- Sections are second-level headings in this order, and any may be left out: Overview, Colors, Typography, Layout, Elevation & Depth, Shapes, Motion & Micro-interaction, Voice & Content Strategy, Components, Do's and Don'ts.
- The unique idea gets its own section, **Unique Idea**, at the end. The format keeps sections it doesn't know.
- Each heading and each top-level key occurs once; a duplicate makes the file invalid.

Done when the file contains every approved entry, no struck one, and each token matches the value used in the Prototype.
