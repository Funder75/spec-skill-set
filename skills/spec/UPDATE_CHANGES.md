# Update changes

Ordered hop log for the skill schema integer in [`SCHEMA_VERSION`](./SCHEMA_VERSION).

Each breaking change that alters emitted shape or project-settings shape MUST bump that integer by exactly one and append the matching `N → N+1` hop block in the same change set. Non-breaking guidance tweaks MUST NOT bump the integer and MUST NOT add a hop block.

Consumers treat a missing folder stamp on an otherwise current-shaped root as baseline **1**.

## Hop block shape

Every hop block MUST use this heading and these five sections (prose specific enough to apply without inventing steps):

```md
## N → N+1

### Detect
What on an active folder or settings marks this hop as still needed.

### Change — specs
What to change on active feature/bugfix folders.

### Change — settings
What to change on project settings (or — when none).

### Human stops
Confirm or manual steps before continue (or —).

### Done when
How to know the hop finished for a target.
```

<!-- Hop blocks append below this comment, oldest first. -->

## 1 → 2

### Detect

Active feature/bugfix root still has a `## Stages` table or an empty `# Implementation plan` placeholder (starter waiting copy with no `## Phases`). Tree README under **Project conventions** still has `schema_version: {{n}}` or is missing `schema_version` on an otherwise current-shaped conventions file. Folder `schema_version` frontmatter is `1` or missing while the skill integer is `2`.

### Change — specs

On each active feature/bugfix root that still has them: drop the unused `## Stages` table and any empty `# Implementation plan` placeholder that has no `## Phases` yet. When the root already has `# Implementation plan` with `## Phases` and packets, keep that structure; only remove the Stages glance table. Do not force-rewrite tech heading levels that are already correct (`####` under `### Data shapes` / `### Interfaces`). Set root frontmatter `schema_version` to `2` when present or missing on a current-shaped root.

### Change — settings

On each tree README that uses the current conventions shape: if `schema_version` is still `{{n}}` or missing, stamp the integer `2`. Do not invent other settings edits in this hop.

### Human stops

—

### Done when

No active root still carries a starter Stages table or empty Implementation-plan placeholder without Phases. Affected tree READMEs show `schema_version: 2` (not `{{n}}`). Root stamps that carry `schema_version` read `2`. `./scripts/check-schema-version.sh` passes on the introducing branch.

## 2 → 3

### Detect

Active feature/bugfix folder still defines Design or Tech open questions as unprefixed `Qn (short name)` (for example `### Q1 (` under `<slug>.design.md` or `<slug>.tech.md` Open questions), or still cites Design/Tech questions as bare `Q…` without the home prefix. Folder `schema_version` frontmatter is `2` or missing while the skill integer is `3`. Tree README under **Project conventions** still has `schema_version: 2` (or `{{n}}` / missing on an otherwise current-shaped conventions file).

### Change — specs

On each active feature/bugfix folder: under `<slug>.design.md` › **Open questions**, rename each `Qn` → `QDn` (keep the number and short name); under `<slug>.tech.md` › **Open questions**, rename each `Qn` → `QTn`; leave root `## Open questions` items as `Qn`. Update every citation and `> **Open:**` pointer in the folder to the new full form. Each home keeps its own numbering sequence going forward — do not re-share one sequence across Design, Tech, and root. Set root frontmatter `schema_version` to `3` when present or missing on a current-shaped root.

### Change — settings

On each tree README that uses the current conventions shape: if `schema_version` is still `2`, `{{n}}`, or missing, stamp the integer `3`. Do not invent other settings edits in this hop.

### Human stops

—

### Done when

No active Design or Tech Open questions section still defines unprefixed `Qn` items. Citations use `QDn` / `QTn` / `Qn` by home. Affected tree READMEs show `schema_version: 3`. Root stamps that carry `schema_version` read `3`. `./scripts/check-schema-version.sh` passes on the introducing branch.

## 3 → 4

Shorter documents with plain names, one list of checks, and a backlog. [old-folders.md](./old-folders.md) lists old and new names side by side, and [examples/](./examples/) shows the result.

### Detect

The folder's `schema_version` is `3`. The design has sections such as **Proposal** and **Goals and acceptance criteria**. The main file may have a **Phases** table with **Tier** and **Close** columns. The technical spec may have **Lands in** lines. In the README, **Project conventions** has `schema_version: 3`.

### Change — specs

Move and merge text. Never drop a fact, a tick, a result, an id or a link without naming it in the report to the user. Skip whatever the folder does not have.

