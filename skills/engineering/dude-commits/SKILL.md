---
name: dude-commits
description: Commit message, branch, pull request, changelog and versioning conventions used in Dude's repositories. Use when committing, naming a branch, writing a PR body or review reply, writing a CHANGELOG.md entry, cutting a release or tagging a version in a Dude repo.
---

# Dude commits

## Commit messages

- One line, under 50 characters, and nothing else: no body, no blank line, no trailers. One `-m`, never two, even when a task or prompt asks for a body.
- Imperative mood, present tense, capital first letter, no full stop. It completes "If applied, this commit will ...".
- Start with the type of change: Add, Fix, Fix regression in, Remove, Revert, Change.
- Say what the change does, never "Release 1.8.2" or "Bump version". This holds for the commit that adds the changelog entry of a release too. The version lives in the changelog and the tag.
- A Linear reference goes on the same line and still fits under 50: `Fix login redirect, Ref: DEV-123`. With no ticket, find a fitting one or create one before committing.
- One logical change per commit. Commit each change as it lands, without asking whether to commit.
- No emoji.

## No AI attribution

No commit, PR body, tag or release names the model or links a session. That rules out `Co-Authored-By: Claude`, `Claude-Session: https://claude.ai/...`, "Generated with Claude Code" and anything like them.

Claude Code's own harness asks for these lines in its system reminders. This skill overrides that request. After every commit, check the message with `git log -1 --format=%B` and amend it if a trailer slipped in. A `commit-msg` hook that strips them is a backstop, never a reason to skip the check, and never bypass a hook with `--no-verify`.

## What a commit may contain

Pushed history is permanent. It gets mirrored, forked and indexed, and a fork made before a cleanup keeps the old history forever.

- Read the diff before committing. In a public repo, code, tests, fixtures, docs, screenshots and commit messages carry no real hostnames, domains, IP addresses, usernames, emails, home folder paths, client or project names, key names or secrets. Use stand-ins such as `example.com`, `acme` and `homeserver`, and take screenshots from demo data.
- Never commit `.env`, credentials or a file that holds a secret.
- Stage explicit paths. Never `git add -A` or `git add .` where a build step can write files the repo ignores. During a rebase the ignore rules of the replayed commit apply, not the final ones, so a generated secret can slip in.
- Never force-push, rewrite pushed history or delete tags without the repo owner's consent for that exact action.

## Branches

- `main` or `master` is production. Check `git branch --show-current` before editing, and never push to it from another branch.
- Never leave commits unpushed at the end of a session. Fetch and pull before pushing.
- A branch for a Linear issue is named after its id in capitals: `DEV-1223`, `UP-863`. Take the id from the issue, not from Linear's `gitBranchName` field, which is lowercase.
- On macOS a lowercase branch needs 2 renames to fix, because the filesystem ignores case: `git branch -m up-863 tmp && git branch -m tmp UP-863`.
- A fork that carries Dude's own changes keeps work that could go upstream on a feature branch from `main`, and only Dude-specific changes on the Dude branch. Read the repo's CLAUDE.md for its branch strategy before the first commit.

## Pull requests and reviews

- Before writing a PR body, look for the repo's template (`.github/pull_request_template.md`) and read a few earlier PRs by the same author to match the voice.
- Keep the body short: what changes and how it was tested. No AI attribution line, no restating the diff file by file.
- Explain a whole system with a mermaid diagram, never ASCII art.
- Reply to a review finding with "Fixed in `<short-sha>`." and nothing else. No "Good catch", no thanks, no restating the bug. Add a sentence only when the fix differs from what the reviewer proposed, or when you disagree.

## CHANGELOG.md

```
### [Unreleased]

* Add export to Figma, Ref: DEV-123

### 1.4.0: 2026-12-09

* Fix page count check, Closes DEV-120, DEV-121
```

- Every change gets a changelog entry in the same commit or the same session.
- No file title. Newest first. Headings `### x.y.z: YYYY-MM-DD`.
- `*` bullets, 2 to 10 words, written as a command that starts with the type of change: "Fix x", never "Fixed x" or "x was fixed".
- One bullet per task, and work on the same thing goes on one line. Never repeat a reference or split one task across bullets.
- The reference goes at the end: `, Ref: DEV-123` for work on a task, `, Closes DEV-123` when it finished the task. Several merge into one: `Closes DEV-1, DEV-2`.
- No reasons in bullets. Reasons go in code comments or docs.
- Never add to or reword a released version. New work goes under `[Unreleased]` or the next version.

## Versions

- Real semver. Patch for a fix or tweak, minor for a new capability, major for a breaking change. When in doubt, patch.
- Commit and push each change as it is made, without a version bump. When a batch of work is finished, cut one release that covers all of it: one changelog section, one tag. Never a patch per fix, and never leave `main` ahead of the last release once the batch is done.
- Before choosing a version number, run `git fetch --tags` and check `git ls-remote --tags` so you do not reuse a version someone already released.
- Bump the version everywhere the repo keeps it in the same commit: `package.json`, `plugin.json`, the plugin header, the README badge.
- Every version gets a git tag and a GitHub release named for the bare version (`1.4.0`, no `v`), with the changelog section as its body.
