# Spec: Progress, tech siblings, and Kind

Loaded on demand from [SKILL.md](SKILL.md). Section names are cited by the stage files.

## Progress

Folder Progress lives on `<slug>.md` frontmatter `progress` (Shared/R1 (root frontmatter keys), Shared/R2 (progress monotonic)). Ordinary create writes the starter root with Design at `progress: design` and `tech: pending`. A new write of `tech` is `pending` or `emitted`. Stages MUST NOT write `skipped` (Shared/R1 (tech values)). Values:

`progress: design | tech | plan | implementing | archived`

**Child root at create:** every feature or bugfix create — including `/spec create spec for` — writes starter `<slug>.md` at `progress: design`, `tech: pending`, with the sibling Design link and Source, and no `## Code scope`, no Phases, and no technical spec (SL1/R2 (create emit pair)). Do **not** create `<slug>.gate.md`, `<slug>.spec.md`, or `<slug>.plan.md` on new work (SL1/R1 (emitted filenames)). Active stages MUST NOT dual-read gate files, Depth, Present?, progress-on-design, or plan-overview Status as the status home (SL1/R3 (drop active dual read)). Finding those retired basenames on an active folder is a validator finding — not a silent fallback. Do not rewrite the corpus or `spec_docs/archive/`.

Instructions that say `Progress:` / `progress` mean the Progress home on root frontmatter for new work. Patch that write home in place. Do not append a second Progress line. Do not write Progress onto quiet Design (R3 (quiet design)).

Set it only when a stage gate is crossed. Writes are monotonic: set `progress` only when the current value is earlier than the target in the `design < tech < plan < implementing < archived` order; editing an earlier doc at a later stage does not move Progress backward.

**Phase status:** For new work once `## Phases` exists on the root (plan-or-later), per-phase Status lives in the Phases table Status column (Shared/R4 (phase status values)). Root frontmatter MUST NOT include `phase_status` (Shared/R1 (root frontmatter keys)). Implement patches Status on that table only; it MUST NOT write a separate `<slug>.plan.md` or mirror Status elsewhere (SL3/R3 (implement write home)). Promote to implementation phases extends the root in place with that table and packets ([stages/plan.md](stages/plan.md); SL2/R2 (extend in place)).

**Locked design (SL4/R1 (lock after design)):** Once `progress` is `tech`, `plan`, `implementing`, or `archived`, `<slug>.design.md` is locked. Routine tech promote, implementation-phases promote, implement, and archive MUST NOT silently edit it. On conflict, stop and offer only record a design deviation (root `## Design deviations`) or unlock-and-update with explicit approval; unlock leaves `progress` unchanged (SL4/R2 (conflict stop), SL4/R3 (design deviation record), D7 (unlock keeps progress)). After lock, new product or behaviour questions go under root `## Open questions` as `Qn (short name)` (root sequence); new technical or phase-blocking questions go under Tech `## Open questions` as `QTn (short name)` (Shared/R3 (post-lock product root), SL4/R4 (post promotion questions)). Locked Design MUST NOT gain new `QDn` items on the routine path.

An epic has no Progress line and no root file (D10 (no epic progress), R9 (epics gateless)). Do not add one. When `<slug>.epic.md` is present, do not use a missing Progress line to choose a stage. Stage detection matches that file first.

## Tech siblings

For new work, emit one unified technical sibling `<slug>.tech.md` (vertical slices or flat body). UI detail lives in optional per-slice or flat **UI** subsections inside that file — MUST NOT emit a separate `<slug>.ui.md` or fold tech/UI into Design **Technical notes**.

On new work, a new write of root `tech` is `pending` (design-only, no `.tech.md`) or `emitted` (`.tech.md` written) (Shared/R1 (tech values)). Stages MUST NOT write `skipped`. A stored `skipped` on an older folder means the technical spec was not written: `/spec next` and implement offer writing that file and do not start a phase. After that write, set `tech: emitted` and leave `progress` unchanged when it is already `plan` or later (SL1/R3 (skipped is resume)). MUST NOT encode skip-tech as a Flow checklist (SL2/R3 (no flow checklist)). After an ordinary promote from `design`, set `tech: emitted`, `progress: tech` (monotonic), and refresh the root Tech sibling link to `./<slug>.tech.md`. Quiet Design MUST NOT carry Kind, Epic, Depends on, Source, tracker FK YAML, Progress, tech, Doc index, or **Technical notes (folded)** (R3 (quiet design)).

New folders MUST NOT write a Depth line or a Present? table. Do not pick lite / standard / full as the sibling contract for new work. An epic has no root, no `tech` key, and does not emit a plan or tech sibling.

A child written by create spec for an epic stops at `progress: design` with quiet `<child>.design.md` plus a design-stage starter root (epic, depends_on, `tech: pending`; no `## Code scope`). No tech sibling and no Phases in that turn (SL1/R2 (create emit pair)). Ordinary create stays standalone: do not expand or attach to an existing epic unless the user explicitly asks (R11 (no auto epic expand)).

## Kind

New work stores Kind on `<slug>.md` frontmatter `kind` (Shared/R1 (root frontmatter keys)). Quiet Design does not carry a Kind body line.

`kind: feature | bugfix`

An epic is not that file. `<slug>.epic.md` carries `Kind: epic` and omits Progress, tech, and a root file (D6 (omit depth), D10 (no epic progress), R9 (epics gateless)). It also omits a file-level Depends on. Each suggested spec is its own section, numbered `S1 (short name)`, with its own Depends on. Tasks stay under `## Tasks`.

Missing Kind on an older folder → treat as `feature`. A folder that has `<slug>.epic.md` is an epic, not a missing-Kind feature. Set Kind once at create; change it only when the user asks. Create MUST NOT rewrite older folders only to add Kind.

- **feature** (default) — today's shape: `## Proposal`, `## Out of scope`, and **User journeys** stay required; omit **Work split** on Design.
- **bugfix** — omit **User journeys** and **Work split**; emit **Problem and expected behaviour** with **Current behaviour**, **Expected behaviour**, **Unchanged behaviour**, and a plain-language **Cause**. Tech sibling emit follows the same root `tech` + `.tech.md` rules as feature.
- **epic** — `<slug>.epic.md` only. Not an implementable spec. No Progress line and no root. Create writes that file from [stages/create-spec.md](stages/create-spec.md) › Write branch by Kind.

Kind resolution at create: see [stages/create-spec.md](stages/create-spec.md) › Kind resolution.
