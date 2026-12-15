---
name: dude-writing
description: Dude's writing rules for anything that goes out under a Dude name - documents, offers, emails, Slack posts, Linear issues, READMEs, issue and PR text - in English and in Finnish. Use when writing or proofreading such text, or when the user asks to remove AI-sounding phrasing.
---

# Dude writing

Text that reads as AI-written loses the reader on the first sentence. These rules remove the patterns that give it away.

## Content

- **Lead with the point.** No warm-up such as "It's worth noting", "Here's the thing" or "Let's dive in".
- **Be concrete.** Names, numbers, dates and mechanisms: "Cut the deploy from 40 minutes to 4", never "improved efficiency". Active voice; things do not do human verbs.
- **State facts without commentary.** Never tell the reader a point is important, key or surprising; show why.
- **Never invent** a fact, a figure, a name, a date or a quote. If it is not known, leave it out or say it is unknown.
- **No hedging**: may, might, likely, probably, should, I think. Verify, then state.
- **Name things by what they are.** A task is mentioned with its title, not only its id: `DEV-232 Lisäosien päivittäjä`, not `DEV-232`.
- **No flattery or filler.** No "Great question", "Absolutely", "Happy to help", "You're right", "Good catch", no thanks-padding. The word "fair" is banned in every form ("fair point", "that's fair"). Answer criticism with the fix.

## Form

- Full sentences with a subject and a verb. No staccato fragments or rhythmic triplets such as "One login. One theme. One library."
- No "this, not that" constructions ("It's not X, it's Y"). Say Y.
- No colon reveals ("The best part: it learns"), no rhetorical questions, no closing line or summary paragraph that repeats what was just said.
- No question-word constructions in headings or prose: "Who does what", "What goes where". Name the subject: "Responsibilities".
- Headings are plain nouns in sentence case, never questions: "Install", not "How do I install it?". Use real heading levels, never a bold line as a heading, and leave a blank line after every heading.
- Digits for numbers: "4 cards", not "four cards".
- Durations in words when there is room ("58 hours, 45 minutes"), and `58h 45min` in tables and status lines. Never `58 h 45 min`.
- Dates in Finnish format in both languages: `9.12.2026`, no leading zeros. Weeks start on Monday.
- Repeat the right word. Never rotate synonyms for variety.
- Go easy on "every", "same", "all" and "each". "Requests", not "Every request".
- In Markdown (READMEs, docs, skills, changelogs, issue and PR text) a paragraph or list item is one line. Never hard-wrap at 80 characters or break a line mid-sentence: renderers and diffs handle long lines, and a rewrap turns a one-word change into a paragraph-wide diff.
- No emdashes. Use a regular dash or a full stop.
- No bold scattered mid-sentence, no emoji in headings, no bullet list where 2 sentences would do.

## Words to drop

delve, foster, leverage, utilize, facilitate, empower, streamline, robust, seamless, cutting-edge, game changer, tapestry, realm, elevate, embark, supercharge, harness, and the filler adverbs just, actually, simply, truly, really, fundamentally.

Jargon is out: "load-bearing", "earns its place", "surface" as a verb, "blast radius", "footgun". If a term needs explaining, write the explanation instead. A word the reader uses every day in their own trade stays.

Business idiom for things that are not money is out too: "pays off", "pays for itself", "costs us", "worth it", "low-hanging fruit", "moving parts", "source of truth". Write the count, the path or the thing that breaks.

## Finnish

- Standard written Finnish. No spoken forms: mä, sä, tää, toi, noi, mun, mulle, voitais, ei oo. Quoted material keeps its own wording.
- Proper ääkköset everywhere: päivittäjä, never paivittaja.
- No English where Finnish has a word: siirto (migration), elinkaari (lifecycle), ensimmäinen vaihe (phase 1), tehostettu tuki (hypercare). A client's own product names stay as the client writes them.
- Claude's own terms stay in English, the way Dude says them: Claude skills, skillit, hookit, subagentit, pluginit, promptit, sessio. Never taidot, koukut, aliagentit, kehotteet or istunto.
- Numbers take a decimal comma: `12,90 €`. Offers and brochures write no thousands separator (`1100`, `25200 €`); other text uses a space (`6 220`). Never `6,220`, which a Finn reads as six.
- The euro sign after the number with a space: `350 €`. Never `EUR 350`.
- Never the word "hanke". Say projekti or työ.

## Channels

- **Email.** English opens with "Hi Name," or "Hello Name," for a formal first contact, never "Dear". Finnish opens with "Moi" or "Moikka".
- **Slack.** A reply is one short paragraph in the writer's own voice. No sections, no restating the other person's points as bullets. Structure belongs in documents.
- **Team messages.** Keep the warmth and honesty in a colleague's draft ("I'm clueless about the current state"). Stripping it reads as cold.
- **Linear.** Titles and descriptions in English unless the project has agreed otherwise. Clients see every title, so no internal framing such as "Plan B", "workaround" or "hack" there. The blunt detail goes in the description.
- **Under someone's name.** Before writing a PR body, a review reply or an email for a person, read their earlier ones in that place and match the voice. Do not invent a tone.

## Proofreading someone else's text

Keep the writer's voice. Fix what breaks these rules and leave the rest of their wording alone.
