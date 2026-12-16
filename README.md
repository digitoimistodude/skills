<center align="center" style="text-align: center;justify-content:center;">
<div align="center" style="text-align: center;justify-content:center;">
<h1 align="center" style="text-align: center;justify-content:center;">

Skills for AI agents used by Dude

<img style="justify-content:center;text-align: center;width:  68px; height: auto;" width="793" height="411" alt="Claude Code" src="https://github.com/user-attachments/assets/abed1a04-d69b-4ab4-a490-d606064df72d" />
<img style="justify-content:center;text-align: center;width: 130px; height: auto;" width="190" alt="Dude" src="assets/dude-logo.svg" />
</h1>

![Version](https://img.shields.io/badge/version-1.2.0-7c5cfc.svg?style=for-the-badge) ![Claude Code](https://img.shields.io/badge/Claude_Code-D97757?style=for-the-badge&logo=claude&logoColor=white) ![skills.sh](https://img.shields.io/badge/skills.sh-000000?style=for-the-badge) ![License](https://img.shields.io/badge/license-MIT-339933.svg?style=for-the-badge)

</div>
</center>

<hr>

The agent skills we use at [Digitoimisto Dude](https://www.dude.fi) every day, straight from our own setup.

We work in Claude Code in the terminal. These skills carry the things every session at Dude needs to get right: our document brand, the way we write, the way we code and the way we commit. They are small, plain Markdown and easy to change. Fork them and make them yours.

<hr>

> [!IMPORTANT]
> These skills are for Dude staff. The repository is public so anyone can see how we work, but the skills are written for Dude's own setup, and `dude-pdf` makes documents in Dude's brand.

## Quick install in Claude Code terminal

Paste this into a Claude Code session:

```text
We at Dude use the agent skills in https://github.com/digitoimistodude/skills.
Install them for me as a Claude Code plugin.

Run `claude plugin marketplace add digitoimistodude/skills`,
then `claude plugin install dude-skills@dude`.
If the dude marketplace is already added, run `claude plugin marketplace update dude` instead.
When it is done, confirm that dude-pdf, dude-writing, dude-code and dude-commits are installed,
and tell me if I need to restart Claude Code for them to load.
```

## Skills

### Documents

**Model-invoked**

- **[dude-pdf](./skills/documents/dude-pdf/SKILL.md)**: Make an A4 landscape PDF in Dude's brand from the public kit at docgen.dude.fi/brand, with the aurora cover, Inter and the Dude palette.

### Writing

**Model-invoked**

- **[dude-writing](./skills/writing/dude-writing/SKILL.md)**: Write and proofread English and Finnish text without the patterns that make it read as AI-written.

### Engineering

**Model-invoked**

- **[dude-code](./skills/engineering/dude-code/SKILL.md)**: Verify before claiming, small diffs, short comments, test-first bug fixes, mermaid docs and safe work on servers.
- **[dude-commits](./skills/engineering/dude-commits/SKILL.md)**: One-line commits with no AI attribution, branch names, PR bodies and review replies, the CHANGELOG.md format and versioning used across Dude's repositories.

## Why these skills exist

### Documents that do not look like ours

**The problem.** An agent asked for a PDF makes a generic one: system fonts, a random blue, rounded cards. Then someone spends an hour making it look like Dude.

**The fix.** [`dude-pdf`](./skills/documents/dude-pdf/SKILL.md) builds the document on the same design system as our offers and brochures. The brand kit is public at [docgen.dude.fi/brand](https://docgen.dude.fi/brand/BRAND.md), so it works without a docgen account or an MCP server. Headless Chrome prints it to PDF.

### Text that reads as AI-written

**The problem.** "Leverage a robust, seamless solution." A client reads one sentence like that and stops trusting the rest.

**The fix.** [`dude-writing`](./skills/writing/dude-writing/SKILL.md) holds the rules we write by, in English and in Finnish: lead with the point, be concrete, drop the filler words, write standard Finnish with ääkköset.

### Code changes nobody asked for

**The problem.** An agent says a fix works without running it, guesses a method name, reformats 300 lines around a 2-line change and leaves a `.bak` next to a live nginx config.

**The fix.** [`dude-code`](./skills/engineering/dude-code/SKILL.md) makes it verify before claiming, keep the diff to what the change needs, fix bugs test first and keep backups out of places a web server reads.

### Commit history nobody can read

**The problem.** "Release 1.8.2", "WIP", "fix stuff", and a trailer saying which model wrote it.

**The fix.** [`dude-commits`](./skills/engineering/dude-commits/SKILL.md) gives every repo the same one-line commits, the same changelog format and real semver.

## We use AI, but we are human

We use AI in our work. Every commit still goes out under the name of the person who made it, with no `Co-Authored-By` or `Assisted-by` line. We take responsibility for what we ship, and we want to understand our code. A trailer that credits a tool points the other way.

The Linux kernel came to the same place. In October 2026 Sasha Levin sent [a patch that removes the Assisted-by attribution](https://lore.kernel.org/lkml/20261009083137.3-1-sashal@kernel.org/T/#u) from the kernel's rules for AI coding assistants. Linus Torvalds [explained his view on LKML](https://lore.kernel.org/lkml/CAHk-=whTs09_ozN+e09GU68N1wPP56MUzDjrg9rnKxQUa0A_4Q@mail.gmail.com/):

> I expect people to understand what they are doing. But that understanding has very little to do with what tools they use.

Read more: [Linux kernel drops AI-contribution disclosure rule, as Linus Torvalds says banning the tech would be 'utterly stupid'](https://www.pcgamer.com/software/linux/linux-kernel-drops-ai-contribution-disclosure-rule-as-linus-torvalds-says-banning-the-tech-would-be-utterly-stupid).

The problems with `Co-Authored-By` trailers for AI tools:

1. **Ownership gets blurred.** The trailer makes responsibility look shared with a tool or a vendor. The developer and the team still own the bugs, the maintenance and the outage at 3 am.
2. **The credit is wrong.** One commit mixes human edits, generated tests, small helpers and a suggested message. A co-author line says nothing about who did how much.
3. **Tools add it without asking.** Editors and agents insert the line by default, sometimes when the AI barely touched the change, and the developer never chose it.
4. **History gets noisy.** Trailers and generated messages fill the log and push aside the one thing a commit should say: what changed.
5. **It puts a vendor in the log for good.** The trailer names a product, and Claude Code's `Claude-Session` line links a private session nobody else can open. Pushed history keeps both forever, in every fork and mirror.

[`dude-commits`](./skills/engineering/dude-commits/SKILL.md) enforces this: no trailer, even when Claude Code's own instructions ask for one.

## Installation

A plugin updates itself. [skills.sh](https://skills.sh) copies editable files into your project, and you update them by hand. Pick one per agent, because installing both gives you every skill twice.

### Claude Code

```bash
claude plugin marketplace add digitoimistodude/skills
claude plugin install dude-skills@dude
```

To update:

```bash
claude plugin marketplace update dude
```

### Obscura browser (optional)

[Obscura](https://github.com/h4ckf0r0day/obscura) is a headless browser for AI agents. With it, Claude Code opens pages, clicks, fills forms, reads the console and takes screenshots without Chrome. It is a separate plugin, because it needs the `obscura` program on your machine:

```bash
brew install obscura
claude plugin marketplace update dude
claude plugin install obscura@dude
```

If you added Obscura earlier with `claude mcp add`, remove that first with `claude mcp remove obscura -s user`.

Obscura blocks local sites (localhost, `.test`) by default. To allow them, add this to `~/.bash_profile` (or `~/.zshrc`) and restart the terminal:

```bash
export OBSCURA_ALLOW_PRIVATE_NETWORK=1
```

Obscura is not Chromium, so check the final layout in a real browser.

### Any other agent, or editable files

```bash
npx skills@latest add digitoimistodude/skills -a <agent>  # cursor, codex, opencode, windsurf; omit -a to choose
```

To update:

```bash
npx skills@latest update
```

### Usage

Ask for something:

```text
Create a Dude-branded PDF for our customer explaining
what kinds of photos to upload to the WordPress media library,
including sizes, formats, file names, and alt text.
```
