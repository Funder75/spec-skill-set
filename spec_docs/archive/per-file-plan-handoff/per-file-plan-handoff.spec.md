# Per-file plan handoff

## Proposal

- **What:** Organize each implementation phase by touched file with one-line rule reminders, and pass line-range citations plus just-in-time context in the phase dispatch brief.
- **Why:** Implementers currently read entire planning and technical files to chase section links, or miss settled rules and earlier deviations and fail review.

Keeping one implementation plan file avoids multi-file drift and validator churn. Grouping the advisory approach by touched file gives the implementer clear symbol-level intent, binding rule reminders, and short shape sketches without copying full modules into the plan. At dispatch time, the parent orchestrator compiles exact line ranges and compact just-in-time context into the chat-only phase brief so the worker starts cleanly while repository documents stay cite-once.

- **Who and when:** Spec authors writing or revising an implementation plan, and orchestrators dispatching or reviewing a phase during serial implementation.

## Out of scope

- Splitting the implementation plan into separate per-phase files — see D3 (single plan file).
- Writing a durable phase-brief file inside the spec folder or copying full Design or technical prose into the plan.
- Progressive wave detailing of later phases after earlier phases land (later) — see D4 (defer wave detailing).
- Adding a mechanical validator check for code-fence size or per-file Approach formatting in the validation script.
- Rewriting archived plans or migrating untouched historical folders.
- Inlining just-in-time context or prior-phase deviations into Linear Tracker Phase descriptions — see D2 (chat only jit).

## Goals and acceptance criteria

**In short:** Three goals tighten plan readability per touched file, scope worker file reads with exact line ranges, and compile compact just-in-time context at dispatch without duplicating prose on disk.

### G1 (per file approach) — Each phase Approach groups planned intent by touched file

- Deliverables remains the short binding manifest of changed paths (extend, new with a one-line reason, or remove).
- Approach remains advisory and organizes ordered steps by touched file.
- Each touched-file block states concrete symbol or behaviour intent, one-line inline reminders of binding rules or invariants with full ID citations, and short guiding sketches (about five to fifteen lines) only when shape is ambiguous.
- Plan detail stays below the Superpowers ceiling, with no pasteable full modules.

### G2 (line range cites) — Dispatch briefs cite exact line ranges for the active phase and linked tech sections

- Before dispatching an implementer, the parent orchestrator resolves exact line ranges for the active phase packet and each linked Read first technical section when boundaries are known.
- The chat-only phase brief includes those line ranges alongside the existing path and heading citations for Goal, Deliverables, Done when, Approach, and Read first.
- Dispatched workers read only the cited line ranges rather than loading unrelated phases or entire technical documents, falling back to heading lookup if a range has shifted.

### G3 (jit brief context) — Serial dispatch compiles compact just-in-time context into the chat brief while keeping repo docs cite-once

- Right before dispatching a worker, the parent orchestrator compiles a bounded just-in-time (JIT) context block inside the chat-only phase brief.
- That block carries short bullet reminders of binding rules or contract shapes from Read first plus any relevant deviations recorded in earlier phase Close-out notes.
- Repository documents stay cite-once: no copied rule blocks on disk and no durable brief file under the spec folder.
- Linear Tracker Phase bodies remain repo-canonical pointers aligned with the brief field list, and explicitly exclude ephemeral JIT context and prior-phase deviations.

## User journeys

**In short:** Authors write clear per-file plans without bloating binding deliverables, and orchestrators dispatch scoped, well-informed workers without breaking cite-once or Linear pointer parity.

### Author writes a multi-file implementation plan

Starting point: Design and technical documents are accepted, and the author promotes the folder to an implementation plan.

1. The author lists each changed path once as a binding one-line entry under Deliverables.
2. Under Approach, the author writes ordered per-file steps naming concrete symbols, behaviour changes, and one-line inline rule reminders with full ID citations.
3. Where a signature or state transition would otherwise be ambiguous, the author adds a short five-to-fifteen-line sketch and keeps full modules out of the plan.
4. A human reviewer skims execution order on the gate and landing points in the plan without wading through copied technical prose.

End state: The plan gives agents concrete file-level intent while keeping Deliverables binding, Approach advisory, and documents cite-once.

Goes wrong when:

- Per-file steps merge into Deliverables and turn advisory implementation detail into a binding violation — fails G1 (per file approach) and D1 (keep deliverables binding).
- Full modules or whole technical rule sections are pasted into the plan — fails G1 (per file approach) and G3 (jit brief context).

Covers: G1 (per file approach), G3 (jit brief context)

### Orchestrator dispatches and executes a phase under serial implementation

Starting point: A multi-phase plan is ready for serial subagent-driven development (SDD), or Phase 1 has finished with a recorded Close-out deviation.

1. The parent orchestrator inspects the active phase and its Read first links to determine exact line ranges.
2. The parent builds the chat-only phase brief with control fields, line-range citations for the active phase and linked tech sections, and a compact JIT context block summarizing key binding rules and any relevant earlier Close-out deviations.
3. The dispatched worker reads only its cited ranges and target source files, applies the per-file changes, runs verification, and records Close-out evidence.
4. When Linear sync runs for the plan, Tracker Phase bodies stay concise repo-canonical pointers without copying ephemeral JIT context or deviations.

End state: The worker lands the phase cleanly on the first pass without loading unrelated phases or missing an earlier deviation.

Goes wrong when:

