# Cold-reader ambiguity gate — technical

Technical surface for **cold-reader-ambiguity-gate**. [cold-reader-ambiguity-gate.design.md](./cold-reader-ambiguity-gate.design.md) owns scope, non-goals, and decisions. Cite them in full form (`see D1 (optional subagent)`).

This body owns one concern: the cold-reader pass that runs before Stop on tech promote and phase promote.

It leaves per-phase implement review and the five-point rubric to S4 (verification hardening).

> **Agent — Mirror:** Copy the existing `## Stop` placement and the Serial SDD “exactly one review subagent” wording in `skills/spec/stages/implement.md`. Extend Ready rows the same way sibling precision and blueprint checks were added.

> **Agent — Update callers:**
>
> - `skills/spec/stages/tech-specs.md` › `## Stop` (new step immediately before)
> - `skills/spec/stages/plan.md` › `## Stop` (new step immediately before)
> - `skills/spec/design-quality.md` › new `## Cold-reader pass`; `## Ready to implement`
> - `skills/spec/SKILL.md` › `## Read only what this turn needs` subagent bound
> - `spec_docs/todos.md` › `## Builder check on full-Depth specs`

### Rules

**In short:** Both promotes run a cold re-read before Stop. Findings triage into three buckets. Host mode picks subagent or same-session. Skill prose and todos stay aligned. No schema hop.

#### R1 (pass timing) — Cold-reader runs after write, before Stop

**Lands in:** `skills/spec/stages/tech-specs.md` › new subsection immediately before `## Stop`

**Lands in:** `skills/spec/stages/plan.md` › new subsection immediately before `## Stop`

See G1 (cold-reader pass) and D2 (both promotes). After the technical sibling or phase packets are written and the root update for that stage is done, the stage MUST run the cold-reader pass before the Stop reply.

| Stage | Artifact under review |
| ----- | --------------------- |
| Tech promote | Written `<slug>.tech.md` (and root Tech link / `tech: emitted` already applied) |
| Phase promote | Written root `## Phases` plus packets, linked against `<slug>.tech.md` contracts |

The pass MUST NOT replace human approvals at propose, soft-promote confirm, or archive. It MUST NOT edit application code.

> **Agent — Preserve:** Existing Stop chat duties stay after the pass. Soft-promote and proposal waits stay before the write.

#### R2 (cold inputs) — Review uses written files only

**Lands in:** `skills/spec/stages/tech-specs.md` › cold-reader subsection (same as R1 (pass timing))

**Lands in:** `skills/spec/stages/plan.md` › cold-reader subsection (same as R1 (pass timing))

**Lands in:** `skills/spec/design-quality.md` › `## Cold-reader pass`

See G1 (cold-reader pass). The reader MUST evaluate only the written promote artifacts plus cited Design or Tech contracts those artifacts already name. It MUST NOT fill gaps from chat memory.

The checklist home is `design-quality.md` › `## Cold-reader pass`. Both stages cite that section. They MUST NOT paste a second full checklist.

Minimum look-fors (binding):

- Missing interface, rule branch, or Lands in detail an implementer would have to invent
- Unstated error, empty, permission, or bootstrap edge the artifact touches
- Caller or mirror gap when a contract changes
- Product or behaviour fork with no Open question and no explicit local choice

The pass MUST NOT invent product scope. It only surfaces missing contracts, edges, and implementer guesses (see G2 (three-bucket triage)).

#### R3 (three buckets) — Every finding is triaged before Stop

**Lands in:** `skills/spec/stages/tech-specs.md` › cold-reader subsection

**Lands in:** `skills/spec/stages/plan.md` › cold-reader subsection

**Lands in:** `skills/spec/design-quality.md` › `## Cold-reader pass`

See G2 (three-bucket triage) and Design Notes › three buckets. Every finding MUST land in exactly one bucket below. Apply or record all findings before the Stop reply. Phase promote MUST finish this before phase 1 may start.

| Condition | Bucket | Action |
| --------- | ------ | ------ |
| Gap belongs in the technical sibling or phase packet and the answer is already known from Design or cited contracts | Tighten docs | Edit `<slug>.tech.md` or the phase packet in the same promote session |
| Gap needs a person (product, behaviour, or irreversible choice) | Ask person | Add `Qn (short name)` under Tech or root Open questions with Priority, Blocks, Owner |
| Gap is a reversible implementer detail with no product fork | Safe local choice | Write the choice into the artifact with an explicit local-choice marker; do not leave it only in chat |

Examples:

- Input: Lands in path named, symbol behaviour unspecified, Design already decided the behaviour → Output: Tighten docs (add the rule or interface line).
- Input: Persistence choice never decided in Design → Output: Ask person (new Q with Blocks naming phase 1 when that phase would guess).

