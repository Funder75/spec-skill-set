# Vertical technical spec

> **Supersession:** Present?, Design fold homes, and a separate UI sibling for new work are superseded by [`merge-ui-into-tech`](../merge-ui-into-tech/merge-ui-into-tech.spec.md). This folder’s `.logic.md` / `.contracts.md` stay historical for this epic; do not treat its Present?/`ui` rules as current skill doctrine.

## Proposal

- **What:** Replace separate business-logic and contracts documents with one vertically sliced technical specification, and align planning, execution, validation, and audit guidance around slices.
- **Why:** Splitting one capability across horizontal layers and multiple files forces reviewers to jump back and forth, slows mid-flight edits, fragments agent line-range reads, and hides poor architectural boundaries until implementation.

Design documents and implementation plans recently shifted to leaner, audience-first structures with exact line-range handoffs. Technical documents still split each capability across a business-logic file and a layered contracts file, causing internal duplication, cross-file drift, and dozens of scattered links per implementation phase. Grouping rules, shapes, interfaces, local storage, and errors into self-contained vertical slices — backed by a shared spine and an optional cross-cutting boundary footer — matches how developers build a mental model and surfaces weak seams before coding starts.

- **Who and when:** Spec authors promoting Design to a technical document, iterating on requirements mid-flight, writing implementation plans, executing serial phases, or auditing a spec folder.

## Out of scope

- Overhauling the user interface (UI) technical template (later) — see D6 (defer ui template).
- Rewriting archived or untouched historical spec folders that use business-logic, contracts, or legacy data siblings.
- Adding mechanical validator heading bans for technical templates (templates remain starting shapes; slicing and structure judgment stays in the audit checklist).
- Changing folder gate control-plane fields or serial dispatch brief mechanics beyond updating sibling presence rows and preferring contiguous slice-level line-range citations.

## Goals and acceptance criteria

**In short:** Five goals introduce the unified vertical technical template, define slicing heuristics and bad-slice smells, keep rules strictly additive with slice-scoped citations, align planning and serial execution around slices, and migrate workflow roles while keeping historical folders readable.

### G1 (unified vertical template) — One vertical technical template replaces separate logic and contracts templates

- A single technical seed template replaces the separate business-logic and contracts templates and emits one technical document per feature or bugfix when promoted.
- The template uses three zones: **Shared / Generalised** (only items used by two or more slices; omitted when empty), **Vertical Slices** (each holding its own additive rules, local shapes, kind-tagged interfaces, local state or storage, flows or states, and error tables, omitting unused subsections), and optional **Cross-cutting boundaries and rollout** (multi-slice schemas or migrations, security, privileges, secrets, build or packaging contracts, and rollout compatibility).
- An optional compact **System footprint** list opens the document only when two or more external, persistence, security, or packaging boundaries change, pointing each boundary to its owning slice so reviewers can audit boundaries in one pass without duplicating fields.
- Single-concern features use adaptive collapse: omit slice wrappers and write one flat vertical document instead of forcing artificial slices.
- The template drops top summary sections, emitted emit-reason callouts, leaked stack-notes prose, and redundant summary tables, and uses adaptive, language-neutral shape tables with advisory code sketches only when a flat table cannot express the shape cleanly.

### G2 (slicing methodology) — Explicit slicing heuristics and bad-slice smells catch poor boundaries before planning

- Promotion guidance and template notes define four cohesion tests for slice boundaries: reason-to-change locality, data or lifecycle ownership, a short one-sentence boundary without unrelated extras, and independent readability from **Shared** plus that single slice.
- Promotion guidance enforces the shared promotion rule: keep every type, helper, state atom, storage key, and invariant inside one slice until a second slice touches it.
- Explicit anti-patterns forbid slicing one-for-one by Design goals, one-for-one by source file path, or by horizontal technical layers, and target two to six slices whenever a feature splits beyond a single slice.
- Promotion guidance and the audit checklist include a **Bad slice smells** diagnostic flagging chatty cross-slice citations, an oversized shared section (over half the document), a god slice combining unrelated boundaries, an empty goal-wrapper slice, and excessive slice counts (over six slices), so poor seams are fixed during technical review before planning.

### G3 (additive rules and scoped ids) — Rules stay strictly additive and support slice-scoped citations

