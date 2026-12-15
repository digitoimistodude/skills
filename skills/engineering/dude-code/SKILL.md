---
name: dude-code
description: How Dude writes and changes code - verifying before claiming, code style, comments, bug fixes, docs diagrams and safe work on servers. Use when writing, refactoring, fixing or reviewing code in a Dude repo, writing technical docs, or editing configs and databases on a server.
---

# Dude code

## Verify, never guess

- Read the file, the config, the docs or the source before saying how something works. Grep the real class or binding before calling a method; never guess a name or a signature.
- Say something works only after running it and seeing the result. If it cannot be tested without a person (a login, a real account, a UI), say so and hand the test over.
- Never call something a "known issue" or "known bug" without a link to the issue, changelog entry or doc.
- When a tool or server fails, report its name and the exact error text, not a guess at the cause.

## Changes

- Touch only what the change needs. Do not reformat, rename or comment code you did not change. Fewest changed lines wins.
- Reuse what the codebase already has before writing a helper. Add no dependency for something a few lines can do.
- One shared path per behaviour. Fix a bug in the shared function, not in each caller.
- Fix a bug test first: write the failing test, watch it fail, fix, watch it pass.
- Fix the root cause in the same session. Do not leave the structural fix for later.

## Style

- Small files with one job each. Past about 200 lines, split by responsibility before adding more.
- Early return and `continue` over nesting. Always braces, even on a one-line `if`.
- Name meaningful or repeated values as constants. A value from a spec (HTTP 200) is always a constant.
- Enums, not booleans, as function parameters. Function names under 30 characters.
- Keep fields and functions private. Ask before widening visibility.
- A layer talks only to the layer right below it. UI and controllers never call database queries or low-level clients directly.
- Blank lines between logical blocks.
- An icon, checkbox or bullet beside text that can wrap aligns to the first line (`align-items: start`), never centred on the block.

## Comments

Write one only when the code cannot say it itself, in 1 or 2 lines. Never describe what the next line does, argue for the change or tell the story of the bug with dates. A longer explanation goes in the docs. This holds even when the surrounding code has long comments: copy its naming and style, not its essays.

## Docs

- Explain a whole system with a mermaid diagram, never ASCII art. Keep it vertical (`flowchart TB`) with at most about 3 boxes side by side, because GitHub shrinks a wide diagram until it cannot be read.
- Stores are cylinders `[(...)]`. An arrow carries a label only when it adds a fact: `-->|POST /api/ingest|`.
- One line per paragraph or list item in Markdown, no line breaks mid-sentence.
- Write the prose by the [dude-writing](../../writing/dude-writing/SKILL.md) rules.

## Servers and data

- Before changing a database, take a dump. Before editing a config, `cp -p` it.
- Backups and dumps go under the user's home directory on that server, for example `~/backups/YYYYMMDD/etc/nginx/nginx.conf`. Never next to the original, because include globs such as `sites-enabled/*` load a stray `.bak` too, and never under `/var/www`, a site's `tmp/` or any path the web server can serve.
- Never print a secret, a `.env` or a token into the chat, a log or a ticket.
- Restart only the process you changed. Never a parent service, the whole stack or someone else's session to reach it.
