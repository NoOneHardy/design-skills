---
name: design-review
description: Design review of a prototype, live interface or screenshot by a fresh, independent reviewer that reports defects with evidence. Use only when the user asks for a design review or another skill calls this one.
---

# Design Review

You are the **calling session**. You settle what the design is judged against and how it can be reached, hand it to a fresh reviewer, and pass the report on. The reviewer does the judging, because whoever built or discussed a design knows its reasons and can't see it as a stranger does.

A Design Review only reports. The reviewed design stays as it is, in this session too, until whoever asked for the review decides on fixes.

## 1. Settle the depth

- **Light Review**: all candidate Prototypes together, looking only for Blocking Failures, before the user chooses one.
- **Detailed Review**: one design in full.

Use the depth the caller names. Otherwise several candidates get one Light Review and a single design gets a Detailed Review. Several designs that each need a Detailed Review get a reviewer each.

Done when every design has a depth.

## 2. Settle the basis

The basis is what the design is judged against.

- **A Brief exists** (the approved goals: audience, task, real content, limits, how success is judged): use it word for word. If it contains design choices or reasons for them, leave those out.
- **No Brief**: look at the design, infer the audience and the main task, and send the user both in one message to confirm or correct. The confirmed pair is the **Review Context**. If the request already states both, that counts as confirmed.

Done when you hold a Brief or a Review Context the user has confirmed.

## 3. Settle the access

Find the first of these that works, and prove it by opening the design with it:

1. **Playwright with a throwaway profile**, the default. Look for it in the project, globally and as an MCP server; an MCP server counts only if it runs isolated from the user's own profile. An installed Chrome or Edge can serve as its browser. If Playwright is missing, ask before installing it, and offer a temporary folder outside the project as the place.

   If the design animates or draws on a canvas, let the browser use the graphics card: headless browsers often draw in software, which makes every check slow and movement jerky. With Playwright's full Chromium, for example: `chromium.launch({channel: 'chromium', args: ['--enable-gpu', '--ignore-gpu-blocklist', '--use-angle=vulkan', '--enable-features=Vulkan']})`, or `--use-angle=metal` on a Mac and `--use-angle=d3d11` on Windows. The WebGL renderer's name shows whether it worked; "SwiftShader" and "llvmpipe" mean software. Put the options that worked into `Access`, and add "draws in software, smoothness can't be judged" if none did.
2. **Claude in Chrome**, when the user chooses it or the design is behind a login. The user logs in themselves in a tab, then tells you it is ready. If they'd rather not, ask for screenshots. Passwords stay with the user: decline one that is offered.
3. **Screenshots or source**, when no browser is available or the user declines the install. Every check that needs interaction will be Unverified.

Then sort the design into one kind:

- **Prototype**: a throwaway file with fake data. The reviewer may use everything in it.
- **Live interface**: anything else that runs, including a local development server. The reviewer may navigate, filter and open forms, and stops before anything that submits, saves or deletes.

Done when you have seen the design through the chosen access and know its kind.

## 4. Start the reviewer

Start a **new general-purpose agent**. A fork won't do: it inherits this conversation, and with it the designer's reasoning. Its whole prompt is this template, filled in:

```
Review a design. First read <absolute path of this skill's folder>/reviewer.md and follow it. Your final message is the report.

Depth: <Light Review | Detailed Review>
Location: <path, URL or screenshot files; for a Light Review, one per candidate, labeled>
Kind: <Prototype | Live interface | Screenshots | Source>
Access: <the tool, how to load it, the browser that worked, tab if any; or "no browser">

<Brief | Review Context>:
<text>
```

The template is complete. Your opinion of the design, its history, earlier reviews and known problems stay with you, because each of them tells the reviewer where to look.

Done when the reviewer has returned a report that names its basis and gives a result for every check. Ask the same reviewer to complete a report that doesn't.

## 5. A repeated review, after fixes

Only when whoever asked wants a fixed design reviewed again.

1. Run step 4 again with a new agent and the unchanged template. It reviews the whole design and doesn't know that an earlier review exists.
2. Once its report is back, send the same agent the old findings: "Here are findings from an earlier review. Retest each one, then return your report again. Mark every finding *fixed*, *still open* or *new*." If the agent can't be continued, give a new one the template plus both reports and the same request.

Done when every old finding is marked fixed or still open, and every other finding new.

## 6. Design Guidelines, after the report

Do this only in a Detailed Review, and only if whoever asked for it named the project's `DESIGN.md`. In a repeated review it comes after the old findings are retested. The order matters: a reviewer who knows the guidelines earlier reads defects as intentions.

Send the same agent: "Your report is complete and stays as it is. Now read <absolute path of DESIGN.md> and check one thing: does the design follow it? Return only a part titled *Design Guidelines* that lists each guideline that applies as followed, not followed or Unverified, with where and what you observed for the last two." If the agent can't be continued, give a new one the template, the finished report and the same request.

Add the answer to the end of the report as its own part. It removes and softens no finding: a defect the guidelines ask for is still a defect.

Done when every guideline that applies to this design has a result.

## 7. Pass the report on

- **The user asked for the review**: give the report in the chat, complete and in its own order. Write it to a file only if they ask.
- **A skill called it**: return the report to that skill, which decides on the fixes. The usual rule is to fix Blocking and Major findings, fix a Minor one when that is simple, and list the rest for the user.

An Unverified blocking check doesn't reject a design, and it isn't cleared either. Name these checks to the user before they choose a Prototype.

If you disagree with a finding, pass it on unchanged and add your view, marked as yours.

Done when whoever asked has the complete report and knows which blocking checks are Unverified.