- Design goals are already binding; promotion, template, and audit guidance forbid creating a rule or wrapper slice solely to reword a Design goal in mandatory language or to attach file paths (which live on gate code scope and plan deliverables or approach).
- Rules that elaborate a Design goal cite it with a refinement pointer — a full-form `see G<n> (short name)` cite — and state only the technical delta (invariants, precedence, calculations, concurrency or ordering constraints, state guards, or non-obvious edge cases); slices with no additive domain invariants omit rules entirely.
- Slice headings use `SL<n> (short name)` onward, slice-local rules use `SL<n>/R<m> (short name)` onward, and shared rules use `Shared/R<m> (short name)` onward; flat `R<m> (short name)` remains valid for collapsed single-slice technical documents, folded notes, and historical logic files.
- The mechanical validator recognizes compound slice-scoped and shared rule identifiers (`SL<n>`, `SL<n>/R<m>`, `Shared/R<m>`) as distinct identities with full-form citation checks, without raising false reuse errors when different slices each start their local rule sequence at one, while remaining backward compatible with flat identifiers.

### G4 (plan and implement alignment) — Plans, design quality, and serial execution align around vertical slices

- Plan creation guidance uses slices as planning inputs, not a forced one-phase-per-slice map. Phase sizing still prefers as few phases as safely possible: combine small or coupled slices into one phase by default; split only for verification or human-close boundaries.
- When one slice needs more than one implement session, the plan uses dotted sub-phase ids under that slice (`1.1`, `1.2`, spoken “phase 1.1”) instead of inventing unrelated top-level phases. Integer phase ids stay the default when no split is needed.
- **Shared** lands with the first phase that exercises it rather than as an unverifiable types-only phase.
- Phase read-first lists cite whole contiguous slices (**Shared** plus the target slice or slices) so serial execution resolves a small number of contiguous line ranges instead of dozens of scattered anchors.
- Phase goals state the concrete delivery increment rather than paraphrasing Design goals or rules; phase coverage cites Design goals for product outcomes plus slices and additive rules; phase approach focuses on per-file wiring, symbol landing, and one-line full-identifier reminders without duplicating shape sketches already owned by the cited slice.
- Cross-cutting boundaries and rollout in the technical document feed directly into plan pre-flight items, human-close checks, and sign-off dependencies. Historical, folded, flat, or `not needed` tech keeps today’s plan and gate rules until a vertical tech sibling is present.
- Design quality and audit checklists verify that every technical slice is covered by at least one phase (or dotted sub-phase) and that every cross-cutting migration, secret, authentication, or stored-data boundary maps to a pre-flight item, ask-before stop, or human gate.

### G5 (workflow and role migration) — Skill roles, gate presence, folded notes, and docs migrate cleanly without breaking historical folders

- The skill role map, technical promotion emit bar, and folder gate presence table replace separate logic and contracts rows with one technical document role alongside the separate UI sibling role.
- Folded technical notes on Design align to two subsections (technical notes matching the standalone slice or flat layout, plus UI notes) so folding back or promoting requires no rewrite.
- Writing style, audit checklist, create-spec lean-packet references, and project overview guides reflect the unified technical role, slice-scoped identifiers, goal-to-rule anti-mirroring, and current gate control-plane ownership.
- The retired business-logic and contracts seed templates are removed, while existing and archived folders that carry business-logic, contracts, or legacy data siblings remain readable and valid with no corpus rewrite.

## User journeys

**In short:** Authors promote Design into vertical slices that expose bad seams early, iterate in one local slice, plan phases directly from slices, and hand implementers a few contiguous line ranges per phase.

### Author promotes Design to a vertical technical spec

Starting point: Design is accepted and the author promotes the folder to technical documentation.

1. Promotion evaluates Design against the unified technical emit bar and proposes presence values for the unified technical document and UI sibling with reasons in chat only.
2. When the technical document is approved, the author decomposes the technical surface using the four cohesion tests into two to six slices (or collapses to a flat single-slice layout for a single-concern feature), placing only items shared by two or more slices in **Shared**.
3. Before finishing review, the author checks the draft against the **Bad slice smells** diagnostic; if two slices cross-cite heavily or **Shared** dominates the document, they fix the boundary right there before planning begins.
4. Any multi-slice migrations, security boundaries, or rollout constraints land in **Cross-cutting boundaries and rollout**, with an optional **System footprint** list at the top when two or more boundaries change.

End state: Reviewers read one coherent technical mental model per slice, and weak architectural seams are caught before a plan or code exists.

Goes wrong when:

- Promotion slices one-for-one by Design goals or source files, or emits rules that merely reword Design goals — prevented by G2 (slicing methodology) and G3 (additive rules and scoped ids).
- Security, migration, or storage changes are hidden across slices with no cross-cutting summary — prevented by G1 (unified vertical template).

