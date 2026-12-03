---
kind: {{feature | bugfix}}
epic: {{slug, or "n/a"}}
depends_on: {{`spec_docs/<slug>`, a named external deliverable, or "n/a"}}
work_item: {{id, or "n/a"}}
tracker_spec_url: n/a
progress: design
tech: pending
---

<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the root. {{…}} is fill-in.
     Starter seed (Shared/R1 (root frontmatter keys), SL2/R1 (starter body), SL2/R3 (no flow checklist)):
     frontmatter keys above + sibling links + Source + Code scope.
     MUST NOT emit ## Flow. MUST NOT include phase_status in frontmatter.
     Starter body MUST NOT include ## Phases, phase packets, ## Pre-flight, ## Design deviations, or ## Open questions.
     Design-only create: progress: design, tech: pending; Tech sibling line stays n/a.
     Lean-packet create: extend this starter in place to progress: plan, tech: skipped with ## Phases already present (see create-spec).
     When tech is emitted, set tech: emitted, progress: tech (monotonic), and replace the Tech line with a link to ./{{slug}}.tech.md.
     Plan-or-later (SL2/R2 (extend in place), SL3/R1 (single phases table), SL3/R2 (packet headers)):
     extend in place — keep frontmatter, sibling links, Source, Code scope; append ## Pre-flight (when needed),
     exactly one ## Phases (Status column), optional Prerequisites, then phase packets.
     MUST NOT emit a separate Progress overview. MUST NOT write <slug>.plan.md for new work.
     Status cells use Shared/R4 (phase status values): Not started · Started · Reviewing · Awaiting sign-off · Done · Deferred · Blocked.
     Packets keep Goal through Close-out; MUST NOT repeat binding Tier / Close / Tracker phase headers (MAY keep Tier reason).
     ## Design deviations and ## Open questions appear on first post-lock use (SL4), not at starter. -->

# {{Feature title}}

- **Design:** [{{slug}}.design.md](./{{slug}}.design.md)
- **Tech:** n/a

## Source

<!-- required. Provenance for the folder. Short note, document path, or work-item title plus description. Not the raw work-item payload. When this folder was created from an epic, name that epic file and suggested-spec id. -->

> {{…}}

## Code scope

<!-- required on every feature/bugfix root (starter onward). Repo-relative paths the agent may read and change.
     Path / Area / Today / Change — or one row "this repo only." Code scope MUST NOT relocate author-chosen home tree. -->

| Path | Area | Today | Change |
| ---- | ----- | ----- | ------ |
| {{path, or "this repo only."}} | {{area}} | {{what it does today}} | {{what this work changes}} |

<!-- ========== Plan-or-later fragment (append below Code scope when promoting to implementation phases or lean-packet extend) ========== -->

## Pre-flight

<!-- include when: any Close is human, or any predictable Ask-before (new dependency, new command, secret name, branch/cloud consent).
     When {{slug}}.tech.md has Cross-cutting boundaries and rollout, scan those into Pre-flight, Ask-before, Close human, or Gates.
     Omit only when every Close is automated and no foreseeable person input exists. Answers MUST be filled before phase 1 may start.
     Secret values MUST NOT appear — record the secret name only. -->

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| {{item}} | {{kind}} | {{answer}} | {{phase id or global}} |

## Phases

<!-- required once progress is plan or later. Exactly one ## Phases table (SL3/R1 (single phases table)).
     Columns: Phase, Name, Status, Tier, Close, Depends on, Combinable with, Tracker phase.
     Status is the single status home (Shared/R4 (phase status values)). New rows start at Not started.
     MUST NOT emit a separate Progress overview. MUST NOT write phase_status in frontmatter.
     Phase MAY use dotted sub-phase ids N.M (PhaseId). Depends on / Combinable with: — means none.
     A Depends on cell may use 1 (needs sign-off) when person accept is required before a dependent starts.
     Tracker phase defaults to n/a until Linear returns an id. -->

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | {{name}} | Not started | {{Low / Medium / High}} | {{automated / human}} | — | — | n/a |

## Prerequisites

<!-- include when: an external prerequisite blocks a phase. Omit when there are none. -->

- [ ] {{…}}

## Phase {{n}} — {{name}}

<!-- Repeat for every phase. Packets keep Goal through Close-out (SL3/R2 (packet headers)).
     MUST NOT repeat binding Tier, Close, or Tracker phase headers — those live on the Phases row.
     MAY keep a one-line Tier reason when helpful. Sub-task Status cells (when present) stay on the packet. -->

**Goal:** {{one delivery increment — what exists when this phase is complete}}

**Covers:** {{G1 (short name), SL1 (short name), SL1/R1 (short name), …}}

**Read first:**

- {{[{{slug}}.tech.md › Shared / Generalised](./{{slug}}.tech.md#shared--generalised)}}
- {{[{{slug}}.tech.md › SL1 (short name)](./{{slug}}.tech.md#sl1-short-name)}}
<!-- skip-tech: cite Design goals / journeys instead -->

**Tier reason:** {{deciding factor, one line — optional}}

**Not in this phase:** {{adjacent work the implementer must leave alone}}

**Deliverables:**

- `{{path}}` — extend: {{what changes}}
- `{{path}}` — new, because: {{reason}}
- `{{path}}` — remove: {{what, and why}}

**Approach** (advisory):

1. **`{{path}}`** — {{symbol or behaviour intent}}. Reminder: {{one-line rule with full ID}}.

### Sub-tasks

<!-- include when: the phase is too large for one implement session. -->

| Sub-task | Deliverable | Done when | Status |
| -------- | ----------- | --------- | ------ |
| {{n}}a | `{{path}}` | {{about 10 words, verifiable}} | Not started |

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

<!-- create on first use for questions discovered after design is locked (SL4/R4 (post promotion questions)).
     Continue design question numbering. MUST NOT add new Q items to locked {{slug}}.design.md.
     Point from packets with > **Open:** Qn (short name) as needed. -->

### Q{{n}} ({{short name}})

- **Question:** {{…}}
- **Blocks:** {{phase id, gate, or —}}
- **Priority:** {{high | —}}
