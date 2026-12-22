# Color and type

Color and type are one decision: together they set the mood before anyone reads a word. Make it on a specimen, with your eyes, before you build a Prototype. In Extend the pairing exists already; use this file only for what is missing.

## 1. Name the mood

Say in two or three adjectives how using this product should feel, given who uses it, where and how often. Color and type must both fit these words. [Temperature is a good link](https://webflow.com/blog/color-and-typography-pairings) between them: warm palettes sit well with rounder, friendlier letters, cool ones with cleaner, more geometric ones. Break that on purpose or not at all.

## 2. Give each color a role

- **Neutrals** carry the screen: backgrounds, surfaces, lines, text. Give them a trace of the main hue so everything looks related, and make the darkest a very dark neutral instead of pure black.
- **One main hue**, in a range of lightness steps from a faint tint to a deep shade. Use the steps before you reach for another hue.
- **One accent** for the single most important thing on a screen. It works because it is rare.
- **Status colors**, only those the task needs, tuned to the palette: the same temperature and a similar strength, so that a warning belongs to the family and still stands out.

**Balance** by visual weight, roughly 60 % quiet neutral, 30 % supporting tones, 10 % accent. A large area gets a quiet color and a strong color gets a small area. Where two strong colors touch, take strength out of one of them. A dark, saturated block weighs more than its size, so a screen holds one at most, and only if it carries the most important content.

Choose steps by perceived lightness, for example in OKLCH, and lower the chroma toward white and black, where strong color looks harsh.

## 3. Choose the type

- **One family** in a few weights is enough for a tool. A second needs a role of its own, such as headings only, and must be clearly different from the first.
- Pick it for its small sizes: open shapes, clear 1, l and I, figures that align in columns. Look at the letters of the languages in the Brief, such as ä, ö, ü and ß.
- **Regular width.** [Condensed letters are read more slowly](https://www.nngroup.com/articles/glanceable-fonts/) at a glance. Keep them for places where width is truly short.
- **Four or five styles** for the whole design, each with a job: screen title, group heading, main text, supporting text, and a figure style if figures matter. Neighboring sizes differ enough to be told apart.
- **Two weights** do most of the work: regular for reading, semibold for what someone scans for. If most of a screen is bold, nothing is. Heavier weights belong to large sizes only.
- Main text around 16 px on a phone, 14 to 16 px in dense desktop tables. Line height about 1.4 to 1.5 for text and 1.1 to 1.25 for headings.

## 4. Compare on a specimen

Render one page with a real excerpt of the main screen: a title, the most important item, three ordinary rows, one status, one button. Show it in **at least three different pairings of palette and type** side by side, at the size of the main device, and look at the screenshot.

Judge them against the mood words. Does it look calm at arm's length? Do the colors look like one family? Is there one clear focus? Would you know the product from the pairing? Improve the best one and look again. For three Prototypes with their own looks, the specimen yields three pairings that differ in hue, temperature and letterforms.

Then measure text and control contrast ([WCAG 2.2](https://www.w3.org/TR/WCAG22/) AA) and correct the lightness, not the hue.

Done when each look has mood words, a role for every color, its list of type styles, and a screenshot of the specimen you compared it on.
