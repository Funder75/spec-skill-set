# Writing style

Applies to text written into `spec_docs/`: `<slug>.design.md`, the tech docs (`<slug>.tech.md` with optional UI subsections, and historical `<slug>.ui.md` / `<slug>.logic.md` / `<slug>.contracts.md`), the progressive root (`<slug>.md`), and the audit report in chat (R9 (helper doc cites)). It wins where it differs from the sentences in this skill. The skill's own text is written for the agent; do not copy its density.

## Reader

**Design (`<slug>.design.md`):** Primary reader is a non-technical stakeholder — PM, designer, or product owner. Developers are a secondary audience for the same Design text. Quiet Design opens on title and `## Proposal` (plain-language **What** and **Why**, then short prose); routing chrome (Kind, Source, tracker ids) lives on the root, so a stakeholder skim does not need the control plane.

**Root (`<slug>.md`):** Control-plane glance for authors and agents — folder Progress, tech, sibling links, Source, and (once Phases exist) the single Phases table with Status. Open the root to answer “what is this folder and where are we?” without reading Design. At plan-or-later the same file also holds implementation packets (Goal through Close-out); Status stays on the Phases table only.

**Tech docs and audit:** A developer who was not in the chat and does not know this code. They skim first and read closely only where they must act. On vertical tech, skim **Shared** then the one owning slice for the capability; mid-flight edits stay inside that slice.

Retired Gate (`<slug>.gate.md`) and separate Plan (`<slug>.plan.md`) readers are not primary homes for new work. Active folders use Root + Design (+ optional Tech).

## Sentences and paragraphs

- About 25 words or fewer per sentence. One idea per sentence.
- At most 4 sentences per paragraph.
- Meaning first, identifier second: "the device's capability types (`exposeTypes`)", not "`exposeTypes`".
- Spell out each abbreviation once per doc, on first use. Do not invent shorthand, nicknames, or arrow chains (`A → B → fails`).
- Name the problem in plain words. A checklist label or code name is not an explanation.

## Skimming

- Design skim opens on the title and `## Proposal`, then `## Out of scope` and Goals. Proposal **What** and **Why** are one plain-language line each with no code identifiers.
- A technical spec opens on the slice lead (short description and one boundary sentence), then rules. Field tables sit under **Data shapes**. On vertical tech, skim **Shared** then the one owning slice for the capability.
- A section over about 15 lines opens with an **In short:** line.
- Bullets that carry a separate point start with a bold lead-in: `- **Lead-in.** Detail.`
- Omit an empty section. Do not write "None".
- Headings are plain text. Do not wrap a heading in backticks — write `### RootFrontmatter`, not a code-span heading. Use inline code in body prose and tables when naming symbols.

## Tables

- A cell holds a name, ID, status, value, or path, in about 10 words.
- Anything longer goes in a list: one item per row, with a heading or bold lead-in.
- A cell with more than one sentence is a defect.

## IDs

- Define and cite goals, rules, decisions, questions, and suggested specs in the full form: `G1 (writing style)`, `QD1 (default collapse)`, or `S3 (invoice export)` in an epic. Letter, number, and a 2–4 word lowercase name.
- Open questions use a home prefix and number per home: `QDn (short name)` in Design, `QTn (short name)` in Tech, `Qn (short name)` in root. Do not share one sequence across homes.
- Scoped tech forms (R8 (scoped rule ids)): `SL1 (short name)` slice headings; `SL1/R1 (short name)` slice-local rules; `Shared/R1 (short name)` shared rules; flat `R1 (short name)` for collapsed single-slice tech and historical `.logic.md` (and historical Design **Technical notes** folds dual-read). Every citation uses the full form — including cites that stay inside the owning slice.
- A bare `G1`, `S3`, `QD1`, `QT1`, `Q1`, `SL1/R1`, or `Shared/R1` in prose is a defect. Acceptance scenarios (`A2.1`) and audit findings (`C1`, `W1`, `O1`) keep their short form.
- Never reuse a number within an identity key. Different slices MAY each start local rules at one. A rename (including promote-to-Shared, split, or merge) updates every citation in the folder in the same session (R15 (id rename on restructure)); search for the old full form (for example `G1 (` or `SL1/R1 (`).
- Tech MUST NOT create a rule solely to reword a Design goal or to attach file paths (R7 (additive rules only)). A refinement cites `see G<n> (short name)` and states only the technical delta.