Findings that would block phase 1 MUST set **Blocks** to that phase (or the gate it would cross). A silent “already fine” with no record is a defect when a look-for fired.

> **Agent — Preserve:** Soft-promote MUST NOT invent answers to listed Design questions. Post-lock product Qs stay on root; technical Qs stay on Tech (Shared/R3 (post-lock product root)).

#### R4 (host modes) — One read-only subagent when available; else same-session

**Lands in:** `skills/spec/SKILL.md` › subagent bound under `## Read only what this turn needs`

**Lands in:** `skills/spec/stages/tech-specs.md` › cold-reader subsection

**Lands in:** `skills/spec/stages/plan.md` › cold-reader subsection

See G3 (host modes) and D1 (optional subagent).

| Condition | Host |
| --------- | ---- |
| Task or subagent tools exist in the session | MAY spawn exactly one read-only cold-reader for that pass |
| Those tools do not exist | Parent MUST run the same checklist in-session as a bound cold re-read |

Subagent constraints when used:

- Exactly one cold-reader for the pass
- Read-only on application code
- May propose doc edits; the parent applies triage per R3 (three buckets)
- MUST NOT replace the per-phase implement review subagent

Same-session mode MUST still produce an explicit triage list. It MUST NOT invent Ask-person answers during the fallback (see Design › Concerns › Same-session rationalization).

`SKILL.md` MUST state this narrow promote exception. Create and audit MUST still not spawn subagents for other reasons. Serial implement SDD and its one review subagent per unit stay unchanged.

#### R5 (quality flags) — Ready and cold-reader checks name the gate

**Lands in:** `skills/spec/design-quality.md` › `## Cold-reader pass`

**Lands in:** `skills/spec/design-quality.md` › `## Ready to implement`

Add a `## Cold-reader pass` section that holds the checklist and the three-bucket table (single home for R2 (cold inputs) and R3 (three buckets)). Stages cite it.

Add Ready rows (Pass when). Use the same check names if analysis-checklist gains Flag when later under S4 (verification hardening); this folder does not require that sibling edit.

| Check | Pass when |
| ----- | --------- |
| Cold-reader before Stop | Tech promote and phase promote each record a completed cold-reader pass before Stop |
| Three-bucket complete | Every finding is tighten, ask-person, or safe-local with an artifact record |
| Phase-1 Blocks clear | No unresolved Tech or root Open question Blocks phase 1 after phase promote |

Update the design-quality intro so the cold-reader section is in scope for tech promote and phase promote, not plan-only Ready prose.

#### R6 (supersede todos) — Builder-check note points here

**Lands in:** `spec_docs/todos.md` › `## Builder check on full-Depth specs`

See D3 (supersede todos). Replace the open bound-conflict decision with a short superseded note that points at this folder (`spec_docs/cold-reader-ambiguity-gate/`). Depth-gated full-only wording MUST NOT remain as an independent open decision.

Keep surrounding todos sections untouched.

#### R7 (no schema hop) — Guidance leaves the schema integer

**Lands in:** `skills/spec/stages/tech-specs.md` › cold-reader subsection (prose only)

**Lands in:** `skills/spec/stages/plan.md` › cold-reader subsection (prose only)

**Lands in:** `skills/spec/design-quality.md` › `## Cold-reader pass`

**Lands in:** `skills/spec/SKILL.md` › subagent bound

See Design › Constraints › Scope. This change stays in stage prose, design-quality, SKILL bound text, and todos. `skills/spec/SCHEMA_VERSION` stays `1`. `skills/spec/UPDATE_CHANGES.md` gains no hop block. `skills/spec/scripts/validate` stays unchanged.

A later required heading or validate reject for a missing cold-reader record is the hop case.

> **Agent — Preserve:** Non-breaking edits still use the **No schema bump** box in `.github/PULL_REQUEST_TEMPLATE.md`.

### Data shapes

#### Cold-reader finding

**Lands in:** promote chat triage list and, when Ask-person or Safe-local, the written Open question or artifact marker — not a new on-disk schema file

| Field | Required | Fill |
| ----- | -------- | ---- |
| Look-for | yes | Which checklist item fired |
| Bucket | yes | `tighten` / `ask-person` / `safe-local` |
| Record | yes | Doc edit summary, `Qn (short name)`, or local-choice marker path |
| Blocks | when ask-person and phase-blocking | Phase id or gate name |

```markdown
- **Look-for:** Missing branch evidence on multi-condition rule
- **Bucket:** tighten
- **Record:** Added decision table under R2 (omit or pin) in `<slug>.tech.md`
```
