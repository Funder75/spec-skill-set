# Gate and plan redesign

## Proposal

- **What:** Retire the separate gate file, turn the root spec file into a progressive control plane and execution plan, rename the stakeholder design file to reflect its role, and lock design once promoted with explicit deviation handling.
- **Why:** After merging technical and interface specs into one optional technical document and retiring depth and presence tables, the separate gate file creates extra file overhead, duplicates phase tables across two files, splits execution updates across two files, and hides the skip-tech decision inside a decorative checklist.

Each feature or bugfix folder moves to at most three core markdown documents: a primary root file carrying folder metadata, scope, and later implementation phases; a quiet stakeholder design overview locked after promotion; and an optional unified technical spec. Moving all control-plane metadata and phase tracking into one progressive root file removes cross-file duplication and lets implementation update a single file.

- **Who and when:** Spec authors and AI coding agents creating, promoting, planning phases, implementing, auditing, or archiving a feature or bugfix folder.

## Out of scope

- Rewriting existing archived folders under `spec_docs/archive/`.
- Building an automated `/spec update` command or skill-version migration for older active folders (later).
- Redesigning how open questions are structured across design and technical documents (later).
- Splitting the single `/spec` skill into separate slash-command skills or rebranding the plugin (later).
- Adding generic issue-tracker backends beyond Linear, or changing Linear's external issue and project schema. Only repo-side pointer storage and phase-existence triggers adapt.
- Changing the single-file gateless epic overview (`<slug>.epic.md`) or the unified vertical technical spec (`<slug>.tech.md`) structure.

## Goals and acceptance criteria

**In short:** Retire the gate file, make the root file the single progressive control plane and execution plan, lock promoted design, and align routing, Linear sync, validation, and documentation.

### G1 (retire gate file) — Feature and bugfix folders use at most three core markdown files

- New feature and bugfix folders contain `<slug>.md` (root control plane and execution plan), `<slug>.design.md` (quiet stakeholder design), and optional `<slug>.tech.md` (unified technical spec), plus optional `<slug>.wire.html` (advisory Chalk wireframe).
- Active stages never create `<slug>.gate.md`, `<slug>.spec.md`, or `<slug>.plan.md`.
- Legacy dual-read rules for gate files, presence tables, depth lines, progress-on-design, and separate plan-overview status tables are removed from active stages and validation per D3 (drop legacy dual read).
- Existing archived folders under `spec_docs/archive/` remain untouched.

### G2 (progressive root file) — The root file starts compact at create and extends with implementation phases later

- Every feature and bugfix create (standalone or epic child) writes `<slug>.design.md` and a compact starter `<slug>.md` in the same turn.
- Starter `<slug>.md` stores YAML frontmatter (`kind`, `epic`, `depends_on`, `work_item`, `tracker_spec_url`, `progress`, and `tech`), links to sibling documents (`Design` and optional `Tech`), `## Source`, and `## Code scope`.
- Explicit frontmatter `tech` holds `pending`, `emitted`, or `skipped`, replacing the decorative flow checklist and its skip-tech marker per D2 (single phases table).
- For a lean packet (skipping technical docs at create), `<slug>.md` is written already extended with implementation phases at `progress: plan` and `tech: skipped`.
- Running **promote to implementation phases** extends `<slug>.md` in place with pre-flight items (when needed), `## Phases`, prerequisites (when needed), and phase packets without wiping frontmatter, sibling links, source provenance, or code scope, and advances `progress` to `plan` per D5 (implementation phases stage).

### G3 (single phase home) — Phase metadata and execution state live once inside the root file

- A single `## Phases` table inside `<slug>.md` holds `Phase`, `Name`, `Status`, `Tier`, `Close`, `Depends on`, `Combinable with`, and `Tracker phase` per D2 (single phases table).
- The separate `## Progress overview` table and frontmatter `phase_status` map are removed.
- Individual phase packets inside `<slug>.md` drop duplicated `Tier`, `Close`, and `Tracker phase` headers and keep only a one-line `Tier reason` when helpful.
- Every phase execution edit during implementation (status transitions, scenario and done-when checkboxes, close-out evidence, `Ran while awaiting`, follow-ups, and tracker phase links) modifies only `<slug>.md`.
- The validator enforces consistency between the single `## Phases` table, phase packets, scenario checks, gates, pre-flight answers, and locked-design file rules.

