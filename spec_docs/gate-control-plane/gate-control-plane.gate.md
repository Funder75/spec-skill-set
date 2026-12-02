---
kind: feature
epic: n/a
depends_on: "—"
work_item: n/a
tracker_spec_url: n/a
progress: implementing
phase_status:
  "1": Done
  "2": Done
  "3": Done
---

# Gate control plane — gate

## Source

> Chat analysis of Alternative A (full control-plane gate), plus prior gate sidecar work under `spec_docs/archive/stakeholder-first-design-gate/`. Metadata collapse taken from Cursor plan `spec_template_reorder` (Lead with Approach deferred). Settled in create: design-only packet, Approach A (keep `.plan.md` name; phase status on gate only). Later settled: gate YAML frontmatter as write home for identity, tracker ids, Progress, and per-phase Status only; Present? stays body (`see D10 (frontmatter write home)`).

## Flow

Stakeholder glance of folder progress. Checkmarks mirror Progress; Progress stays canonical.

- [x] **Design** — Scope accepted; Design stays the human baseline.
- [x] **Tech** — Technical docs and Present? settled.
- [x] **Plan** — Implementation plan written.
- [ ] **Implementing** — Phases in progress _(current)_.
- [ ] **Archive** — Folder moved when work is finished.

## Present?

| Doc | Present? | Reason |
| --- | -------- | ------ |
| logic | yes | emit bar: nine+ rules and progressive stage transitions |
| contracts | folded → [Technical notes › Contracts](./gate-control-plane.spec.md#contracts) | gate frontmatter + Phases column split |
| ui | not needed | no binding UI tables or component paths |
| plan | yes | implementation plan written |

## Phases

| Phase | Name | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ---- | ----- | ---------- | --------------- | ------------- |
| **1** | Gate template and Info | High | automated | — | — | n/a |
| **2** | Phases index | High | automated | 1 | — | n/a |
| **3** | Packets and docs | Medium | automated | 2 | — | n/a |
