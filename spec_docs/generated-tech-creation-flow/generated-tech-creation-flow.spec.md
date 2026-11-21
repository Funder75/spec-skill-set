---
work_item: n/a
tracker_spec_url: n/a
epic: workflow-template-redesign
---

# Generated tech-creation flow

**Kind:** feature
**Epic:** `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md`
**Depends on:** technical-promotion-contract

## TL;DR

- **What:** When creating tech docs, generate a small stakeholder-readable flow diagram or checklist
- **Why:** Non-technicals need a start-to-finish view of Design → Tech → Implementation without reading stage files
- **v1 includes:** Generation rule in tech-specs, artifact location and update rules, and how Progress/`next` relate without duplicating a second status store
- **v1 excludes:** Hand-maintained Design-only flow as the sole mechanism; tracker dashboards

## Source

> `spec_docs/workflow-template-redesign/workflow-template-redesign.epic.md` › S5 (tech flow). Chat chose Approach 2: markdown checklist under `## Flow` on `<slug>.gate.md`. Progress stays canonical; checkmarks only mirror Progress / coarse gate steps. Investigation: D8 (flow at tech create). Prototype Flow lived in logic for the review folder; after S4 (promotion contract) the gate is the Progress home.

## Problem and current behaviour

**In short:** Stakeholders cannot see where a folder sits among Design, Tech, and Implementation without reading stages. Progress/`next` alone was rejected as the only answer.

- **No generated flow.** Promote creates or updates the gate with Kind, Progress, and Present?. It does not emit a stakeholder flow checklist.
- **Progress is opaque to non-technicals.** `/spec next` and the Progress line help authors who know the skill. They are not a start-to-finish skim for PMs or designers.
- **Prototype is the wrong home now.** The investigation used `## Flow` in logic. After S4 (promotion contract), logic may be `not needed` or folded, and Progress lives on the gate.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/stages/tech-specs.md` | Creates/updates gate; no Flow section |
| `skills/spec/SKILL.md` | Progress/`next` on gate; no Flow guidance |
| `skills/spec/templates/spec-docs-readme.md` | Gate role: Kind, Progress, Present? only |
| `spec_docs/README.md` | Same gate copy as the seed |
| `spec_docs/archive/workflow-template-review/workflow-template-review.logic.md` | Prototype `## Flow` checklist in logic |

## Goals and acceptance criteria

### G1 (visible checklist) — Tech create produces a stakeholder-readable flow on the gate

Source: workflow-template-redesign › S5 (tech flow)

- Creating tech docs (promote that writes or updates the gate) produces a short markdown checklist under `## Flow` on `<slug>.gate.md`.
- A non-technical reader can skim Design → Tech → Implementation (and archive when relevant) without opening stage files.
- The checklist is stakeholder-readable prose, not stage-file instructions.

### G2 (mirror only) — Flow can change without becoming a second status store

Source: workflow-template-redesign › S5 (tech flow)

- Progress on the gate (and phase status in the plan) stay canonical. `/spec next` continues to read Progress, not Flow.
- Stages that advance Progress refresh Flow checkmarks so they mirror Progress / coarse gate steps.
- Flow MUST NOT invent phase status, Done/Deferred rows, or a parallel progress enum.

## Non-goals

- Hand-maintained Design-only flow as the sole mechanism (rejected under D8 (flow at tech create)).
- Tracker dashboards or Linear as the Flow surface.
- Putting Flow back in logic, Design, or a new sibling role.
- Making Flow authoritative over Progress or plan phase status.
- Listing every plan phase inside Flow (that would duplicate the plan status store).
- Rewriting historical Progress-on-Design folders that have no gate (compatibility only).
- Diff-only Tech habits (S6 (diff only)), agent-note shape (S7 (agent notes)), plan closeness (S8 (code-close plan)), lean handoff (S9 (lean handoff)).

## Users and context

- **Primary user:** Non-technical stakeholder (PM, designer, product owner) who wants to see where a folder is in the workflow
- **When:** After Tech promote creates the gate (and when Progress later advances)
- **Who may do this:** Spec skill maintainers changing `skills/spec`; authors reviewing folders that already have a gate

## User journeys

### Stakeholder opens the gate after Tech promote

Starting point: Design was accepted and Tech promote just wrote the gate.