Covers: G1 (unified vertical template), G2 (slicing methodology), G3 (additive rules and scoped ids), G5 (workflow and role migration)

### Author iterates on a slice mid-flight

Starting point: A requirement or technical decision changes during review or implementation, affecting one capability.

1. The author opens the single owning slice in the technical document and updates its rule, shape, interface, local storage, or error rows in one place.
2. They do not need to synchronize separate logic and contracts files, top summary blocks, multi-layer summary tables, or duplicated interface sketches.
3. If the change causes a second slice to depend on a local shape or helper, the author promotes that item into **Shared** and renames any affected rule ids in the same edit. Folding or unfolding without changing structure can transfer layout as-is; converting flat rules into sliced or shared ids updates every citation in the folder in the same session.

End state: Requirement changes stay localized to one slice with minimal drift risk.

Goes wrong when:

- Updating one capability leaves stale contracts or rules in another section or file — prevented by G1 (unified vertical template) and G5 (workflow and role migration).

Covers: G1 (unified vertical template), G2 (slicing methodology), G5 (workflow and role migration)

### Planner creates an implementation plan from slices

Starting point: The vertical technical document is approved and the author promotes to an implementation plan.

1. The planner maps slices to outcome-based phases, combining small or tightly coupled slices by default, splitting one slice into dotted sub-phases (`1.1`, `1.2`) when verify or human-close needs it, and landing **Shared** alongside the first phase that exercises it.
2. The planner scans **Cross-cutting boundaries and rollout** to populate pre-flight items, human-close gates, and sign-off dependencies.
3. For each phase, the planner writes a delivery-increment goal, cites Design goals plus slices and additive rules in coverage, links **Shared** and the target slices in the read-first list, and writes per-file wiring steps in approach without re-pasting shape definitions.

End state: The plan has clean phase boundaries, few read-first links, and direct traceability from slices and cross-cutting boundaries to gates.

Goes wrong when:

- The planner creates an unverifiable shared-types-only phase, re-pastes contract shapes into approach, or misses a cross-cutting migration gate — prevented by G4 (plan and implement alignment).

Covers: G3 (additive rules and scoped ids), G4 (plan and implement alignment)

### Implementer executes a phase via contiguous slice reads

Starting point: Serial execution dispatches a phase whose read-first list links **Shared** and one or two target slices.

1. The orchestrator resolves a few contiguous inclusive line ranges for those linked sections and compiles concise just-in-time reminders using full scoped identifiers.
2. The worker reads those contiguous slices and gets the local rules, shapes, interfaces, validation, state or storage, and error behaviour together in one pass.
3. The worker follows per-file wiring in approach and verifies against the phase scenarios and gates without hunting across scattered files.

End state: Workers land each phase cleanly with full local context and fewer missed constraints.

Goes wrong when:

- Rules live in one file while the corresponding payload, storage key, or error mapping lives in scattered sections of another file — prevented by G1 (unified vertical template) and G4 (plan and implement alignment).

Covers: G1 (unified vertical template), G3 (additive rules and scoped ids), G4 (plan and implement alignment)

## Problem and current behaviour

**In short:** Real feature specs show that horizontal layering across separate logic and contracts files fragments coder mental models, multiplies drift during edits, and explodes phase read-first lists.

- **Scattered mental models.** Understanding one capability (such as preview overrides, credential storage, or intentional exit) requires jumping across two technical files and up to a dozen separate sections covering rules, workflows, types, commands, external contracts, state ownership, and persistence.
- **Internal and cross-file duplication.** The same data shape is often restated across types, commands, persistence tables, and plan approach sketches, while mid-flight decision changes drift between logic and contracts files.
- **Fragmented agent reads.** Implementation plans already slice phases vertically by outcome, so horizontal technical documents force a single phase to list ten to twenty-six scattered read-first anchors across multiple files.
- **Goal-to-rule mirroring.** Separating business logic encourages rewriting every Design goal one-for-one as a rule just to attach file paths or mandatory wording, and plans then paraphrase the same text a third time.
- **Hidden bad boundaries.** Sorting everything by technical layer hides tangled responsibilities until implementation, instead of revealing poor seams during technical review.
- **Stale audit checks.** Several audit checklist rows still expect legacy progress, depth, and document-index lines on Design instead of the folder gate.

## Constraints

