---
name: dude-commits
description: Commit message, changelog and versioning conventions used in Dude's repositories. Use when committing, writing a CHANGELOG.md entry, cutting a release or tagging a version in a Dude repo.
---

# Dude commits

## Commit messages

- One line, under 50 characters, and nothing else: no body, no blank line,
  no trailers.
- Imperative mood, present tense, capital first letter, no full stop. It
  completes "If applied, this commit will ...".
- Start with the type of change: Add, Fix, Remove, Revert, Change.
- Say what the change does, never "Release 1.8.2" or "Bump version". The
  version lives in the changelog and the tag.
- A Linear reference goes on the same line: `Fix login redirect, Ref: DEV-123`.
- No emoji, and no AI attribution of any kind: no `Co-Authored-By`, no
  generated-with line.
- Stage explicit paths. Never `git add -A` or `git add .` where a build step
  can write files the repo ignores.
- Never force-push, rewrite pushed history or delete tags without the repo
  owner's consent.

## CHANGELOG.md

```
### [Unreleased]

* Add export to Figma, Ref: DEV-123

### 1.4.0: 2026-12-09

* Fix page count check, Ref: DEV-120
```

- No file title. Newest first. Headings `### x.y.z: YYYY-MM-DD`.
- `*` bullets, 2 to 10 words, written as a command: "Fix x", never "Fixed x".
- One bullet per task. The reference goes at the end: `, Ref: DEV-123` for
  work on a task, `, Closes DEV-123` when it finished the task.
- No reasons in bullets. Reasons go in code comments or docs.
- Never edit a released version. New work goes under `[Unreleased]`.

## Versions

- Real semver. Patch for a fix or tweak, minor for a new capability, major
  for a breaking change. When in doubt, patch.
- One version per work session, never one per fix.
- Every version gets a git tag and a GitHub release named for the bare
  version, with the changelog section as its body.