### G4 (locked design baseline) — Promoting past design locks the design overview and makes deviations explicit

- Once `progress` on `<slug>.md` moves past `design` (`tech`, `plan`, `implementing`, or `archived`), `<slug>.design.md` is locked as the accepted stakeholder baseline.
- Routine technical promotion, phase planning, implementation, and archiving never silently edit `<slug>.design.md`.
- When later work discovers a conflict with locked design, the agent stops and offers two explicit choices:
  - **Record a design deviation.** Keep `<slug>.design.md` unchanged and add a structured entry under `## Design deviations` in `<slug>.md` naming what departed, why, and which goal, journey, or behaviour it affects.
  - **Unlock and update design.** With explicit person approval, amend `<slug>.design.md`, update dependent siblings in the same session, and remind the author to refresh Linear if linked.
- Open questions discovered after design is locked are recorded under `## Open questions` in `<slug>.md`, continuing the design question numbering so `<slug>.design.md` stays strictly read-only per D6 (post promotion questions).

### G5 (consistent workflow and tracker hooks) — Routing, Linear sync, audit, validator, and docs match the new model

- Stage detection, `/spec next`, and audit resolve folder progress, tech state, and phase status from `<slug>.md` alone (matching `<slug>.epic.md` first for epics).
- Linear tracker-phase hooks check whether `## Phases` exists in `<slug>.md` rather than mere file existence, so starter `<slug>.md` files at design remain a no-op for tracker phases.
- Linear description sync (`Full` and `Abstract`) mirrors `<slug>.design.md`, while durable tracker foreign keys and tracker phase links live in `<slug>.md`.
- Skill stages, templates, validator, validator fixtures, project README, and spec-docs README reflect the retired gate file, new filenames, progressive root file, implementation-phases stage name, and locked-design rules.

## User journeys

**In short:** Four journeys cover standard creation through archive, lean skip-tech creation, handling a design conflict after promotion, and folder inspection and validation.

### Create and promote a standard feature or bugfix

Starting point: A spec author starts a new feature or bugfix folder from chat or a work item.

1. The author runs create and approves the design shape in chat.
2. The agent creates `<slug>.design.md` (quiet stakeholder design) and a compact starter `<slug>.md` (frontmatter at `progress: design` and `tech: pending`, sibling link to design, source, and code scope).
3. The author reviews `<slug>.design.md` and promotes to technical specs.
4. The agent writes `<slug>.tech.md`, updates `<slug>.md` with `progress: tech`, `tech: emitted`, and the technical spec link; `<slug>.design.md` is now locked.
5. After reviewing technical specs, the author promotes to implementation phases.
6. The agent extends `<slug>.md` in place with pre-flight items (if needed), the single `## Phases` table, and phase packets, and sets `progress: plan`.
7. During implementation, each phase transition, checkbox tick, and close-out note updates only `<slug>.md` until all phases are done or deferred and the folder is archived.

End state: The finished folder moves to `archive/<slug>/` with `progress: archived` on `<slug>.md` and an unchanged approved design baseline (plus any recorded design deviations).

Goes wrong when:

- Starter `<slug>.md` triggers Linear tracker-phase creation before phases exist; prevented by G5 (consistent workflow and tracker hooks).
- Phase metadata drifts between overview and packet headers; prevented by G3 (single phase home).

Covers: G1 (retire gate file), G2 (progressive root file), G3 (single phase home), G4 (locked design baseline), G5 (consistent workflow and tracker hooks).

### Create a lean packet or skip technical specs

Starting point: A spec author has a small, local change that does not need a technical spec.

1. For a lean packet at create, the author approves the packet once in chat, and the agent writes `<slug>.design.md` plus an extended `<slug>.md` (`progress: plan`, `tech: skipped`, single `## Phases` table, and thin phase packet).
2. For a design-only folder that later skips technical specs at promote, the author accepts the skip proposal, and the agent sets `tech: skipped` in `<slug>.md` frontmatter without writing `<slug>.tech.md`.
3. Next-step routing sees `tech: skipped` with `progress: design` and offers **promote to implementation phases** directly.

End state: The folder contains only `<slug>.md` and `<slug>.design.md`, with no decorative flow checklist and no ambiguity about why technical docs are absent.

Goes wrong when:

- Next-step routing repeatedly offers technical promotion after tech was skipped; prevented by G2 (progressive root file) and G5 (consistent workflow and tracker hooks).