1. The stakeholder opens `<slug>.gate.md` (or is pointed at it).
2. They skim `## Flow` and see Design complete, Tech current, and later steps still open.
3. They do not need to read `tech-specs.md` or SKILL stage detection to understand the sequence.

End state: G1 (visible checklist) is met for a fresh promote.

Goes wrong when:

- Gate has Progress but no Flow — fails G1 (visible checklist).
- Flow is only in logic and logic was marked `not needed` — fails G1 (visible checklist); conflicts with Approach 2.

Covers: G1 (visible checklist)

### Agent advances Progress and keeps Flow aligned

Starting point: The folder moves from tech to plan (or later Progress values).

1. The stage updates Progress on the gate (canonical).
2. The same write refreshes Flow checkmarks to match that Progress.
3. `/spec next` still decides the next offer from Progress, not from Flow.

End state: G2 (mirror only) holds; Flow stays a glance, not a second store.

Goes wrong when:

- Agents tick Flow without updating Progress — fails G2 (mirror only).
- `/spec next` starts reading Flow instead of Progress — fails G2 (mirror only).

Covers: G2 (mirror only)

### Lean packet first creates the gate without a Tech promote

Starting point: A lean packet writes the gate at `Progress: plan` with Present? folded / not needed.

1. The gate still gets a `## Flow` checklist when it first appears.
2. Checkmarks mirror `plan`: Design is checked; Tech uses the n/a marker (D5 (na wording)), not checked and not open; Plan is current.
3. Later Progress advances refresh Flow the same way as after promote; the Tech n/a marker stays.

End state: Lean folders are not Flow-blind (G1 (visible checklist) without forcing a fake tech sibling).

Goes wrong when:

- Lean gates omit Flow because “tech create” was read narrowly — stakeholders never see a flow on the common small-work path.

Covers: G1 (visible checklist), G2 (mirror only)

## Constraints

- **Preserve:** S1 (stakeholder design) lean Design (no Progress / Depth / Doc index on Design). S4 (promotion contract) Present? and Progress on the gate. Monotonic Progress. Design fairly readonly after Tech (D9 (design readonly after promote)). Cite-once: Flow does not restate Design goals or journeys.
- **i18n:** n/a
- **Accessibility:** Flow checklist SHOULD stay plain markdown a non-technical can skim.
- **Security:** n/a
- **Performance:** n/a

## Notes

- **Chat Approach 2.** Gate sidecar checklist; Progress canonical.
- **Investigation.** D8 (flow at tech create) and G5 (visible flow) in `spec_docs/archive/workflow-template-review/`.
- **Epic wording.** Seed said “diagram or checklist”; v1 is checklist. A Mermaid diagram is out unless a later edit asks for it.

## Concerns

- **Gate audience mix.** The gate already holds agent Present? rows. Adding a stakeholder Flow section can blur skim. If left unlabeled: humans miss Flow or treat Present? as the workflow. Mitigate with a clear `## Flow` heading above Present?, short intro line, and README/skill role copy that names Flow as stakeholder glance.
- **Checkmark drift.** If Progress advances without a Flow refresh, the glance lies. If left: G2 (mirror only) fails in practice. Mitigate by tying refresh to every Progress write on the gate.

## Proposed solution

**In short:** Generate `## Flow` on the gate whenever the gate is created or Progress advances. Progress stays the source of truth. Flow only mirrors it.

At Tech promote (and when a lean packet first writes the gate), tech-specs or the lean-packet write emits a short markdown checklist under `## Flow` on `<slug>.gate.md`. Items cover the coarse folder path: Design, Tech, Plan, Implementing, Archive. They do not list plan phases. Rows are usually checked or open to mirror Progress. When a coarse step was intentionally skipped (lean packet: Tech never promoted; Present? folded / not needed), that row keeps a distinct **n/a** marker instead of checked or open (D5 (na wording)).

Whenever a stage updates Progress on the gate, it refreshes those checkmarks to match. Skipped-step n/a markers stay n/a across later Progress advances. `/spec next` and stage detection keep reading Progress (and Present?). Flow is never authoritative.

Skill and README gate-role copy mention Flow as the stakeholder glance on the gate. Design stays free of Flow maintenance as the sole mechanism.

### Capabilities (v1)