- **Preserve:** Cite-once authoring across Design, Tech, and Plan; tiered agent-note markup (short agent-named callouts and dedicated agent subsections for tables or fences); diff-only change awareness with no changelog sections; folder gate ownership of code scope, progress, presence, and phase status; untouched archived and historical spec folders.
- **Security:** Never write secret values into shapes, interface examples, storage notes, footers, or error tables; record secret names only.

## Concerns

- **Poor slicing masquerading as vertical structure.** Vertical grouping requires domain decomposition judgment; an unguided author or agent may slice by Design goal, by source file, or too finely. If left unguarded: bad seams bake directly into the plan and implementation — enforce the four cohesion tests, anti-patterns, and **Bad slice smells** check under G2 (slicing methodology).
- **Cross-cutting audit blind spots.** Burying database migrations, external boundaries, secrets, or privileges inside feature slices makes security and schema reviews harder. If left unguarded: reviewers miss breaking schema or privilege changes — require **Cross-cutting boundaries and rollout** and the optional **System footprint** index under G1 (unified vertical template), and wire them into plan pre-flight and human gates under G4 (plan and implement alignment).
- **Validator identifier regressions.** Introducing slice-scoped rule identifiers alongside flat identifiers could break existing reuse or bare-citation checks if parsed naively. If left unguarded: valid vertical specs fail validation or real bare citations slip through — cover scoped, shared, and flat identifier cases with fixtures under G3 (additive rules and scoped ids).
- **Temporary UI template lag.** Deferring the UI template overhaul means technical promotion must keep UI-specific opener and emit-bar wording scoped while the unified technical template drops top summaries and emit-reason callouts. If left unclear: authors emitting a rare UI sibling hit conflicting guidance — scope UI wording explicitly under G5 (workflow and role migration) and D6 (defer ui template).

## Decisions

**In short:** Ten settled choices merge logic and contracts into one three-zone vertical technical document, name vertical sections Slices with scoped rule identifiers, ban goal-to-rule mirroring, drop technical chrome, defer the UI template overhaul, supersede the earlier unpromoted draft, keep historical folders horizontal until an explicit convert, keep today’s emit threshold, and refuse a forced one-phase-per-slice plan map.

### D1 (unified tech doc) — Merge business logic and contracts into one technical document

- **Date:** 2026-12-03 · **Area:** architecture
- **Why:** Splitting rules from data shapes, interfaces, and storage forces constant cross-file jumping, creates drift during mid-flight edits, and adds ceremony over whether a thin change belongs in logic or contracts. Removing the retired seed templates keeps the skill clean while historical folders remain dual-readable without migration.
- **Rejected:** Keep separate business-logic and contracts files with horizontal cleanup; keep two files with vertical grouping only inside contracts; keep retired templates on disk marked deprecated.

### D2 (vertical slice structure) — Organize the technical document into Shared, Vertical Slices, and Cross-cutting zones

- **Date:** 2026-12-03 · **Area:** templates
- **Why:** Grouping rules, shapes, interfaces, local storage, and errors by capability matches coder mental models, yields contiguous line-range slices for serial execution, and surfaces poor seams early, while Shared and Cross-cutting zones preserve reuse and security or migration auditability. Single-concern features collapse cleanly to a flat layout.
- **Rejected:** Keep horizontal layer buckets (`Data shapes`, `Interfaces`, `Storage`); force multi-slice headings on single-concern features.

### D3 (slice naming and ids) — Call vertical sections Slices with slice-scoped rule identifiers

- **Date:** 2026-12-03 · **Area:** conventions
- **Why:** "Slice" clearly signals a vertical cut without colliding with Design features (`Kind: feature`) or code modules; `SL<n> (short name)`, `SL<n>/R<m> (short name)`, and `Shared/R<m> (short name)` avoid collisions with epic suggested specs and audit findings, stay self-locating in plan citations, and avoid cascading renumbers across slices.
- **Rejected:** Name sections "Feature" or "Module"; use `S1` (collides with epic suggested specs) or `C1` (overlaps audit critical findings); keep globally sequential rule numbers across all slices.

### D4 (additive rules only) — Ban one-for-one goal-to-rule mirroring across Design, Tech, and Plan

- **Date:** 2026-12-03 · **Area:** workflow
- **Why:** Design goals are already binding and code paths belong on gate code scope and plan deliverables or approach. Restricting rules to additive technical invariants removes three-way restatement and lets data-only slices omit rules cleanly.
- **Rejected:** Generate a matching rule for every Design goal; merge technical specifications permanently into Design.

### D5 (drop tech chrome) — Drop top summary sections and emitted emit-reason callouts from technical documents