Covers: G1 (retire gate file), G2 (progressive root file), G5 (consistent workflow and tracker hooks).

### Handle a design conflict after promotion

Starting point: While drafting technical specs, planning implementation phases, or implementing a phase, the agent discovers that a technical or code constraint conflicts with locked `<slug>.design.md`.

1. The agent stops instead of silently editing `<slug>.design.md` or drifting without a record.
2. The agent explains the mismatch and asks the author to choose between recording a design deviation in `<slug>.md` or unlocking and updating `<slug>.design.md`.
3. If the author chooses a deviation, `<slug>.design.md` remains untouched and the agent adds a dated entry under `## Design deviations` in `<slug>.md` citing the affected goal, journey, or behaviour.
4. If the author chooses to unlock and update design, the agent amends `<slug>.design.md`, updates affected siblings in the same session, and flags Linear description refresh if linked.
5. If later work discovers a brand-new open question rather than a contradiction, the agent logs it under `## Open questions` in `<slug>.md` without editing locked `<slug>.design.md`.

End state: The folder preserves an honest record of either the frozen design plus explicit deviations or a consciously updated design baseline.

Goes wrong when:

- An implementer quietly builds something different from design with no visible deviation; prevented by G4 (locked design baseline).
- A post-promotion question silently modifies locked design; prevented by G4 (locked design baseline).

Covers: G4 (locked design baseline).

### Inspect and validate a folder

Starting point: An author or agent runs `/spec next`, audits a folder, or runs the mechanical validator on an active folder.

1. Routing opens only `<slug>.md` to determine folder stage, tech state, and per-phase status.
2. The validator checks `<slug>.md` and `<slug>.design.md` (and `<slug>.tech.md` when present), verifying single-table phase consistency, required frontmatter keys, and clean sibling naming.
3. If an active folder still contains retired legacy filenames, the validator reports a clear finding instead of silently dual-reading conflicting files.

End state: One file answers where a folder stands, and mechanical validation checks one canonical structure.

Goes wrong when:

- Validation checks one file's table while execution reads another's; prevented by G3 (single phase home) and G5 (consistent workflow and tracker hooks).

Covers: G1 (retire gate file), G3 (single phase home), G5 (consistent workflow and tracker hooks).

## Problem and current behaviour

**In short:** Retiring depth, presence tables, and split technical siblings left the gate file overlapping heavily with the implementation plan.

- **Extra file without its original job.** The gate file originally held depth and a multi-row presence table for logic, contracts, and interface docs. With those retired, a two-doc feature still requires a third control-plane file.
- **Repeated phase metadata.** The gate `## Phases` table, the plan `## Progress overview` table, and per-phase headers repeat tier, close, dependencies, combinable siblings, and tracker phase links two to three times.
- **Split execution writes.** During implementation, phase status lives in gate frontmatter while done-when ticks, scenario ticks, close-out notes, pre-flight answers, and `Ran while awaiting` live in the plan file.
- **Overloaded flow checklist.** The flow checklist is documented as glance-only, yet its skip-tech text is parsed for routing and formatted inconsistently across stages.
- **Ambiguous primary filename.** Naming the stakeholder design file `<slug>.spec.md` leaves it unclear which file is the folder's operational root once design is approved.

## Constraints

- **Preserve:** Quiet stakeholder design (no frontmatter, routing metadata, or code-path tables on `<slug>.design.md`), single-file gateless epics (`<slug>.epic.md`), multi-tree and per-tree slug uniqueness rules, serial phase implementation, and Portable Operating System Interface (POSIX) `sh` and `awk` compatibility for the validator script.
- **Archive untouched:** Existing folders under `spec_docs/archive/` must not be rewritten or broken by active-folder changes.
- **Storage format:** All persisted folder state stays in Markdown and YAML frontmatter with no separate JSON or YAML sidecar file per D4 (markdown yaml only).

## Decisions

**In short:** Eight decisions settle the retired gate file, new filenames, single phases table, clean cut on legacy dual-read, stage naming, post-promotion questions, unlock progress, and archive indifference.

### D1 (retire gate into root) — Replace the gate and plan files with one progressive `<slug>.md` and rename design to `<slug>.design.md`

