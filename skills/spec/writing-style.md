# Writing style

This applies to everything the user reads: the documents in `spec_docs/`, audit reports, questions, status messages and the final message. It wins where it differs from how this skill is written. The skill's own files are instructions for an agent, so do not copy their wording.

## Words

**In short:** Write for someone who has never seen this workflow.

- **Use everyday words.** If a term is not known outside this project, replace it or explain it in the same sentence.
- **Never use the workflow's own terms in a design or in chat.** [insider-words.txt](insider-words.txt) lists the common ones with a plain version. The checker warns about them.
- **Do not put rule numbers inside sentences.** `G1 (room order)` may stand in a heading, and in a line that exists to link things, such as **Delivers** or **Source**. A reader can skip those.
- **Say what happens, not what it is called.** "The user gets an email", not "the notification flow fires".
- **Meaning first, code name second.** "The device's abilities (`exposeTypes`)", not "`exposeTypes`". A design needs very few code names.
- **Spell out an abbreviation** the first time it appears. Do not invent short forms or arrow chains such as `A → B → fails`.

| Instead of | Write |
| ---------- | ----- |
| "Soft-promote-confirm that would proceed while open questions remain is NOT used under auto-continue — list the questions and halt." | If a question is still open, the run stops and shows it to you. |
| "…withhold the offer — do not arm a runway that the open-questions rule would halt immediately." | The audit does not offer to carry on, because the run would stop again straight away. |
| "The schema version goes up. A schema hop in the update stage renames the keys in active folders." | Existing folders use the old field names. Running `/spec update` renames them for you. |
| "Selective writes, the reference gate, pending-marker repair, and the archive gate work as they do today." | Everything the Linear sync does today keeps working the same way. |
| "Bounds no longer forbid these peers as 'one skill only.'" | The main skill now allows these shortcuts. |

## Sentences and layout

- At most about 25 words in a sentence, with one idea. At most four sentences in a paragraph.
- Open a section of more than about 15 lines with an **In short:** line.
- Start a bullet that makes its own point with a bold lead-in: `- **Lead-in.** Detail.`
- Leave out an empty section. Do not write "None".
- A table cell holds a name, a status, a value or a path, in about 10 words. Anything longer goes in a list.
- Headings are plain text, without code formatting.

## Who reads what

- **Design, small page, epic:** a product owner or designer who was not in the chat. No code names in **What** and **Why**.
- **Main file and plan:** the person who wants to know where the work stands.
- **Technical spec and audit:** a developer who does not know this code. Code names are fine. Plain sentences still apply.

## Numbers and names

- Goals, decisions, questions and technical rules have a number and a short name: `G1 (room order)`. The name is two to four lowercase words.
- Write both parts every time you refer to one. `G1` alone is an error the checker reports.
- Never reuse a number. When you rename something, change every mention in the folder.
- Questions are numbered per document: `QD1` in the design, `QT1` in the technical spec, `Q1` in the main file.

## Say it once

Each fact has one home. The design owns what users get. The technical spec owns files, data and rules. The main file owns status, assumptions and results. Elsewhere, link to the home instead of repeating it. Do not add a changelog to a document: the version history shows what changed.

## Examples

Too dense:

> Uses `getGroupedRowModel` w/ D6 so grp rows → collapsible; QD2 TBD.

Plain:

> Rows are grouped by room. Click a room to fold or unfold its rows. We still need to decide whether rooms start folded.

Too vague, in an audit:

> **W2 — Spec drift.** Glossary mismatch.

Clear:

> **W2 — "Group" means two things**
>
> - **What's wrong:** The design uses "group" for a room. The technical spec uses it for a table row that folds.
> - **Why it matters:** Someone who reads only the technical spec will build the wrong filter.