1. **Design,** into the shape of `templates/design.md`, or `templates/design-bugfix.md`:
   - **Proposal** becomes **What changes** and **Why**. Anything else in it goes where it fits.
   - Each goal becomes one line under **Done when**, as a plain sentence with its number at the end: `(G1)`. Keep the numbers. Its criteria become points under it.
   - **User journeys**, **Experience and states** and **Users and context** become **How it works**, without what **Done when** already says. Move "Goes wrong when" to **Done when** when it is a real requirement, and drop it when a goal already says it. Remove "Covers".
   - **Out of scope** becomes **Not included**. **Open questions** become **Needs your decision**, at the top.
   - **Decisions** become **Choices made**, only those with a real alternative. Put the reason of the others under the result they explain.
   - **Constraints**, **Concerns** and **Notes** become **Worth knowing**. Explain **Glossary** words where they are used.
   - In a bug fix, the three behaviour lists become **What happens now**, **What should happen** and **What must stay the same**.
2. **Technical spec,** into the shape of `templates/tech.md`. Write **Approach** from what is there. `SL1 (name)` becomes `Part 1 (name)`, and `Shared` becomes `Used by several parts`. Gather the **Lands in** lines of each part into one **Files** list at its top. Rules become plain bullets without numbers. Remove fields that say "n/a". Open questions move to **Needs your decision** in the main file.
3. **Main file,** into the shape of `templates/root.md`:
   - Header: add `size` (`medium` with one phase or a plan not yet written that fits one session, otherwise `large`), `run: step by step`, and `approved` with the date, or `before version 4` when `progress` is past `design`.
   - Add **Status**, **Needs you** and **Read more** at the top. **Design deviations** and **As built** become **Result**. Move **Source** to the end.
   - Phases table: remove **Tier**. Replace **Close** with **Needs you**: `automated` becomes `no`, and `human` becomes `yes, after: …` with the reason. **Ask-before** items become `ask me before: …`, and **Pre-flight** items `before: …` with `(answered: …)`. `Awaiting sign-off` becomes `Waiting for you`, and `(needs sign-off)` becomes `(after your OK)`. Remove optional columns that are empty.
   - Each phase: **Goal** and **Not in this phase** become its first lines. **Covers** becomes **Delivers**, one plain sentence per item with the label at the end. A **Tier reason** that names a real danger becomes **Extra care** under **Details for the agent**.
   - **Test plan**, **Acceptance scenarios**, **Done when**, **Gates** and **Close-out** become one list under `### Checks`. Each check is one line, with its tick, and **Checked by:** with the evidence, or **Check by:** when it has not run. Mark the **Regression: yes** scenario with "(proves the fix)".
   - "Ran while awaiting" becomes "Built while waiting for your OK: …" under **Details for the agent**. "Blocked" text becomes `**Stopped because:**`. Collect all follow-ups under `## Follow-ups`.
   - With one phase, use the medium shape instead: `## Checks`, without phases.
4. Remove the old sections that are now empty, and a `## Code scope` section when a technical spec exists. Set `schema_version` to `4`.

Epics need no change. They may keep **TL;DR**, **Goals and acceptance criteria** and **Non-goals**.

### Change — settings

In each README with **Project conventions**:

1. Set `schema_version: 4`. Replace the text above **Project conventions** with that of `templates/spec-docs-readme.md`, and keep anything the project wrote there itself.
2. Rename **Verify tiers** to **Checks**, with the columns **When** and **Command**. Use one **All** row for what Low and Medium ran. When High ran something else, put that in an **Extra care** row.
3. Add **Approved commands**. Fill it from the project's own instructions and from the answers in active specs.
4. In the phase status map, rename `Awaiting sign-off` to `Waiting for you`. Rename **Close → label map** to **Needs you → label map**, `human` to `yes`, and `automated` to `no`.

Beside the README, create `backlog.md`. When there is an `ideas.md` or `todos.md`, offer to rename that file instead. Keep its text, and sort it under the three headings of `templates/backlog.md`.

### Human stops

- Show the user each rewritten design, and name what was merged or left out. Wait for an OK.
- Ask before renaming `ideas.md` or `todos.md`.
- Offer to look through `archive/` for follow-ups that are still open, and add those to the backlog. Change nothing in `archive/`.

### Done when

The checker reports no errors that were not there before. No old name from the list above is left in the folder outside quoted text. The folder and the README have version `4`.
