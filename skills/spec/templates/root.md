---
kind: {{feature | bugfix}}
epic: {{slug, or "n/a"}}
depends_on: {{`spec_docs/<slug>`, a named external deliverable, or "n/a"}}
work_item: {{id, or "n/a"}}
tracker_spec_url: n/a
progress: design
tech: pending
schema_version: {{positive integer from skills/spec/SCHEMA_VERSION}}
---

<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the root. {{…}} is fill-in.
     Starter seed (Shared/R1 (root frontmatter keys), SL2/R1 (starter body), SL2/R3 (no flow checklist)):
     frontmatter keys above + sibling links + Source + ## Stages + Implementation plan placeholder.
     schema_version: write the integer from skills/spec/SCHEMA_VERSION at create (feature/bugfix only). Epics have no root and MUST NOT carry a folder schema stamp.
     MUST NOT emit ## Flow or ## Code scope. MUST NOT include phase_status in frontmatter.
     Starter body MUST NOT invent Pre-flight, a filled phases table, phase packets, ## Design deviations, or ## Open questions.
     Design-stage create: progress: design, tech: pending; Tech sibling line stays n/a.
     That turn writes no phase rows and no technical spec. Do not write tech: skipped.
     When tech is emitted, set tech: emitted. Set progress: tech only when the current value is design. When progress is already plan or later, leave it unchanged. Replace the Tech line with a link to ./{{slug}}.tech.md. Refresh ## Stages (Tech → Done; Implementation plan → Waiting for promote).
     Plan-or-later (SL2/R2 (extend in place), SL3/R1 (single phases table), SL3/R2 (packet headers)):
     extend in place — keep frontmatter, sibling links, Source, ## Stages; replace the Implementation plan placeholder with ## Pre-flight (when needed),
     exactly one ## Phases table under # Implementation plan (Status column), optional Prerequisites, then phase packets.
     ## Stages is the lifecycle glance only (design → tech → implementation plan → implementation). It is not a per-phase Progress overview and MUST NOT mirror phase Status cells.
     MUST NOT write <slug>.plan.md for new work.
     Status cells use Shared/R4 (phase status values): Not started · Started · Reviewing · Awaiting sign-off · Done · Deferred · Blocked.
     Packets keep Goal through Close-out; MUST NOT repeat binding Tier / Close / Tracker phase headers (MAY keep Tier reason).
     ## Design deviations and ## Open questions appear on first post-lock use (SL4), not at starter. -->

# {{Feature title}}

- **Design:** [{{slug}}.design.md](./{{slug}}.design.md)
- **Tech:** n/a

## Source

<!-- required. Provenance for the folder. Short note, document path, or work-item title plus description. Not the raw work-item payload. When this folder was created from an epic, name that epic file and suggested-spec id. -->

> {{…}}

## Stages

<!-- required from starter onward. Lifecycle timeline for the folder — not per-phase Status.
     States: Waiting · Current · Done. Keep in sync with frontmatter progress / tech.
     Design current → Tech Waiting, Implementation plan "Waiting for tech promote", Implementation Waiting.
     After tech emit → Design Done, Tech Done (or Current while still editing), Implementation plan "Waiting for promote", Implementation Waiting.
     After plan promote → Implementation plan Current (then Done once implementing), Implementation Current when work starts.
     Archived folders MAY mark every stage Done. -->

| Stage | State |
| ----- | ----- |
| Design | Current |
| Tech | Waiting |
| Implementation plan | Waiting for tech promote |
| Implementation | Waiting |

---

# Implementation plan