- **Generate Flow on gate create.** Checklist written with the gate at tech promote or lean first Progress (G1 (visible checklist)).
- **Refresh on Progress write.** Checkmarks mirror Progress (G2 (mirror only)).
- **Cite-once vs `/spec next`.** Routing stays on Progress; Flow is glance only (G2 (mirror only)).

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `skills/spec/stages/tech-specs.md` | stages | Emit/refresh `## Flow` on gate create/update |
| `skills/spec/stages/plan.md` | stages | Refresh Flow when Progress advances |
| `skills/spec/stages/implement.md` | stages | Refresh Flow on implementing / archive Progress |
| `skills/spec/stages/create-spec.md` | stages | Lean-packet gate write includes Flow |
| `skills/spec/SKILL.md` | skill | Gate role + `/spec next` cite-once vs Flow |
| `skills/spec/templates/spec-docs-readme.md` | templates | Gate role mentions Flow |
| `spec_docs/README.md` | docs | Align gate Flow copy with the seed |

## Work split

1. **Gate Flow shape.** Covers G1 (visible checklist), G2 (mirror only), D5 (na wording). Outcome: documented checklist shape, “mirror Progress only,” and n/a for skipped coarse steps (lean Tech). Main surface: tech-specs gate write + skill/README role copy.
2. **Generate at gate create.** Covers G1 (visible checklist). Outcome: tech promote and lean-packet first gate both emit `## Flow`. Main surface: tech-specs, create-spec lean packet.
3. **Refresh on Progress.** Covers G2 (mirror only). Outcome: plan / implement / archive Progress writes refresh checkmarks; `/spec next` still reads Progress. Main surface: plan, implement, SKILL stage detection.

## Glossary

- **Flow:** Stakeholder markdown checklist under `## Flow` on `<slug>.gate.md`. Glance only; not canonical status.
- **Progress:** Canonical folder gate on `<slug>.gate.md` (`design` inferred until the gate exists; then `tech` / `plan` / `implementing` / `archived`).
- **Mirror:** Flow checkmarks updated to match Progress; Flow never invents status.
- **n/a (Flow):** Third checklist state for a coarse step that was intentionally skipped (not completed, not still ahead). Used for Tech on lean packets (D5 (na wording)); not a Progress value.

## Decisions

### D1 (gate flow) — Flow lives on the folder gate (Approach 2)

- **Date:** 2026-11-21 · **Area:** flow home
- **Why:** After S4 (promotion contract), the gate is the Progress home and always exists once Tech (or a lean packet) starts. Logic may be absent. Design must stay fairly readonly after promote.
- **Rejected:** Logic (or Technical notes) home (Approach 1); one-shot Design-only flow (Approach 3)

### D2 (checklist first) — v1 shape is a markdown checklist, not a diagram

- **Date:** 2026-11-21 · **Area:** flow shape
- **Why:** Matches the investigation prototype and epic “diagram or checklist.” Simpler to generate and refresh than Mermaid.
- **Rejected:** Mermaid-only; requiring both diagram and checklist in v1

### D3 (lean gate flow) — First lean-packet gate also gets Flow

- **Date:** 2026-11-21 · **Area:** lean packet
- **Why:** Many folders never run a separate Tech promote. Approach 2 only works if every gate gets Flow when it appears.
- **Rejected:** Tech-promote-only generation that leaves lean gates Flow-blind

### D4 (progress canonical) — Progress and `/spec next` stay authoritative; Flow mirrors

- **Date:** 2026-11-21 · **Area:** status
- **Why:** Epic outcome forbids a second status store. D8 (flow at tech create) rejected Progress alone as the *only* human view, not as the canonical write path.
- **Rejected:** Flow-driven routing; phase-level checkboxes inside Flow

### D5 (na wording) — Skipped coarse steps use an n/a marker in Flow

- **Date:** 2026-11-21 · **Area:** lean packet / flow shape
- **Why:** Lean packets keep a Tech row (stable Flow shape under D3 (lean gate flow)) but never ran Tech promote. Checked would read as “Tech done”; open would read as “Tech still ahead.” A distinct n/a state means “intentionally skipped” without a new Progress value or a second status store (G2 (mirror only)). Present? remains the sibling contract; Flow only glances. n/a on Tech persists when Progress later advances.
- **Rejected:** A — checked Tech plus a “folded / not needed” note (implies completed Tech on skim). C — omit the Tech row on lean gates (dual checklist shapes; harder to teach one Flow).