- **Date:** 2026-12-03 · **Area:** Folder layout and filenames
- **Why:** Eliminates the fourth file, makes `<slug>.md` the unmistakable root entry point (with sibling links at the top), keeps `<slug>.design.md` quiet and lockable, and keeps naming brand-neutral.
- **Rejected:** Keeping a slim `.gate.md` alongside `.plan.md` (still four files); putting frontmatter and code scope on `.spec.md` (breaks quiet locked design); keeping `.plan.md` at design time (confusing filename before phases exist).

### D2 (single phases table) — Drop `## Flow` and keep `Status` directly in one `## Phases` table inside `<slug>.md`

- **Date:** 2026-12-03 · **Area:** Progress and phase state
- **Why:** Removes the redundant flow checklist, replaces fragile skip-tech prose parsing with explicit frontmatter `tech: pending | emitted | skipped`, and eliminates duplicate phase tables and frontmatter `phase_status` drift by keeping status directly in `## Phases`.
- **Rejected:** Keeping `phase_status` in YAML frontmatter separate from `## Phases`; keeping `## Flow` checkboxes alongside frontmatter `progress`.

### D3 (drop legacy dual read) — Remove legacy gate, depth, presence, and progress-on-design dual-read from active stages and validator

- **Date:** 2026-12-03 · **Area:** Compatibility and maintenance
- **Why:** Simplifies skill instructions and validator logic around one clean model; `spec_docs/archive/` stays untouched and any older active folders update manually or via a future `/spec update` command.
- **Rejected:** Maintaining multi-generation dual-read rules across stages and validator indefinitely.

### D4 (markdown yaml only) — Persist all folder metadata and state in Markdown and YAML frontmatter

- **Date:** 2026-12-03 · **Area:** Persistence format
- **Why:** Keeps folders human-readable in editors and pull requests and avoids adding new parsers beyond POSIX shell and `awk` in validation.
- **Rejected:** Adding a separate structured JSON or YAML state sidecar file.

### D5 (implementation phases stage) — Name the phase-population stage "promote to implementation phases" while keeping `progress: plan`

- **Date:** 2026-12-03 · **Area:** Lifecycle wording
- **Why:** Clearly describes extending starter `<slug>.md` with `## Phases` and phase packets, while preserving the compact five-value lifecycle (`design`, `tech`, `plan`, `implementing`, `archived`) and existing Linear progress-map conventions.
- **Rejected:** Renaming the progress token to `phases` (unnecessary churn for progress maps); keeping "promote to implementation plan" without clarifying the progressive root file.

### D6 (post promotion questions) — Record post-promotion open questions in `<slug>.md` to keep locked design strictly read-only

- **Date:** 2026-12-03 · **Area:** Locked design and open questions
- **Why:** Preserves a strict read-only lock on `<slug>.design.md` after promotion without blocking later stages from logging newly discovered questions until the separate open-questions redesign spec lands.
- **Rejected:** Asking to unlock `<slug>.design.md` every time technical or implementation work surfaces a new open question.

### D7 (unlock keeps progress) — Unlocking locked design leaves `progress` at its current value

- **Date:** 2026-12-03 · **Area:** Locked design and progress
- **Why:** An approved design amendment is a content fix, not a lifecycle rewind. Re-promoting from `design` would force redundant tech or phases work and confuse `/spec next`.
- **Rejected:** Temporarily moving `progress` back to `design` until the author re-promotes.

### D8 (archive out of scope) — Do not define or retain validator behaviour for `spec_docs/archive/`

- **Date:** 2026-12-03 · **Area:** Compatibility and validation
- **Why:** Archive stays untouched. This redesign only needs a clean active-folder model. Keeping dual-read or special archive validate paths only to inspect finished folders adds cost with no product value.
- **Rejected:** Dual-reading legacy archive shapes in the validator; treating archive validate as an acceptance goal for this feature.

## Glossary

- **Root spec file (`<slug>.md`):** Primary file of a feature or bugfix folder. Starts compact at create with folder metadata, sibling links, source, and code scope, and extends in place with implementation phases later.
- **Design overview (`<slug>.design.md`):** Quiet stakeholder-facing design baseline. Locked once folder progress moves past `design`.
- **Implementation phases:** The stage (verb: **promote to implementation phases**) that extends starter `<slug>.md` with `## Pre-flight`, `## Phases`, and phase packets, advancing `progress` to `plan`.
- **Design deviation:** A dated record under `## Design deviations` in `<slug>.md` documenting an intentional departure from locked `<slug>.design.md` without rewriting the frozen design baseline.
