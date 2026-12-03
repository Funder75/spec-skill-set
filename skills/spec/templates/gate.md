---
kind: {{feature | bugfix}}
epic: {{slug, or "n/a"}}
depends_on: {{`spec_docs/<slug>`, a named external deliverable, or "—"}}
work_item: {{id, or "n/a"}}
tracker_spec_url: n/a
progress: design
---

<!-- Author guidance is in HTML comments. Strip every HTML comment when writing the gate. {{…}} is fill-in.
     Single emit seed for new gates (R10 (gate template seed)). Design-stage seed: frontmatter keys + body Info
     (Source) + Flow + Present? placeholders. Omit ## Phases and phase_status until a plan exists (R5 (progressive phases), D8 (progressive gate)).
     Frontmatter is the write home for kind / epic / depends_on / work_item / tracker_spec_url / progress / phase_status (D10 (frontmatter write home)).
     Present? and Phases stay body tables. Flow mirrors progress; progress stays canonical.
     ## Flow is a vertical checklist with gate-labeled connectors between stages; the sequence diagram lives in spec_docs README (and spec-docs-readme template).
     Plan-or-later emit: add phase_status map in frontmatter and ## Phases body table (no Status column — D6 (phase columns)).
     Status values: Not started · Started · Reviewing · Awaiting sign-off · Done · Deferred · Blocked.
     Example phase_status (plan+ only; omit at design/tech):
       phase_status:
         "1": Not started
         "2": Not started
     Example ## Phases (plan+ only; strip this whole section at design/tech):
       ## Phases
       | Phase | Name | Tier | Close | Depends on | Combinable with | Tracker phase |
       | ----- | ---- | ---- | ----- | ---------- | --------------- | ------------- |
       | **1** | {{name}} | {{Low / Medium / High}} | {{automated / human}} | — | — | n/a | -->

# {{Feature title}} — gate

## Source

<!-- required. Provenance moved off Design (D9 (metadata on gate)). Short note, document path, or work-item title plus description. Not the raw work-item payload. When this folder was created from an epic, name that epic file and suggested-spec id. -->

> {{…}}

## Code scope

<!-- required on every feature/bugfix gate (design-stage seed onward). Repo-relative paths the agent may read and change.
     Path / Area / Today / Change — or one row "this repo only." Code scope MUST NOT relocate author-chosen home tree.
     Older untouched folders may omit this section until a future `/spec update` migration. -->

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| {{path, or "this repo only."}} | {{area}} | {{what it does today}} | {{what this work changes}} |

## Flow

<!-- required. Stakeholder glance; checkboxes mirror frontmatter progress. Do not read Flow to choose the next offer.
     Stage rows are GFM task-list items (or Tech docs **n/a** on lean). Connector lines are bare (not list items) so they sit between checkboxes without competing for the bullet slot.
     Connector labels stay fixed (_human gate_ / _ai or human gate_); only checkboxes and _(current)_ track Progress. -->

Stakeholder glance of folder progress. Checkboxes mirror Progress; Progress stays canonical. See this tree’s `README.md` for the lifecycle sequence diagram.

- [x] **Design** — Scope accepted; Design stays the human baseline _(current)_.
⬇︎ _human gate_
- [ ] **Tech docs** — Technical docs and Present? settled.
⬇︎ _human gate_
- [ ] **Plan** — Implementation plan written.
⬇︎ _ai or human gate_
- [ ] **Implementing** — Phases in progress.
⬇︎ _human gate_
- [ ] **Archive** — Folder moved when work is finished.

## Present?

<!-- optional at Design create (pending rows OK). Settled at tech promote or lean packet first write. Tokens: yes | folded → … | not needed | pending. Do not invent ## Phases here.
     New gates: Doc column values are tech and ui only (R2 (present settlement)). Folded tech points at Design Technical notes › Technical (or equal), not a Rules/Contracts split.
     > **Agent — Preserve:** Gates that already list logic / contracts / ui MUST keep those Doc values. Do not rewrite historical Present? tables during unrelated edits (R13 (historical dual-read)). -->

| Doc | Present? | Reason |
| --- | -------- | ------ |
| tech | pending | {{…}} |
| ui | pending | {{…}} |

<!-- Historical three-row Present? (dual-read only — do not emit on new gates):
| Doc | Present? | Reason |
| --- | -------- | ------ |
| logic | … | … |
| contracts | … | … |
| ui | … | … |
-->

<!-- Plan-or-later only (R5 / D8): after ## Present?, emit ## Phases with D6 columns except Status.
     Do not include a Status column — status lives in frontmatter phase_status only (R6 / D2 / D10).
     Design and tech emits MUST omit this section entirely. -->