- The worker loads the entire plan and unrelated technical documents because only bare headings were cited — fails G2 (line range cites).
- The worker repeats an outdated assumption because an earlier phase deviation was left unread in prior Close-out text — fails G3 (jit brief context).
- Ephemeral JIT context is written to a file on disk or pasted into a Linear Tracker Phase description — fails G3 (jit brief context) and D2 (chat only jit).

Covers: G2 (line range cites), G3 (jit brief context)

## Problem and current behaviour

**In short:** Today's single-file plan and pointer-only brief keep repository documents lean, but workers still over-read files or miss rules and prior deviations during execution.

- **Coarse plan steps.** Deliverables give one-line summaries per path, while Approach steps are ordered prose that does not consistently group changes and binding rule reminders by touched file.
- **Heading-only citations.** Phase briefs point workers at markdown headings rather than line ranges, so agents often read entire plan or technical files to locate one section.
- **Cold handoffs between phases.** Workers do not automatically see compact rule reminders or earlier phase Close-out deviations when dispatched, increasing review-fail retries.

## Constraints

- **Preserve:** Single implementation plan file; gate ownership of folder progress and per-phase status; binding Deliverables versus advisory Approach; cite-once authoring on disk; existing Close, Gates, Pre-flight, Awaiting sign-off, and review-gate semantics.
- **Security:** Never place secret values into per-file sketches, JIT brief context, Close-out records, or Linear descriptions; record secret names only.

## Concerns

- **Line-range drift mid-run.** Filling Close-out or editing an earlier phase shifts line numbers for later phases. If left unaddressed: stale ranges could point a worker at the wrong lines — compute line ranges just-in-time at dispatch and treat heading citations as the fallback for G2 (line range cites).
- **JIT brief bloat.** An unbounded JIT context section could turn the phase brief back into a full Design or technical prose dump. If left unaddressed: dispatch prompts grow noisy and reintroduce duplication — cap JIT context to short bullet reminders and relevant prior deviations for G3 (jit brief context).

## Decisions

**In short:** Four settled choices keep a single plan file, preserve binding Deliverables versus advisory Approach, restrict JIT compilation to the ephemeral chat brief, and defer progressive wave detailing.

### D1 (keep deliverables binding) — Keep Deliverables binding and group Approach per touched file

- **Date:** 2026-12-03 · **Area:** plan
- **Why:** Preserves the clean split between binding file scope and advisory implementation steps, and keeps existing Approach cite targets intact.
- **Rejected:** Merging Approach steps into Deliverables as one combined section.

### D2 (chat only jit) — Compile JIT context in the chat brief only; keep Linear pointer-only

- **Date:** 2026-12-03 · **Area:** implement
- **Why:** Chat briefs are assembled fresh right before dispatch when prior deviations are known, whereas Linear Tracker Phase bodies would go stale if they copied ephemeral rule summaries or deviations.
- **Rejected:** Mirroring JIT rule summaries into Linear Tracker Phase bodies; dropping JIT context altogether.

### D3 (single plan file) — Keep one implementation plan file per spec folder

- **Date:** 2026-12-03 · **Area:** plan
- **Why:** Typical plans are compact enough that exact line-range reads deliver the same worker scoping as separate phase files without adding file sprawl, manifest indirection, or validator migration cost.
- **Rejected:** Splitting the plan into one file per phase under a subdirectory.

### D4 (defer wave detailing) — Defer progressive detailing of later phases to a later spec

- **Date:** 2026-12-03 · **Area:** plan
- **Why:** Keeps this change focused on plan structure and dispatch handoff without altering multi-phase planning lifecycle gates yet.
- **Rejected:** Bundling progressive Phase 2+ refinement into this spec.

## Glossary

- **Per-file approach:** Grouping a phase's advisory Approach into ordered blocks by touched file, each combining planned symbol or behaviour changes, one-line rule reminders with full ID citations, and optional short shape sketches.
- **Line-range cite:** A file path paired with explicit start and end line numbers alongside its markdown heading so a worker reads only the active slice.
- **Just-in-time (JIT) brief context:** A short, bounded summary of relevant Read first rules, contract shapes, and prior-phase Close-out deviations compiled by the parent orchestrator into the ephemeral chat phase brief right before dispatch.

## Technical notes (folded)

### Contracts

**In short:** Two small field shapes extend the existing chat phase brief. Binding rules live in [per-file-plan-handoff.logic.md](./per-file-plan-handoff.logic.md); this fold only names the shapes.

#### Line-range cite

Each cite in the chat phase brief for the active phase packet and each linked **Read first** section SHOULD carry:

| Field | Binding? | Notes |
| ----- | -------- | ----- |
| Path | yes | Repo-relative markdown path |
| Heading | yes | Existing phase or section heading (fallback when lines drift) |
| Start line | yes when known | Inclusive; computed at dispatch |
| End line | yes when known | Inclusive; computed at dispatch |

Omit start/end when boundaries cannot be resolved; keep path + heading.

#### JIT context block

| Field | Binding? | Notes |
| ----- | -------- | ----- |
| Read-first reminders | yes when Read first is non-empty | Short bullets only; cite full IDs; no full rule paste |
| Prior Close-out deviations | yes when relevant | Only deviations that affect this unit |
| Max shape | SHOULD | About five to eight bullets total; never full Design or tech dumps |
| On-disk brief file | MUST NOT | Chat-only; see R4 (chat only jit) |
| Linear Tracker Phase body | MUST NOT | Exclude JIT and prior deviations; see R5 (linear pointer only) |
