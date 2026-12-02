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

## Flow

<!-- required. Stakeholder glance; checkmarks mirror frontmatter progress. Do not read Flow to choose the next offer. -->

Stakeholder glance of folder progress. Checkmarks mirror Progress; Progress stays canonical.

- [x] **Design** — Scope accepted; Design stays the human baseline _(current)_.
- [ ] **Tech** — Technical docs and Present? settled.
- [ ] **Plan** — Implementation plan written.
- [ ] **Implementing** — Phases in progress.
- [ ] **Archive** — Folder moved when work is finished.

## Present?

<!-- optional at Design create (pending rows OK). Settled at tech promote or lean packet first write. Tokens: yes | folded → … | not needed | pending. Do not invent ## Phases here. -->

| Doc | Present? | Reason |
| --- | -------- | ------ |
| logic | pending | {{…}} |
| contracts | pending | {{…}} |
| ui | pending | {{…}} |

<!-- Plan-or-later only (R5 / D8): after ## Present?, emit ## Phases with D6 columns except Status.
     Do not include a Status column — status lives in frontmatter phase_status only (R6 / D2 / D10).
     Design and tech emits MUST omit this section entirely. -->
