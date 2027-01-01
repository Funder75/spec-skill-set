# Writing style

This applies to everything the user reads: the documents in `spec_docs/`, audit reports, questions, status messages and the final message. The skill's own files are instructions for an agent, so do not copy their wording. Look at the [examples](examples/) instead.

## Words

Write for someone who has never seen this workflow.

- **Use everyday words.** If a term is not known outside this project, replace it or explain it in the same sentence.
- **Never use the workflow's own terms** in a design, in a summary or in chat. [insider-words.txt](insider-words.txt) lists the common ones with a plain version. The checker warns about them.
- **Say what happens, not what it is called.** "You get an email", not "the notification flow fires".
- **Meaning first, code name second.** "The device's abilities (`exposeTypes`)", not "`exposeTypes`". A design needs very few code names.
- **Spell out an abbreviation** the first time it appears. Do not invent short forms or arrow chains such as `A → B → fails`.

| Instead of | Write |
| ---------- | ----- |
| "SL1 (settings files) is split, because only its desktop user file needs a person. That phase is numbered 1.2 and runs last, so its sign-off holds nothing up." | You only need to check the settings file in the desktop app. That part is built last, so nothing waits for you. |
| "High — load order and tab lifecycle decide the view, and both file hosts change together." | What you see depends on what loads first, and the browser and desktop versions must change together. |
| "Pre-code Lands in: `.env.example` did not yet contain `BOARDCRAFT_PROJECT_PATH`; this phase added that key" | Added the project folder setting to `.env.example`. |
| "Tech promote and phase promote both use the same propose → wait → write shape." | Before writing the technical spec or the plan, the agent shows you a proposal and waits. |

## Sentence first, then the reference

A reference such as (G3) shows where to read more. It never carries the meaning. **The test:** delete everything in parentheses, and the sentence must still tell you what happens.

| Instead of | Write |
| ---------- | ----- |
| "G3 (per-axis size)", as something a phase delivers | Width and height can each have their own size mode (G3). |
| "The name is already in use. G3 (rename) explains it in the dialog." | If the name is already in use, the rename dialog says so (G3). |
| "See G6 (drop from outside)." | Dropping in a folder from outside copies it (G6). |

- **Everywhere:** designs, technical specs, plans, audit reports and chat. Lists of what a phase delivers get one plain line per item.
- **To another file:** name the file and make it a link, such as `([G2 in the design](./example.design.md))`.
- **Leave out a reference that does not help.** If nobody would look it up, the sentence is enough.
- **The full rule stays in one place.** A plain half-sentence about it is not a copy.

## Sentences and layout

- At most about 25 words in a sentence, with one idea. At most 80 words in a paragraph.
- Start a bullet that makes its own point with a bold lead-in: `- **Lead-in.** Detail.`
- Leave out an empty section or field. Never write "None" or "n/a" in the text.
- A table cell holds a name, a status, a value or a path, in about 10 words. Anything longer goes in a list.
- Headings are plain text, without code formatting.

## Who reads what

- **Design, small page, epic, and the top of the main file:** the user, or anyone who was not in the chat.
- **Checks:** both the user and the agent. One line each.
- **Technical spec, audit, and "Details for the agent":** a developer or agent who does not know this code. Code names are fine. Plain sentences still apply.

## Say it once

Each fact has one home. The design says what users get, the technical spec how it is built, and the main file where things stand and how it went. Inside the design, **Done when** holds what must be true, **How it works** only the order of events, and **Choices made** only the reasons. When a choice just repeats a result, put the reason under that result instead. Do not add a changelog: the version history shows what changed.
