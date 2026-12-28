# Spec: Spec docs

Loaded on demand from [SKILL.md](SKILL.md). Section names are cited by the stage files.

## Spec docs

`{{…}}` is fill-in. HTML comments in the templates are author guidance — strip them when writing the doc.

**Trees and folder identity (G1 (multi tree), R3 (path identity)).** A repo MAY have more than one `spec_docs` tree at once (repo-root and package trees). Folder identity is the full repo-relative path `…/spec_docs/<slug>/` under the home tree — not a bare slug alone, and not a separate home field that can disagree with that path. When only one tree exists (typical single-root repo), today’s root `spec_docs/<slug>/` is that path and needs no new home ask (R1 (multi tree)). When more than one tree exists, resume, Stage detection, citations, and later stages prefer the full path; if the author gives only a bare slug and more than one tree has that folder, ask which full path before opening.

**Same-tree epic (R6 (same tree epic), D2 (same-tree epic)).** Epic and child folders MUST share one home tree. `/spec create spec for` writes the child under the epic’s tree only and refuses a different tree. Archive Status and epic frontmatter resolution for a child look only inside that child’s home tree (active, then that tree’s `archive/`), not every tree. Frontmatter `epic` MAY stay a bare slug within one tree; body `**Epic:**`, Source, and tracker link-back use the full folder path when more than one tree exists (R3 (path identity)).

**Per-tree slugs (G4 (per-tree slugs), R4 (per tree slugs)).** A slug MUST be unique within its home tree and that tree’s `archive/` only. The same slug in another tree MUST NOT block create. Validate keeps slug and sibling checks scoped to the tree that owns the folder (`SPEC_DOCS=$(dirname folder)` including the archive parent walk) — no global cross-tree slug registry.

**D1 (role map) — emitted filenames under `…/spec_docs/<slug>/`** (SL1/R1 (emitted filenames), G1 (slug prefix), G2 (short roles)). Stages and helpers cite this map; do not invent a second table.

| Role | Emitted filename |
| ---- | ---------------- |
| Progressive root | `<slug>.md` — from [templates/root.md](templates/root.md): frontmatter `kind` / `epic` / `depends_on` / tracker FKs / `progress` / `tech` / `schema_version` (no `phase_status`); starter body has Design (and Tech when emitted) sibling links and Source only — MUST NOT emit `## Stages`, an empty `# Implementation plan` placeholder, `## Flow`, or `## Code scope` (SL2/R3 (no flow checklist)); every feature/bugfix create writes it with Design at `progress: design`, `tech: pending`, and `schema_version` from [SCHEMA_VERSION](SCHEMA_VERSION) (SL1/R2 (create emit pair)); tech promote sets `tech: emitted` and the Tech link, and sets Progress to `tech` only from `design`; promote to implementation phases extends in place with `# Implementation plan`, `## Phases` (Status column), and packets (no separate plan file); epics have no root and MUST NOT carry a folder schema stamp |
| Design overview | `<slug>.design.md` — from [templates/design.md](templates/design.md): quiet stakeholder Design (Proposal / Out of scope / goals / journeys or behaviour); no Kind / Epic / Depends / Source headers, no tracker FK YAML, no Progress / tech / Doc index (R3 (quiet design)) |
| Epic overview | `<slug>.epic.md` |
| Technical (unified) | `<slug>.tech.md` — promote always writes it and sets `tech: emitted`. A stored `skipped` has no file until that write. Stages do not write `skipped` |
| UI (historical) | `<slug>.ui.md` — older folders only; new work keeps UI in `<slug>.tech.md` subsections |
| Business rules (historical) | `<slug>.logic.md` — older folders only; no new seed |
| Types / API / storage (historical) | `<slug>.contracts.md` — older folders only; no new seed |
| Legacy data | `<slug>.data.md` — only when that folder already used `data.md` and a person renamed it |

Active stages MUST NOT create `<slug>.gate.md`, `<slug>.spec.md`, or `<slug>.plan.md` (G1 (retire gate file), SL1/R1 (emitted filenames)). Finding a retired basename in an active folder is a validator finding later — not a silent fallback for new work (SL1/R3 (drop active dual read)).

An epic folder uses the epic overview instead of Design + root. Create does not emit a root, tech sibling, or phases for it (D2 (epic filename)). New epic folder slugs end with `-epic` ([stages/create-spec.md](stages/create-spec.md) › Slug); older folders without that suffix stay valid and are not auto-renamed.

