# Per-file plan handoff — business logic

> Created because: six binding rules and a multi-step serial-dispatch workflow for per-file Approach, line-range cites, and chat-only JIT context

Rules for **per-file-plan-handoff**. [per-file-plan-handoff.spec.md](./per-file-plan-handoff.spec.md) owns scope, non-goals, glossary, journeys, and decisions; cite them in full form (`see D1 (keep deliverables binding)`). Do not restate those Design-owned facts here.

## TL;DR

- Approach stays advisory and groups intent by touched file; Deliverables stay the binding path list — see G1 (per file approach).
- At dispatch, the parent cites exact line ranges and compiles bounded JIT reminders into the chat brief only — see G2 (line range cites) and G3 (jit brief context).
- Linear Tracker Phase bodies stay pointer-only and MUST NOT carry ephemeral JIT or prior-phase deviations — see D2 (chat only jit).

## Rules

### R1 (deliverables stay binding)

**Lands in:** `skills/spec/stages/plan.md` › Approach contract; `skills/spec/templates/implementation-plan.md` › Deliverables / Approach comments

- Plan authors MUST keep **Deliverables** as the short binding path manifest (`extend`, `new` with reason, or `remove`).
- Plan authors MUST NOT move per-file symbol intent, rule reminders, or sketches into Deliverables.
- **Approach** MUST remain advisory and MUST appear on every phase.

> **Agent — Preserve:** Existing Deliverables vs Approach split and cite targets for Goal / Deliverables / Done when / Approach in the phase brief.

### R2 (per file approach)

**Lands in:** `skills/spec/stages/plan.md` › Approach contract; `skills/spec/templates/implementation-plan.md` › Approach; `skills/spec/design-quality.md` › Approach (guiding vs pasteable)

- Each phase **Approach** MUST organize ordered steps by touched file.
- Each touched-file block MUST name concrete symbol or behaviour intent.
- Each touched-file block MUST include one-line inline reminders of binding rules or invariants with full ID citations (for example `R2 (per file approach)` or `D1 (keep deliverables binding)`).
- Short guiding sketches (about five to fifteen lines) MUST appear only when shape would otherwise be ambiguous.
- Approach MUST stay under the Superpowers ceiling and MUST NOT paste full modules.

### R3 (line range cites)

**Lands in:** `skills/spec/stages/implement.md` › Phase brief; `skills/spec/SKILL.md` › Read only what this turn needs

- Before dispatch, the parent orchestrator MUST resolve exact line ranges for the active phase packet and each linked **Read first** technical section when boundaries are known.
- The chat-only phase brief MUST include those line ranges beside the existing path and heading citations.
- Dispatched workers MUST read only the cited ranges rather than whole plans or unrelated tech docs.
- When a range has shifted, workers MUST fall back to heading lookup.

### R4 (chat only jit)

**Lands in:** `skills/spec/stages/implement.md` › Phase brief

- Right before dispatch, the parent MUST compile a bounded JIT context block into the chat-only phase brief.
- That block MUST carry short bullet reminders of binding rules or contract shapes from **Read first**, plus any relevant deviations from earlier phase **Close-out** notes.
- The parent MUST NOT write a durable brief file under the spec folder.
- JIT context MUST NOT restate full Design or full technical prose.

### R5 (linear pointer only)

**Lands in:** `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body

- Tracker Phase bodies MUST stay repo-canonical pointers aligned with the Phase brief field list.
- Tracker Phase bodies MUST NOT include ephemeral JIT context or prior-phase Close-out deviations.

### R6 (cite once reminders)

**Lands in:** `skills/spec/writing-style.md` › Cite-once; `skills/spec/analysis-checklist.md` › Doc restatement

- One-line Approach rule reminders MUST cite the owning ID; they MUST NOT re-author the full rule body on disk.
- Audit and style guidance MUST treat pasted full rule blocks in the plan as a restatement defect.

## Actors and entry points

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| Promote to plan | Author writes phases | Per-file Approach enforced by contract text | `skills/spec/stages/plan.md` › Approach contract |
| `/spec implement` serial SDD | Parent dispatches a unit | Chat brief with ranges + JIT; worker scoped reads | `skills/spec/stages/implement.md` › Phase brief |
| Linear Tracker Phase sync | Sync after plan or create fallback | Pointer body without JIT or deviations | `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body |

## Workflows

### Serial phase dispatch with JIT brief

```mermaid
sequenceDiagram
    participant Author
    participant Plan as plan stage
    participant Parent as implement parent
    participant Worker as implement worker
    participant Linear as tracker phases

    Author->>Plan: Write per-file Approach
    Plan-->>Author: Plan ready
    Parent->>Parent: Resolve line ranges
    Parent->>Parent: Compile JIT from Read first + prior Close-out
    Parent->>Worker: Chat phase brief
    Worker->>Worker: Read cited ranges only
    Worker-->>Parent: Close-out evidence
    Parent->>Linear: Pointer body (no JIT)
```

1. Author writes binding Deliverables and per-file Approach — `skills/spec/stages/plan.md` › Approach contract.
2. Parent resolves line ranges for the active phase and linked Read first sections — `skills/spec/stages/implement.md` › Phase brief.
3. Parent compiles bounded JIT bullets from Read first and relevant prior Close-out deviations — same Phase brief section.
4. Worker reads only cited ranges (heading fallback on drift), applies changes, verifies, and records Close-out — `skills/spec/stages/implement.md`.
5. When Linear sync runs, Tracker Phase bodies stay pointer-only — `skills/spec/stages/linear-sync/tracker-phases.md` › Tracker Phase body.

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R2 (per file approach) | Approach lists paths with no symbol intent or rule reminder | Reject at plan/audit judgment | `skills/spec/design-quality.md` › Approach; `skills/spec/analysis-checklist.md` | — |
| R2 (per file approach) | Approach pastes a full module | Reject; keep Superpowers ceiling | `skills/spec/stages/plan.md` › Approach contract | — |
| R3 (line range cites) | Cited range no longer matches heading | Degrade to heading lookup; continue | `skills/spec/stages/implement.md` › Phase brief | — |
| R4 (chat only jit) | JIT would dump full Design or tech prose | Reject; keep short bullets only | `skills/spec/stages/implement.md` › Phase brief | — |
| R5 (linear pointer only) | Sync would paste JIT or deviations into Linear | Reject; omit those fields | `skills/spec/stages/linear-sync/tracker-phases.md` | — |

## Interactions with existing domain

- **Phase brief field list** (`skills/spec/stages/implement.md` › Phase brief): Extend with line-range cites and a JIT context block; keep Goal / Deliverables / Done when / Approach as plan-path cites.
- **Approach contract** (`skills/spec/stages/plan.md`): Extend ordered-step guidance into per-file blocks with inline rule reminders.
- **Tracker Phase body** (`skills/spec/stages/linear-sync/tracker-phases.md`): Keep pointer parity with the brief field list; explicitly exclude JIT and prior deviations.
