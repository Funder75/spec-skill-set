<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the plan. {{…}} is fill-in. Follow writing-style.md in the skill folder. Seed basename implementation-plan.md stays on disk (R6). Emitted filename is {{feature-slug}}.plan.md (G3 (plan extension), R5 (plan body authority), D1 (keep plan name)). This file is implementation packets only (G3 (implementation packets), R7 (packets on plan)). Per-phase Status lives on {{feature-slug}}.gate.md frontmatter phase_status — not in this overview. Do not add Cursor YAML todos frontmatter. When Depth is lite, this plan is typically a single phase. -->

<!-- Section map (Plan): keep Pre-flight (when Close human or Ask-before); keep Progress overview as a structural packet index (no Status column — status on gate); keep Prerequisites; keep Phase Goal, Covers, Read first, Tier, Close, Not in this phase, Deliverables, Approach; keep Sub-tasks when needed; keep Acceptance scenarios with cite → Design via Trace (do not paste full journey / expected-behaviour prose); keep Done when, Gates, Ask-before, Close-out; keep Follow-ups, Risks, Decisions when used; drop full Design journey / expected-behaviour dump. Skim: gate Phases + phase_status for where work stands; plan packets for Goal / Deliverables / Done when / Gates. -->

# {{Feature title}} — implementation plan

Phases for [{{feature-slug}}.spec.md](./{{feature-slug}}.spec.md).

Per-phase Status lives on [{{feature-slug}}.gate.md](./{{feature-slug}}.gate.md) (`phase_status`). Values: `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Pre-flight

<!-- required when the plan has any Close human, or any predictable Ask-before (new dependency, new command, secret name, branch/cloud consent). When {{feature-slug}}.tech.md has Cross-cutting boundaries and rollout, scan those items into this section, Ask-before, Close human, or Gates (R11 (crosscut to gates)). Every cross-cutting migration, secret, authentication, or stored-data boundary MUST map to at least one Pre-flight row, ask-before stop, or human gate — a Pre-flight note MUST NOT replace required human Close for those kinds. Omit the section only when every Close is automated and no foreseeable person input exists. Answers MUST be filled before phase 1 may start. Kind is a short label (dependency, secret name, command, consent, …). Asked from is a phase id or global. Secret values MUST NOT appear — record the secret name only. -->

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| {{item}} | {{kind}} | {{answer}} | {{phase id or global}} |

## Progress overview

<!-- Structural packet index only (R7 (packets on plan), G3 (implementation packets)). No Status column — Status is gate phase_status. Tier, Close, Depends on, and Combinable with here must match the gate body ## Phases table when that table exists (plan write refreshes both). Depends on and Combinable with are the order gate. — means none. Goal text stays in the phase, not here. Phase column may use dotted sub-phase ids N.M when one slice splits across sessions (PhaseId, D10 (slice phase cardinality)). A Depends on cell may list phase ids. To require person accept before a later phase may start, append the needs-sign-off suffix on that id: 1 (needs sign-off). Absent suffix → Awaiting sign-off on the target still satisfies the dependency. -->

<!-- Tier: Low / Medium / High from Phase tier in the spec skill's design-quality.md. Rate the hardest factor in this phase, not the feature and not the file count. The label here matches the phase block and the gate Phases row. -->

<!-- Close: automated or human only (not agent), from Phase close in design-quality.md. automated = verify and the one agent review can mark Done with no person. human = after that review, move to Awaiting sign-off until a person accepts. Owner agent on Check/Gates counts as automated for Close. The cell matches the phase Close line and the gate Phases Close cell. A combinable group is human if any member is human. -->

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1** | {{name}} | {{Low / Medium / High}} | {{automated / human}} | — | — |
| **2** | {{name}} | {{…}} | {{automated / human}} | 1 | 3 |
| **3** | {{name}} | {{…}} | {{automated / human}} | 1 (needs sign-off) | 2 |

<!-- include when: more than about five phases. One line, for example "6 phases — migration needs a backfill-verify step before enforcing NOT NULL." -->

{{reason}}

<!-- include when: more than four phases. The gate ## Phases table is the structural source of truth when present; this overview mirrors it for packet readers. Solid arrow = required order. Dashed link = combinable siblings. -->

```mermaid
flowchart LR
  P1[1 Foundation] --> P2[2 API]
  P1 --> P3[3 UI]
  P2 -.->|combinable| P3