- **Date:** 2026-12-03 · **Area:** templates
- **Why:** Top summary bullets repeat primary slices within a few lines and drift during iteration, while emit-bar reasoning belongs in the promotion chat proposal and the folder gate presence table rather than as boilerplate at the top of every emitted document.
- **Rejected:** Keep required top summary sections or emitted emit-reason blockquotes on the unified technical template.

### D6 (defer ui template) — Overhaul the UI technical template in a separate spec

- **Date:** 2026-12-03 · **Area:** scope
- **Why:** The UI template is already vertically grouped by surface and has distinct interaction, state, copy, and accessibility concerns; keeping its overhaul separate focuses this spec on the unified vertical technical model and plan alignment.
- **Rejected:** Bundle a full UI template redesign into this spec.

### D7 (supersede logic overhaul) — Remove the unpromoted `logic-contracts-overhaul` draft

- **Date:** 2026-12-03 · **Area:** scope
- **Why:** `spec_docs/logic-contracts-overhaul/` was still an unpromoted design draft targeting the older two-file horizontal model; keeping both active specs on the same surface creates a direct sibling-spec conflict.
- **Rejected:** Keep both active folders in parallel; rewrite in place under the narrower `logic-contracts-overhaul` slug.

### D8 (convert on consent) — Historical tech stays horizontal until the author converts

- **Date:** 2026-12-03 · **Area:** workflow
- **Why:** Dual-read promises that in-flight and archived folders stay valid. Auto-converting on any promote or update touch would rewrite corpus the author did not ask to change, and mixing `.tech.md` with `.logic.md` or `.contracts.md` creates two tech sources of truth.
- **Rejected:** Convert on any promote/update touch; allow `.tech.md` alongside historical logic or contracts siblings; mix `tech` with `logic` / `contracts` Present? rows on one gate.

### D9 (keep emit threshold) — Unified tech emit keeps today’s threshold, not a looser bar

- **Date:** 2026-12-03 · **Area:** workflow
- **Why:** Fold-by-default still matters after the merge. Emitting on any single additive rule would create thin tech siblings stakeholders did not expect. Keeping “about three or more additive rules, a multi-step workflow, non-obvious transitions, **or** types / API / persistence beyond Design” preserves the current bar while unifying the sibling.
- **Rejected:** Emit `.tech.md` for any one additive rule; describe the new bar as tightened when the threshold is unchanged.

### D10 (slice phase cardinality) — Slices inform phases; never force one phase per slice

- **Date:** 2026-12-03 · **Area:** planning
- **Why:** Phase sizing already prefers as few reviewable outcomes as safely possible. A forced one-phase-per-slice map fights that rule and invents unverifiable seams. Combining slices is the default; splitting one slice into dotted sub-phases (`1.1`, `1.2`) covers verify or human-close boundaries without abandoning the slice as the Read first unit.
- **Rejected:** Default to one phase per slice; forbid multiple phases covering one slice; invent a Shared-only phase for types.

## Glossary

- **Vertical slice:** A self-contained technical section (`SL<n> (short name)`) grouping the additive rules, local data shapes, interfaces, state or storage, flows, and errors for one cohesive capability.
- **Shared promotion rule:** The guideline that a type, helper, state atom, storage key, or invariant stays local to one slice until two or more slices depend on it, at which point it moves to **Shared / Generalised**.
- **Bad slice smell:** A structural warning sign during technical review (such as chatty cross-slice citations, an oversized shared section, a god slice, an empty goal-wrapper slice, or more than six slices). Audit flags it as a Warning; it does not hard-block the plan stage.
- **Additive rule:** A binding technical rule specifying domain invariants, precedence, calculations, concurrency or ordering constraints, state guards, or non-obvious edge cases beyond what Design goals already state.
- **Refinement pointer:** A full-form Design cite such as `see G1 (unified vertical template)` that a tech rule uses when it elaborates a goal without restating it.
- **Scoped rule identifier:** A compound citation tying a rule to its owning section — `SL<n>/R<m> (short name)` or `Shared/R<m> (short name)` — while flat `R<m> (short name)` remains valid for single-slice documents, folded notes, and historical logic files.
- **Dotted sub-phase:** A phase id `N.M` (for example phase `1.1`) used when one slice needs more than one implement session; acceptance scenarios under it use the `A` + phase id + scenario ordinal form.
- **Standalone read slice:** A contiguous section of the technical document (typically **Shared** plus one or two target slices) whose inclusive line range gives an implementer complete local context without hunting across scattered sections.