New work creates, reads, and updates only the active names above (G4 (skill resolves)). New tech emits use `<slug>.tech.md` only — MUST NOT emit new `.logic.md` / `.contracts.md`. A folder MUST NOT mix `<slug>.tech.md` with `<slug>.logic.md` or `<slug>.contracts.md`. Do not dual-read or dual-write bare basenames for new work. Do not auto-rename existing bare folders (R4 (no auto migrate)). Template *seed* files under `templates/` keep unprefixed basenames (`root.md`, `design.md`, `tech.md`, `epic.md`); only emitted path text uses the map above.

The binding file list is each **Lands in** line in `<slug>.tech.md` (Shared/R2 (one file contract)). A phase, brief, tracker body, or root section must not add a second file list. An older root may still contain `## Code scope`. That section is not the contract once `<slug>.tech.md` exists, and an older packet file list is not the contract either. Do not bulk-delete those sections. Binding: goals, rules, acceptance scenarios, Done when, Close, Gates, field tables, and a sketch next to the type it clarifies. Advisory: phase **Approach** when present, diagrams, and optional Chalk wireframe HTML (`<slug>.wire.html`). A phase that edits a different file than its **Lands in** line records that departure in **Close-out**. A deviation from advisory text is recorded there too.

Templates are a starting shape. When promoting to tech specs, skip a section that does not apply, or replace it when another shape fits the feature better. Binding facts stay; the heading does not.

Tables (binding): a cell holds a name, ID, status, value, or path, in about 10 words. Anything longer goes in a per-item list. Goals, decisions, open questions, glossary, acceptance scenarios, risks, and external contracts are lists, not tables.

Tech docs (when emitted): `<slug>.tech.md` only (unified vertical with optional UI subsections; see [stages/tech-specs.md](stages/tech-specs.md) › Sibling emit bar). Historical folders may still carry `<slug>.ui.md`, `<slug>.logic.md` / `<slug>.contracts.md` (dual-read). An older folder may still have bare `data.md` until a person renames; do not rename it as a side effect. After a hand rename that sibling is `<slug>.data.md`.

IDs: `G` goals, `R` rules (flat or scoped), `SL` slices, `A<phase>.<n>` acceptance scenarios, `D` decisions, open questions by home (`QD` Design, `QT` Tech, `Q` root), and `S` suggested specs in `<slug>.epic.md`. Define and cite `G`, `D`, open questions, and `S` as `G1 (short name)`: a 2–4 word lowercase name in parentheses. Rule and slice forms (R8 (scoped rule ids)):

- Flat rules: `R1 (short name)` — collapsed single-slice tech and historical `.logic.md` (and historical Design **Technical notes** folds dual-read)
- Slice headings: `SL1 (short name)` onward in multi-slice `<slug>.tech.md`
- Slice-local rules: `SL1/R1 (short name)` onward
- Shared rules: `Shared/R1 (short name)` onward

Every citation uses the full form, including cites inside the owning slice; a bare `G1`, `S3`, `QD1`, `QT1`, `Q1`, `SL1/R1`, or `Shared/R1` without its short name is a defect. Never reuse a number within an identity key (different slices MAY each start local rules at one; open-question homes each have their own sequence). Open questions use a home prefix: `QDn (short name)` in Design, `QTn (short name)` in Tech, `Qn (short name)` in root — each home numbers independently (do not share one sequence across Design, Tech, and root). Renaming updates every citation in the folder (R15 (id rename on restructure)). `A2.1` keeps its form. Decisions live in `<slug>.design.md`, as lists with no index table. Design **Open questions** record product or behaviour forks only — **Priority** and **Owner**, no phase **Blocks** field. Tech MAY hold an optional Blocks-style **Open questions** section (**Priority**, **Blocks**, **Owner**); omit when empty (SL2/R1 (tech may hold questions)). A long Design **Open questions** list at design is normal. Set **Priority** to `high` when the answer would change later specs, later phases, or other goals; otherwise `—`. Resolve `> **Open:** …` by the prefix: `QDn` → `<slug>.design.md`, `QTn` → `<slug>.tech.md` when present, `Qn` → root `## Open questions` when present (Shared/R2 (open cite resolve)). Suggested specs are sections in the epic, not rows in a dependency table.

`<slug>.design.md` has separate **Notes** (context, no action needed) and **Concerns** (needs a decision or a change; states what goes wrong if left). Omit either when empty.

`[SUGGESTION: …]` is an unaccepted draft. Remove the marker when the user accepts the text. Do not extend the root with implementation phases while `<slug>.design.md` still contains one.