```

## Prerequisites

<!-- include when: an external prerequisite blocks a phase (deployed endpoint, env var, access, upstream spec). Omit when there are none. -->

- [ ] {{…}}

## Phase {{n}} — {{name}}

<!-- required. Repeat this block for every phase. Same sections each time. Control fields (slug, phase id, unit name, Covers, Read first, Tier, Close, Gates, Ask-before, scoped paths, stop-after) feed the serial-SDD phase brief inline; Goal, Deliverables, Done when, and Approach are plan-path cites in that brief — do not expect the brief to paste Design prose. -->

**Tracker phase:** n/a

<!-- Cite of the gate Phases Tracker phase cell. Filled after Linear returns an id (or stays n/a). pending appears briefly while a create call is in flight — see linear-sync/tracker-phases.md. Combinable phases in one dispatch unit share the same value. Packets MUST NOT become a second id store. -->

**Goal:** {{one delivery increment — what exists when this phase is complete; MUST NOT paraphrase Design goals or tech rules (R9 (phases from slices))}}

**Covers:** {{G1 (short name), SL1 (short name), SL1/R1 (short name), … — Design goals plus slices and additive rules}}

**Read first:**

<!-- The tech-doc sections this phase needs, each as a link to its heading. Multi-slice: link whole contiguous slices — Shared when needed, plus the target slice or slices (R10 (contiguous read first)); UI subsections travel with the owning slice. Flat body (no SL wrappers): link the tech file once (document-level cite); serial implement resolves first content heading through end of file (or through Cross-cutting when that ## exists). MUST NOT invent fake SL wrappers for single-concern / UI-only flat tech. When tech was skipped (Flow Tech n/a), cite Design goals / journeys instead. Historical .logic.md / .contracts.md keep today’s per-section anchors until converted. Default implement read set is this phase + these links + the Open-questions Blocks scan — not the whole Design every phase. Cite Design here (or in Covers / Trace / Blocks) when the unit must open it; do not restate accepted Design prose in the plan. -->

- {{[{{feature-slug}}.tech.md › Shared / Generalised](./{{feature-slug}}.tech.md#shared--generalised)}}
- {{[{{feature-slug}}.tech.md › SL1 (short name)](./{{feature-slug}}.tech.md#sl1-short-name)}}
<!-- flat-body example: [{{feature-slug}}.tech.md](./{{feature-slug}}.tech.md) -->
<!-- skip-tech example: [{{feature-slug}}.spec.md › Goals](./{{feature-slug}}.spec.md#goals-and-acceptance-criteria) -->
<!-- historical dual-read example when no .tech.md: [{{feature-slug}}.contracts.md › TypeName](./{{feature-slug}}.contracts.md#typename) -->

**Tier:** {{Low / Medium / High}} — {{deciding factor, one line}}

**Close:** {{automated / human}}

<!-- Matches the progress overview and the gate Phases Close cell. human when any Gates owner is human. automated when every owner is automated or agent. -->

**Not in this phase:** {{adjacent work the implementer must leave alone}}

**Deliverables:**

<!-- Binding path list only. extend, new, or remove. new needs a one-line reason. Prefer extend. MUST NOT put symbol intent, rule reminders, or sketches here — those belong in Approach. -->

- `{{path}}` — extend: {{what changes}}
- `{{path}}` — new, because: {{reason — reused by 2+ callers, existing file would be unwieldy, or a real lifecycle boundary}}
- `{{path}}` — remove: {{what, and why}}

**Approach** (advisory):

<!-- required each phase. Group ordered steps by touched file. Each block: land-in path, concrete symbol or behaviour intent, and one-line rule reminders with full ID citations (cite ID; do not paste full rule bodies). When vertical tech is present, focus on per-file wiring and one-line full-ID reminders — MUST NOT re-paste shapes or UI interaction/state/copy tables owned by a cited slice (R9 (phases from slices)). For UI deliverables, name component, property, and state wiring with one-line full-ID reminders. Deliverables alone MUST NOT replace Approach. Short sketches (about 5–15 lines), signatures, or do/do-not pairs only when shape is ambiguous. MUST NOT paste full modules or Superpowers-scale dumps — stay under the Superpowers ceiling. The implementer may deviate and records it in Close-out. -->

1. **`{{path}}`** — {{symbol or behaviour intent}}. Reminder: {{one-line rule with full ID, e.g. R2 (per file approach)}}.
2. **`{{path}}`** — {{component / property / state wiring when UI}}. Reminder: {{one-line rule with full ID}}.

### Sub-tasks

<!-- include when: the phase is too large for one implement session. Each sub-task is one session. -->

| Sub-task | Deliverable | Done when | Status |
| -------- | ----------- | --------- | ------ |
| {{n}}a | `{{path}}` | {{about 10 words, verifiable}} | Not started |

### Acceptance scenarios

<!-- required. Binding. Behaviour only. Cite Design — do not paste full Design journey prose or Expected behaviour paragraphs. Read Kind from {{feature-slug}}.spec.md (missing → feature). Feature / missing Kind: Trace with Journey title + step, or "Journey: —" when it checks a rule with no journey step. Bugfix: Trace 1:1 to one named Current / Expected / Unchanged behaviour item (list name + item); at least one scenario in the plan has Regression: yes. Given / When / Then stay short binding observables that cite Design behaviour rather than re-authoring it. Check is automated, agent, or human, and the same word appears in Gates. Prefer agent for visual or copy the implementer can observe; keep auth, secrets, stored-data, and migrations human. Pass state is the title checkbox; Gates stays owner-only (no tick column). -->

- [ ] **A{{n}}.1 — {{short title}}**
  - Journey: {{journey title}}, step {{n}}
  <!-- bugfix instead of Journey: Trace: Expected behaviour › item name (cite Design; do not paste the full paragraph) · Regression: yes when applicable -->
  - Check: {{automated / agent / human}}
  - Given {{precondition}}
  - When {{action}}
  - Then {{short observable — cite Design behaviour; do not restate the Design paragraph}}

### Done when

<!-- required. Binding. The tier selects the default Verify tiers row. Add a stronger command on its own line when this phase needs one (config, dependency, or generated types that only a full build catches). That does not change the tier. Who runs each line is Gates, not this list. Do not list scenario-range or lone scenario-id pass lines — those ticks live on the scenario titles. -->

- [ ] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [ ] {{regression: existing behaviour X unchanged}}

### Gates

<!-- required. Binding. One row per check. Owner is automated, agent, or human. Every scenario Check appears here (a shared owner may be a range). Close is human when any owner is human; agent counts as automated for Close. Agent evidence is a Close-out note plus path or artifact ref. Do not add a row for the implement review subagent — that review always runs. A cell is about 10 words. Omit a human row only when Close is automated and no person check exists. -->

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| {{Low verify command}} | automated | Close-out command result |
| A{{n}}.1–A{{n}}.x | {{automated / agent / human}} | {{Close-out, or unchecked until continue}} |

**Ask-before:** {{— or the person stop for this phase}}

<!-- — means no phase-specific stop. Branch, commit, a new dependency, and the other global stops in implement.md still apply. Do not copy those onto every phase. -->

### Close-out

<!-- The implementer fills this at Reviewing, Done, or Blocked. Leave the ordinary result lines blank until then. For automated and agent Gates, prefer path or artifact ref plus a one-line result; keep a redacted excerpt for verify failures, Blocked evidence, and when no artifact path exists. Ran while awaiting is durable scheduler state: start it at —; while this phase is Awaiting sign-off, the runner appends each dispatch-unit phase id that starts, without duplicates. Fill Blocked only when status is Blocked: reason, date, and the last failing command. Bugfix + Regression: yes on a scenario → Verified MUST include red-before-green for that scenario: red (named command or repro failed without the fix); green (same check passed with the fix). Green-only for that scenario is a defect. Does not force TDD for every phase. Status transitions write gate phase_status only — do not mirror Status onto this overview. -->

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —

## Follow-ups

<!-- include when: a row exists. The implementer logs an out-of-scope finding here instead of fixing it in the current phase. Destination is a later phase, a new spec, or a work item. -->

| Added | Found in phase | Task | Destination |
| ----- | -------------- | ---- | ----------- |
| {{date}} | {{n}} | {{…}} | {{…}} |

## Risks

<!-- include when: the risk changes approach, sequencing, or testing -->

- **{{Risk}}.** Mitigation: {{…}}

## Decisions

<!-- include when: a decision made while planning or implementing is not already in {{feature-slug}}.spec.md. Continue the {{feature-slug}}.spec.md ID sequence. Do not reuse an ID. No index table. -->

### D{{n}} ({{short name}}) — {{decision in one line}}

- **Date:** {{…}} · **Area:** {{…}}
- **Why:** {{…}}
- **Rejected:** {{alternatives, or omit the line}}