## Cite-once

- A settled fact lives in one owning doc. Do not re-author it across Design, Tech, and root packets by default.
- A second doc that still needs the fact cites the owner with a full ID form or path (for example `see G1 (short name)`, a journey title, or `./feature-slug.design.md › Expected behaviour`).
- **Packet Approach reminders (R6 (cite once reminders)).** One-line Approach rule reminders MUST cite the owning ID. They MUST NOT re-author the full rule body on disk. Pasting a full rule section into a packet is a restatement defect; a one-line ID cite is not.
- Epic suggested-spec seed versus child Design: keep the seed seed-sized — see R4 (epic seed size) and `templates/epic.md` Suggested specs. Do not paste full child journeys, behaviour lists, or plan-ready acceptance into the epic.
- Do not attach a new standalone spec to an existing epic, or add a suggested-spec section, unless the author explicitly asks to expand or create-spec-for an already listed `S` — see R11 (no auto epic expand).
- Per-template keep / merge / cite / drop maps live in the logic Section maps and in each template's author notes. Do not duplicate those maps here as a second doctrine.

## Tech change awareness

**In short:** The diff is the only default “what changed” surface for Tech. Do not invent a second pointer.

- **Diff only (D1 (diff only)).** For `<slug>.tech.md` (and historical tech siblings / Design **Technical notes** folds dual-read), authors and agents MUST use the diff as the default change awareness. MUST NOT invent another lean “what changed” pointer beyond the diff by default (R3 (no second pointer)).
- **No second surface.** Do not add a Changelog, History, or restated “what changed” note that duplicates the diff. Point readers at the diff instead.

## Agent notes

**In short:** Brief agent notes use Agent-named callouts. Nested tables or fences use Agent subsections.

- **Short callouts (R1 (short callout), D2 (callout family)).** Brief agent-only notes in Tech MUST use a markdown `>` callout whose bold lead names Agent (for example `> **Agent:** …` or `> **Agent — Preserve:** …`). A callout that does not name Agent is not an agent callout.
- **Heavy out (R2 (heavy out), D1 (subsection label)).** A table or fenced block for agents MUST NOT nest inside a callout. It MUST live under `### Agent — {{topic}}` (or an equal fixed label).
- **No details default (R3 (no details default)).** Folded HTML/`details` MUST NOT be the default agent surface.
- **Human sections (R4 (human sections)).** Human-primary Tech sections (Rules, Types, Surfaces) MUST NOT be renamed into Agent subsections solely to satisfy the tier.

## Examples

Bad:

> Uses `getGroupedRowModel` w/ D6 so grp rows → collapsible; QD2 TBD.

Good:

> Rows are grouped by room, and each group can be collapsed. The table library's grouping (`getGroupedRowModel`) does this; see D6 (row grouping). Whether groups start collapsed is open: QD2 (default collapse).

Bad table cell:

> | G3 | The dashboard must show every device in its room, keep the order the user chose last time, and fall back to alphabetical when no order is stored. |

Good:

> ### G3 (room order) — Devices appear under their room
>
> - Each device is listed under its room.
> - The order the user chose last is kept.
> - With no stored order, rooms are alphabetical.

Bad audit finding:

> **W2 — Spec drift.** Glossary mismatch.

Good:

> **W2 — "Group" means two things**
>
> - **What's wrong:** `<slug>.design.md` uses "group" for a room. `<slug>.tech.md` › UI subsections use it for a collapsible table row.
> - **Why it matters:** A phase that reads only the UI subsection will build the wrong filter.
