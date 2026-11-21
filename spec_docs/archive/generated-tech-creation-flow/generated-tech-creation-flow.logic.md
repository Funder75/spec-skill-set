# Generated tech-creation flow — business logic

> Created because: multi-step Flow emit/refresh workflow with Progress-mirror and n/a transitions

Rules for **generated-tech-creation-flow**. [generated-tech-creation-flow.spec.md](./generated-tech-creation-flow.spec.md) owns scope, non-goals, glossary, journeys, and decisions; cite them in full form (`see D1 (gate flow)`). Do not restate those Design-owned facts here.

## TL;DR

- Gate create writes a stakeholder `## Flow` checklist that mirrors Progress only.
- Every Progress write on the gate refreshes checkmarks; skipped Tech stays n/a.
- `/spec next` and stage detection keep reading Progress, never Flow.

## Rules

### R1 (emit on create)

**Lands in:** `skills/spec/stages/tech-specs.md` › Update folder gate; `skills/spec/stages/create-spec.md` › lean-packet gate write

- When the agent first creates `<slug>.gate.md`, it MUST also write a `## Flow` checklist on that gate (see G1 (visible checklist), D1 (gate flow), D3 (lean gate flow)).
- The checklist MUST cover the coarse path Design, Tech, Plan, Implementing, and Archive only.
- The checklist MUST use stakeholder-readable prose, not stage-file instructions.
- Flow MUST live on the gate only. Design, logic, contracts, and new sibling roles MUST NOT become the Flow home.

> **Preserve:** S4 (promotion contract) Kind, Progress, and Present? on the gate. Historical Progress-on-Design folders with no gate stay out of scope (compatibility only).

### R2 (refresh on progress)

**Lands in:** `skills/spec/stages/tech-specs.md`; `skills/spec/stages/plan.md` › Update folder Progress; `skills/spec/stages/implement.md` › first implementing write and Archive

- Whenever a stage updates `**Progress:**` on `<slug>.gate.md`, it MUST refresh Flow checkmarks in the same write (see G2 (mirror only)).
- A Progress write that leaves Flow stale MUST NOT ship.
- Skipped-step n/a markers MUST stay n/a across later Progress advances (see D5 (na wording)).

### R3 (progress canonical)

**Lands in:** `skills/spec/SKILL.md` › Stage detection / `/spec next`

- Stage detection and `/spec next` MUST continue to read Progress (and Present?) for routing.
- They MUST NOT read Flow to choose the next offer (see D4 (progress canonical)).
- Flow MUST NOT invent phase status, Done/Deferred rows, or a parallel progress enum.
- Agents MUST NOT tick Flow without updating Progress.

### R4 (checklist shape)

**Lands in:** `skills/spec/stages/tech-specs.md` › gate body shape; `skills/spec/stages/create-spec.md` › lean gate body

- `## Flow` MUST sit above `## Present?` on the gate.
- Flow MUST open with one short intro line that it is a stakeholder glance and mirrors Progress.
- Each coarse row MUST be one of three states: checked (completed), open (still ahead or current), or n/a (intentionally skipped).
- The current Progress value's matching open row SHOULD say it is current in the row prose.
- Flow MUST NOT list plan phases.

**Advisory gate Flow sketch** (paths advisory; three states binding):

```text
## Flow

Stakeholder glance of folder progress. Checkmarks mirror Progress; Progress stays canonical.

- [x] **Design** — Scope accepted; Design stays the human baseline.
- [ ] **Tech** — Technical docs and Present? settled _(current)_.
- [ ] **Plan** — Implementation plan written.
- [ ] **Implementing** — Phases in progress.
- [ ] **Archive** — Folder moved when work is finished.

## Present?
…
```

Lean packet at `Progress: plan` (Tech never promoted):

```text
- [x] **Design** — Scope accepted; Design stays the human baseline.
- **n/a** **Tech** — No separate Tech promote (Present? folded / not needed).
- [ ] **Plan** — Implementation plan written _(current)_.
- [ ] **Implementing** — Phases in progress.
- [ ] **Archive** — Folder moved when work is finished.
```

