# Design Skills

Agent skills for Claude Code that design homepages, applications and components as prototypes, and judge the results.

| Skill | Purpose | Status |
|---|---|---|
| `design-review` | A fresh reviewer judges a prototype, a live interface or a screenshot and reports defects with evidence | available |
| `homepage-design`, `application-design`, `creative-component` | Design a prototype | planned |

## Install

```
/plugin marketplace add NoOneHardy/design-skills
/plugin install design-skills@design-skills
```

## Use

Ask for it: `/design-skills:design-review path/to/page.html`. Name a depth if you want one: a Light Review checks several candidates for defects that rule them out, a Detailed Review examines one design in full. The skill only reports and never changes the design.

It drives a browser with [Playwright](https://playwright.dev) in a throwaway profile and asks before installing anything. Without a browser it reviews screenshots or source, and says what it couldn't check.

## License

MIT
