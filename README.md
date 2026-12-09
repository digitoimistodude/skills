<p>
  <a href="https://www.dude.fi">
    <img alt="Dude" src="https://docgen.dude.fi/brand/logo-dude.svg" width="120">
  </a>
</p>

# Skills for Dude

The agent skills we use at [Digitoimisto Dude](https://www.dude.fi) every day, straight from our own setup.

We work in Claude Code in the terminal. These skills carry the things every session at Dude needs to get right: our document brand, the way we write, and the way we commit. They are small, plain Markdown and easy to change. Fork them and make them yours.

## Installation (30-second setup)

A plugin updates itself. [skills.sh](https://skills.sh) copies editable files into your project, and you update them by hand. Pick one per agent, because installing both gives you every skill twice.

### 1. Get the skills

<details>
<summary><strong>Claude Code</strong></summary>

```bash
claude plugin marketplace add digitoimistodude/skills
claude plugin install dude-skills@dude
```

Run `claude plugin marketplace update dude` to update.

</details>

<details>
<summary><strong>Any other agent, or editable files</strong> (manual updates)</summary>

```bash
npx skills@latest add digitoimistodude/skills -a <agent>  # cursor, codex, opencode, windsurf; omit -a to choose
```

To update, run `npx skills@latest update`.

</details>

### 2. Ask for something

```
Make me a Dude PDF that summarises this week's release notes.
```

The skills load on their own when the task fits. Nothing to configure.

### 3. You're ready to go.

## Why these skills exist

### #1: Documents that do not look like ours

**The problem.** An agent asked for a PDF makes a generic one: system fonts, a random blue, rounded cards. Then someone spends an hour making it look like Dude.

**The fix.** [`dude-pdf`](./skills/documents/dude-pdf/SKILL.md) builds the document on the same design system as our offers and brochures. The brand kit is public at [docgen.dude.fi/brand](https://docgen.dude.fi/brand/BRAND.md), so it works without a docgen account or an MCP server. Headless Chrome prints it to PDF.

### #2: Text that reads as AI-written

**The problem.** "Leverage a robust, seamless solution." A client reads one sentence like that and stops trusting the rest.

**The fix.** [`dude-writing`](./skills/writing/dude-writing/SKILL.md) holds the rules we write by, in English and in Finnish: lead with the point, be concrete, drop the filler words, write standard Finnish with ääkköset.

### #3: Commit history nobody can read

**The problem.** "Release 1.8.2", "WIP", "fix stuff", and a trailer saying which model wrote it.

**The fix.** [`dude-commits`](./skills/engineering/dude-commits/SKILL.md) gives every repo the same one-line commits, the same changelog format and real semver.

## Reference

### Documents

**Model-invoked**

- **[dude-pdf](./skills/documents/dude-pdf/SKILL.md)**: Make an A4 landscape PDF in Dude's brand from the public kit at docgen.dude.fi/brand, with the aurora cover, Inter and the Dude palette.

### Writing

**Model-invoked**

- **[dude-writing](./skills/writing/dude-writing/SKILL.md)**: Write and proofread English and Finnish text without the patterns that make it read as AI-written.

### Engineering

**Model-invoked**

- **[dude-commits](./skills/engineering/dude-commits/SKILL.md)**: One-line commit messages, the CHANGELOG.md format and versioning used across Dude's repositories.

## License

MIT. The brand kit the `dude-pdf` skill downloads belongs to Digitoimisto Dude Oy: use it for Dude's own documents. Inter is under the SIL Open Font License.