<!-- Stage boundary: HR + H1 mark this as the implementation-plan stage of the root (not another ## under Source).
     Starter / pre-plan: keep the placeholder below. Do not invent phase rows while tech is pending, or while progress is still design/tech.
     After tech emit and before plan promote, keep the H1 and refresh the placeholder to say the plan is waiting for promote (tech is already emitted).
     Plan-or-later: replace the placeholder with Pre-flight (when needed), the phases table, optional Prerequisites, then phase packets.
     Exactly one phases table (SL3/R1 (single phases table)). Columns: Phase, Name, Status, Tier, Close, Depends on, Combinable with, Tracker phase.
     Status is the single status home (Shared/R4 (phase status values)). New rows start at Not started.
     MUST NOT write phase_status in frontmatter.
     Phase MAY use dotted sub-phase ids N.M (PhaseId). Depends on / Combinable with: — means none.
     A Depends on cell may use 1 (needs sign-off) when person accept is required before a dependent starts.
     Tracker phase defaults to n/a until Linear returns an id. -->

_Waiting for tech promote. Phase packets are written here after the technical spec is promoted and this folder is promoted to the implementation plan._

<!-- ========== Plan-or-later fragment (replace the placeholder above when promoting to the implementation plan) ========== -->

## Pre-flight

<!-- include when: any Close is human, or any predictable Ask-before (new dependency, new command, secret name, branch/cloud consent).
     When {{slug}}.tech.md has Cross-cutting boundaries and rollout, scan those into Pre-flight, Ask-before, Close human, or Gates.
     Omit only when every Close is automated and no foreseeable person input exists. Answers MUST be filled before phase 1 may start.
     Secret values MUST NOT appear — record the secret name only. -->

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| {{item}} | {{kind}} | {{answer}} | {{phase id or global}} |

## Phases

<!-- Exactly one ## Phases table under # Implementation plan (SL3/R1 (single phases table)).
     Machine home for per-phase Status; the H1 above is the stage boundary readers see. -->

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | {{name}} | Not started | {{Low / Medium / High}} | {{automated / human}} | — | — | n/a |

## Prerequisites

<!-- include when: an external prerequisite blocks a phase. Omit when there are none. -->

- [ ] {{…}}

## Phase {{n}} — {{name}}

<!-- Repeat for every phase. Packets keep Goal through Close-out (SL3/R2 (packet headers)).
     MUST NOT repeat binding Tier, Close, or Tracker phase headers — those live on the phases table row.
     MAY keep a one-line Tier reason when helpful. Sub-task Status cells (when present) stay on the packet.
     Gates and Close-out stay separate sections. Do not merge them.
     No Deliverables heading. Approach only when slice flows do not already order the work. -->

**Goal:** {{one delivery increment — what exists when this phase is complete}}

**Covers:**

- G1 ({{short name}})
- SL1 ({{short name}}), SL1/R1 ({{short name}})
<!-- Each bullet is one full id, or a tight group of related ids. A comma-separated paragraph is not the form. -->

**Read first:**

- {{[{{slug}}.tech.md › Shared](./{{slug}}.tech.md#shared)}}
- {{[{{slug}}.tech.md › SL1 (short name)](./{{slug}}.tech.md#sl1-short-name)}}
<!-- Whole slices, or one flat-tech cite when there are no slices. Do not cite Design because tech was skipped. Historical .logic.md, .contracts.md, and .ui.md keep per-section anchors until a person converts them. -->

**Tier reason:** {{deciding factor, one line — optional}}

**Not in this phase:** {{adjacent work the implementer must leave alone}}

<!-- New packets have no Deliverables heading and no other file list. Lands in lines in the technical spec are the file contract. -->

<!-- Include Approach only when this phase needs build order, a vertical compile or test checkpoint,
     or a non-obvious seam the slice flows do not already give.
     When present, it states build order, useful vertical checkpoints, and non-obvious wiring seams.
     Symbol-level wiring notes are allowed. Full file lists and pasted modules are not — Lands in stays the file contract.
     It is not a sentence that only says the flows already decide the order.
     It stays advisory. Omit the heading when slice flows already order the work. -->

**Approach** (advisory):

1. {{Order slices or delivery steps. Cite rule ids, for example SL1/R1 (short name). Symbol wiring notes are allowed when they clarify a seam.}}

### Test plan

<!-- Required when this phase changes executable behaviour under a Lands in line.
     Name new unit or integration tests, key negatives, and where they land (path or suite symbol).
     Done when stays verify commands and regressions only — it does not replace Test plan.
     Doc-only or prose-only phases: omit this heading, or keep it with n/a and a one-line reason.
     Do not require red-before-green unless Project conventions already say so. -->

- **New tests:** {{name each new unit or integration test}}
- **Negatives:** {{key failure cases the new tests cover}}
- **Lands:** {{test path or suite symbol}}

### Sub-tasks

<!-- include when: the phase is too large for one implement session.
     Name the sub-task by slice or rule id. No file-path column. -->

| Sub-task | Done when | Status |
| -------- | --------- | ------ |
| {{SL1 (short name), or SL1/R1 (short name)}} | {{about 10 words, verifiable}} | Not started |

### Acceptance scenarios

- [ ] **A{{n}}.1 — {{short title}}**
  - Journey: {{journey title}}, step {{n}}
  <!-- bugfix: Trace: Expected behaviour › item · Regression: yes when applicable -->
  - Check: {{automated / agent / human}}
  - Given {{precondition}}
  - When {{action}}
  - Then {{short observable}}

### Done when

- [ ] {{tier default verify command}}
- [ ] {{phase-specific regression when needed}}

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| {{check}} | {{automated / agent / human}} | {{what proves it}} |

**Ask-before:** {{— or the phase-specific person stop}}

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —

## Design deviations

<!-- create on first use after design is locked (SL4/R3 (design deviation record)).
     Each entry: date, what departed, why, and which goal / journey / behaviour IDs it affects.
     Recording a deviation MUST NOT edit {{slug}}.design.md. -->

### {{YYYY-MM-DD}} — {{short title}}

- **What:** {{what departed from locked design}}
- **Why:** {{why}}
- **Affects:** {{G1 (short name), journey title, behaviour item, …}}

## Open questions

<!-- create on first use for product or behaviour questions discovered after design is locked
     (Shared/R3 (post-lock product root), SL4/R4 (post promotion questions)).
     Technical or phase-blocking gaps go under Tech ## Open questions instead (SL2/R2 (discover to tech)).
     Continue design question numbering. MUST NOT add new Q items to locked {{slug}}.design.md.
     MAY carry Blocks when that product fork stops a phase or gate. Implement scans this field with Tech.
     Point from packets with > **Open:** Qn (short name) as needed. -->

### Q{{n}} ({{short name}})

- **Question:** {{…}}
- **Priority:** {{high | —}}
- **Blocks:** {{phase id, gate, or —}}
