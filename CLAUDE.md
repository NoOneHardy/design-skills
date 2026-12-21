# Design Skills

Four agent skills for designing homepages, applications and components, and for reviewing the results. Read `docs/foundation.md` before working on any of them.

Read `CODING_STANDARDS.md` before writing or reviewing a skill, a script or a doc in this repo.

## Workflow

Before starting an implementation, read `docs/agents/workflow.md` and follow it through to the cleanup after the merge. In short:

- Work on a new branch in a new worktree, named `<type>/<issue number>-<few word description>`. The type is `feature`, `bug` or `task` and matches the GitHub issue type.
- Commit with the `commit` skill, rebase onto `develop` before every push, and open the PR against `develop`.
- Merge only when the user explicitly approves that PR.
- After the merge, remove the worktree and the local and remote branch, update `develop` in the main worktree, and make sure the issue is closed.

## Agent skills

### Issue tracker

Issues and specs live in GitHub Issues, managed with `gh`. See `docs/agents/issue-tracker.md`.

### Triage labels

The five default triage labels, unchanged. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md`, `docs/foundation.md` and `docs/adr/`. See `docs/agents/domain.md`.
