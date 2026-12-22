# Design Skills

Agent skills for Claude Code that design homepages, applications and components as prototypes, and judge the results.

| Skill | Purpose | Status |
|---|---|---|
| `design-review` | A fresh reviewer judges a prototype, a live interface or a screenshot and reports defects with evidence | available |
| `application-design` | Designs one main task of an application, on phone and desktop, as three prototypes to choose from | available |
| `homepage-design`, `creative-component` | Design a prototype | planned |

## Install

```
/plugin marketplace add NoOneHardy/design-skills
/plugin install design-skills@design-skills
```

## Use

### application-design

Ask for it with the task you want designed: `/design-skills:application-design plan the week's deliveries`. You approve a brief, choose one of three working prototypes, and get it back reviewed and with all its states. How it should look can go into the same request.

A run leaves a brief, the prototype and a record in `docs/design/<name>/` of your project, and keeps the project's style in a `DESIGN.md`, entry by entry with your approval. It never changes production code. Delete the prototype once you have implemented it.

### design-review

Ask for it: `/design-skills:design-review path/to/page.html`. Name a depth if you want one: a Light Review checks several candidates for defects that rule them out, a Detailed Review examines one design in full. The skill only reports and never changes the design.

It drives a browser with [Playwright](https://playwright.dev) in a throwaway profile and asks before installing anything. Without a browser it reviews screenshots or source, and says what it couldn't check.

## License

MIT