### R5 (na skipped tech)

**Lands in:** `skills/spec/stages/create-spec.md` › lean-packet gate write; Flow refresh in plan / implement

- On a lean-packet first gate, the Tech Flow row MUST use the n/a marker, not checked and not open (see D5 (na wording), D3 (lean gate flow)).
- Later Progress advances MUST keep that Tech n/a marker.
- n/a MUST NOT become a Progress value.

### R6 (role copy)

**Lands in:** `skills/spec/SKILL.md` › Folder gate role; `skills/spec/templates/spec-docs-readme.md`; `spec_docs/README.md`

- Gate role copy MUST name Flow as the stakeholder glance on the gate.
- Role copy MUST keep Progress as the canonical folder gate and Present? as the sibling emit contract.
- Copy MUST NOT imply that Flow drives `/spec next`.

## Actors and entry points

| Entry point | User action | System response | Handled by |
| ----------- | ----------- | --------------- | ---------- |
| Tech promote | Author promotes Design | Gate + Flow at Progress tech | `tech-specs.md` › Update folder gate |
| Lean create | Author finishes lean packet | Gate + Flow; Tech n/a; Progress plan | `create-spec.md` › lean gate write |
| Plan promote | Author creates plan | Progress plan; Flow refreshed | `plan.md` › Update folder Progress |
| Implement / archive | Author implements or archives | Progress implementing or archived; Flow refreshed | `implement.md` |
| `/spec next` | Author asks what next | Offer from Progress, not Flow | `SKILL.md` › Stage detection |

## Workflows

### Emit Flow when the gate appears

1. Create or update `<slug>.gate.md` with Kind, Progress, and Present? — `tech-specs.md` or `create-spec.md`.
2. Write `## Flow` above Present? with the five coarse rows — same write.
3. Set checkmarks from the Progress mirror table below; lean Tech uses n/a — R4 (checklist shape), R5 (na skipped tech).
4. Leave Design free of Flow, Progress, Depth, Present?, and Doc index.

### Refresh Flow when Progress advances

1. Update `**Progress:**` on the gate (canonical) — owning stage.
2. Recompute Flow checkmarks from the new Progress; keep any n/a rows — R2 (refresh on progress).
3. Do not change `/spec next` to read Flow — R3 (progress canonical).

## States and transitions

**In short:** Flow rows mirror Progress. Tech may stay n/a on lean gates.

| Progress | Design | Tech | Plan | Implementing | Archive |
| -------- | ------ | ---- | ---- | ------------ | ------- |
| `tech` | checked | open (current) | open | open | open |
| `plan` (after Tech) | checked | checked | open (current) | open | open |
| `plan` (lean) | checked | n/a | open (current) | open | open |
| `implementing` | checked | checked or n/a | checked | open (current) | open |
| `archived` | checked | checked or n/a | checked | checked | checked |

- **Event.** Stage sets gate Progress.
- **Guard.** Gate exists (or is being created in the same write).
- **Side effect.** Refresh Flow; never invent phase rows.

## Conditions and error cases

| Rule | Condition | Behaviour | Handled by | User message |
| ---- | --------- | --------- | ---------- | ------------ |
| R1 (emit on create) | Gate create omits Flow | Defect; rewrite gate with Flow | owning stage | — |
| R2 (refresh on progress) | Progress advanced; Flow stale | Defect; refresh in same write | owning stage | — |
| R3 (progress canonical) | Agent routes from Flow ticks | Reject; read Progress | `SKILL.md` | — |
| R5 (na skipped tech) | Lean Tech marked checked or open | Reject; use n/a | `create-spec.md` | — |

## Interactions with existing domain

- **Folder gate** (`skills/spec/SKILL.md` › Folder gate; S4 (promotion contract)): Flow is an added section on the same sidecar. Present? and Progress stay as today.
- **Progress** (gate `**Progress:**` line): Canonical status; Flow only mirrors it.
- **Present?** (gate table): Sibling emit contract; Flow does not replace or restate Present? rows.
