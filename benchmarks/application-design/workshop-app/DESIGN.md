---
version: alpha
name: Velowerk Tannau
description: Workshop software for the staff of a bicycle repair shop
colors:
  primary: "#17494D"
  on-primary: "#FFFFFF"
  ink: "#1B2A2C"
  ink-quiet: "#566669"
  surface: "#FFFFFF"
  ground: "#E9EEED"
  line: "#C9D3D2"
  tag: "#F2C230"
  on-tag: "#1B2A2C"
  alarm: "#A92B1D"
typography:
  body:
    fontFamily: Barlow
    fontSize: 15px
    fontWeight: 400
    lineHeight: 1.35
  strong:
    fontFamily: Barlow
    fontSize: 15px
    fontWeight: 600
  title:
    fontFamily: Barlow
    fontSize: 22px
    fontWeight: 600
rounded:
  sm: 3px
spacing:
  sm: 8px
  md: 16px
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    rounded: "{rounded.sm}"
    height: 36px
  job-tag:
    backgroundColor: "{colors.tag}"
    textColor: "{colors.on-tag}"
    typography: "{typography.strong}"
---

## Overview

A tool for people with oily hands and little time. Calm, dense and plain; the only loud thing is the job tag.

## Colors

Petrol (`primary`) is for navigation and actions. Tag yellow marks a job number and nothing else. `alarm` marks what is due today, overdue or can't work, always together with words.

## Typography

Barlow in two weights. Numbers use tabular figures and align right in tables.

## Layout

Navigation on the left, at the bottom on a phone. Rows are about 48 px high on the desktop, with the bicycle in a second, quieter line. Details open in a panel on the right and leave the list visible.

## Shapes

Corners are nearly square. Surfaces are separated by lines, not shadows.

## Voice & Content Strategy

Short and factual, in sentence case. Write "Ready Tuesday", not "Estimated completion".

## Unique Idea

Every job carries the paper tag that hangs on the bicycle's handlebar: a yellow tag with a punched hole and the job number. The same tag appears wherever the job does.
