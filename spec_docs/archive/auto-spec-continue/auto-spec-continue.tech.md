# Auto-continue until ready to implement — technical

Technical surface for **auto-spec-continue**. [auto-spec-continue.design.md](./auto-spec-continue.design.md) owns scope, non-goals, journeys, and decisions; cite them in full form (`see D3 (any question stops)`). Do not restate those Design-owned facts here.

## Shared

Session mode and the open-question scan every opt-in surface and chain step share.

> **Agent — Mirror:** `skills/spec/stages/tech-specs.md` › Wait for approve or edit › **Session auto-continue**. Keep the same stop-vs-skip wording in `stages/plan.md` › Wait › **Session auto-continue**, create-spec Fixed-choice / design-approve skip, and audit offer prose.

> **Agent — Update callers:**
>
> - `skills/spec/SKILL.md` › Fixed-choice asks — add create auto-continue to the moments list
> - `skills/spec/templates/spec-docs-readme.md` and `spec_docs/README.md` — keep lifecycle prose aligned when chain wording changes (Documenting changes)

### Rules

#### Shared/R1 (session only)

**Lands in:** `skills/spec/SKILL.md` › Bounds · **No auto pipeline** (extend)

- Session auto-continue MUST exist only for the current agent run. See G1 (session opt-in) and D2 (session-only opt-in).
- MUST NOT write a durable frontmatter flag, Progress value, or Project-conventions default that keeps the mode on across runs.
- Cancel phrases in chat (“stop”, “pause auto-continue”) MUST clear the mode for the rest of this run.
- After a stop that listed open questions, resolving those questions MUST NOT re-arm the mode. The author MUST opt in again. See D6 (create asks) surfaces (4)–(5).

> **Agent — Local choice:** On cancel or pause, clear mode immediately. After the current stage body returns, MUST NOT start further chain steps. Leave docs already written.

#### Shared/R2 (open questions halt)

**Lands in:** `skills/spec/SKILL.md` › Stage detection (new scan callout near Progress resolution)

- Before any auto-continue write or stage chain step, the parent MUST scan open questions in order: Design, then Tech when present, then root `## Open questions` when present (skill open-cite resolve order already defines that sequence).
- When any concrete `Qn (short name)` item remains, the parent MUST stop, list each item with its one-line ask, and MUST NOT promote, soft-promote-confirm past questions, or chain further. See G3 (open questions stop) and D3 (any question stops).
- Soft-promote-confirm that would proceed while open questions remain MUST NOT run under auto-continue.

> **Agent — Local choice:** Only concrete `Qn (short name)` items count. An absent Open questions section, or a heading with no `Qn` items, means none remain.

| Mode | Open questions | Soft propose / next continue wait | Soft-promote-past-Qs |
| ---- | -------------- | --------------------------------- | -------------------- |
| Off | any / none | Keep today’s waits | Keep today’s soft-promote confirm |
| On | none | Skip wait; opt-in settles proposal | n/a (nothing to past) |
| On | any remain | Stop; list Qs | MUST NOT offer |

#### Shared/R3 (parent coordinator)

**Lands in:** `skills/spec/SKILL.md` › Subagents only (extend)

- The parent agent owns opt-in state and stage chaining. See G5 (coordinator shape) and D1 (parent coordinator).
- Create and audit MUST still MUST NOT spawn subagents for their core work.
- Existing isolation helpers (promote cold-reader; serial implement) stay allowed, with same-session fallback when Task or subagent tools are missing.
- MUST NOT become a thin one-subagent-per-stage dispatcher.
- Under auto-continue, after each cold-reader pass the parent MUST finish three-bucket triage: apply tighten-docs and safe-local, and record every ask-person finding as an Open question (existing cold-reader contract).
- When any ask-person finding remains (or an equivalent promote blocker that needs a person), the parent MUST halt the chain the same way as Shared/R2 (open questions halt) — list the items and MUST NOT keep chaining. See D7 (cold-reader ask-person stops).
- MUST NOT drop or defer ask-person findings solely to keep the runway moving.

## SL1 (session opt-in)

How the author turns the mode on or off for this run. Leaves stage chaining to SL2 (stage chaining) and the audit offer to SL3 (audit offer).

### Rules

#### SL1/R1 (create fixed choice)

**Lands in:** `skills/spec/stages/create-spec.md` › Chat design approval › Session auto-continue Fixed-choice · **new**

- Ordinary create and `/spec create spec for` (feature / bugfix) MUST offer a Fixed-choice auto-continue ask unless the author already opted in with clear wording in this run. See G1 (session opt-in) and D6 (create asks).
- Options: keep going until ready to implement (auto-continue); stop after Design + starter root (interactive). Interactive MUST be the default / recommended choice.
- `create epic` MUST NOT offer this ask.
- Timing: after Kind / home / must-asks are settling, before or with Chat design approval — not after Design is already written without the ask when opt-in was still unknown.
- On interactive: finish create as today (including today’s Chat design approval wait); do not chain.
- On auto-continue: echo that mode is on for this run, then apply SL1/R2 (careful asks) and SL1/R4 (design approve skip), then SL2 (stage chaining).

#### SL1/R2 (careful asks)

**Lands in:** `skills/spec/stages/create-spec.md` › Clarify before writing (extend under auto-continue)

- Under auto-continue, create MUST ask only clarifying questions Design still needs before writing or chaining. See G4 (careful design asks).
- Prefer settling answers in the session over recording open questions that would halt later stages.
- MUST NOT invent filler questions that block the runway.

#### SL1/R3 (clear wording elsewhere)

**Lands in:** `skills/spec/SKILL.md` › Infer, otherwise ask (extend `/spec next` / promote rows)

- Clear wording on `/spec next`, promote, or resume (“auto-continue”, “keep going until ready to implement”) MUST arm the mode for this run without a second Fixed-choice when the intent is unambiguous.
- When already armed, create MUST NOT ask the Fixed-choice again in the same run.

> **Agent — Local choice:** If wording is ambiguous, do not arm. On create, still offer the Fixed-choice when that surface applies. On next / promote / resume, keep interactive waits; do not invent a second ask unless create Fixed-choice applies.

#### SL1/R4 (design approve skip)

**Lands in:** `skills/spec/stages/create-spec.md` › Chat design approval › Session auto-continue · **new**

- After auto-continue is on and SL1/R2 (careful asks) has settled what Design needs, create MUST write Design + starter root and chain without a separate Chat design approval pause. See Fast path from create.
- Interactive path (opt-in off) keeps today’s Chat design approval wait unchanged.

## SL2 (stage chaining)

Resume from current Progress and run legal pre-implement stages without soft babysitting stops. Leaves opt-in detection to SL1 (session opt-in).

> **Agent — Mirror:** `skills/spec/stages/plan.md` › Wait for approve or edit › **Session auto-continue**. Keep tech and plan wait bullets in lockstep when editing either.

### Rules

#### SL2/R1 (resume and chain)

**Lands in:** `skills/spec/SKILL.md` › Stage detection · `/spec next` path (extend)

- While mode is on and Shared/R2 (open questions halt) does not fire, the parent MUST chain the next legal stages from current Progress through implementation phases. See G2 (resume anywhere).
- Soft `/spec next` “continue?” confirms MUST be skipped under opt-in when no open questions remain.
- Ready to implement means root `progress` is `plan` (or `implementing` only if phases already exist and the next offer would be implement) with a `## Phases` table present — the skill’s Stage detection “every phase Done → archive” is past this runway; the stop here is before the first implement offer. See D4 (stop before implement).
- When mode arms and the folder is already ready to implement, the parent MUST report that next step and MUST NOT chain, implement, or archive.
- MUST NOT start implement or archive under this feature.

> **Agent — Local choice:** Treat “ready to implement” as `progress: plan` with `## Phases` present and at least one phase not `Done`/`Deferred`-only completion; if every phase is already `Done` or only `Done` plus `Deferred`, report archive-eligible and still MUST NOT archive under this feature.

#### SL2/R2 (promote waits are soft)

**Lands in:** `skills/spec/stages/tech-specs.md` › Wait for approve or edit › **Session auto-continue** (extend existing)

- Under opt-in with no open questions, tech promote and phase promote MUST treat the session opt-in as settlement of the propose → approve/edit wait. See D5 (promote waits are soft).
- The parent MAY show the proposed shape or Phases glance in chat as progress. MUST NOT pause for a separate approve before writing when those conditions hold.
- When open questions remain, stop and list them; MUST NOT use soft-promote-confirm to proceed past them under auto-continue.
- Opt-in off keeps today’s propose → wait → write unchanged.

**Also lands in:** `skills/spec/stages/plan.md` › Wait for approve or edit › **Session auto-continue** (same rule, Tech/root Q homes)

#### SL2/R3 (pipeline exception)

**Lands in:** `skills/spec/SKILL.md` › Bounds · **No auto pipeline** (extend)

- **No auto pipeline** MUST keep blocking auto-invoke of tech or plan after Design approval when auto-continue is off.
- When mode is on and Shared/R2 (open questions halt) does not fire, the parent MUST auto-invoke the next legal pre-implement stage work in the same run (tech promote, then implementation phases) until ready to implement.
- Hard human needs (missing conventions that block writing, unlock-vs-deviate conflict, surprise SCM ask, or similar) still stop the chain; they are not soft waits.

> **Agent — Local choice:** If a stage body fails mid-chain (write error, tool failure beyond noted subagent fallback), stop chaining, report the error, leave docs as already written, and keep mode on for this run so the author can resume after fix unless they cancel.

### Flows or states

**In short:** One parent loop from current Progress to ready-for-implement.

1. Confirm mode on; if already ready to implement → report and stop (no chain).
2. Scan open questions (Shared/R2 (open questions halt)); if any remain → list and stop.
3. Else run the next legal stage body (create finish → tech promote → phase promote as Progress requires).
4. After each stage write (and its cold-reader triage when that stage runs one), re-scan open questions and ask-person leftovers (Shared/R2 (open questions halt), Shared/R3 (parent coordinator) / D7 (cold-reader ask-person stops)); halt if any remain.
5. When ready to implement → report that next step; do not open implement.

## SL3 (audit offer)

Read-only audit may hand the same runway to the parent. Leaves chaining rules to SL2 (stage chaining).

### Rules

#### SL3/R1 (offer after report)

**Lands in:** `skills/spec/stages/audit.md` › Recommended next step › Session auto-continue offer · **new**

- A full `/spec audit` on a pre-implement folder MAY offer session auto-continue when the folder can still advance toward implement **and** no open questions remain (Design, then Tech when present, then root — skill open-cite resolve order). See G6 (audit offer) and D8 (audit withholds when questions remain).
- MUST NOT offer when the folder is already ready to implement per SL2/R1 (resume and chain) (including archive-eligible).
- When any open question remains at audit time, the offer MUST be withheld. Audit still reports the findings; it MUST NOT arm mode or invite a runway that would halt on the next tick.
- Audit itself MUST stay read-only until the author accepts that offer.
- On accept, arm mode and chain under SL2 (stage chaining) from the folder’s current stage.
- On decline (or when the offer was withheld), write nothing beyond the audit report in chat.

#### SL3/R2 (critical findings)

**Lands in:** `skills/spec/stages/audit.md` › Recommended next step › Session auto-continue offer (extend)

- When the audit report includes any Critical finding, the parent MUST still show the Critical verdict in the audit report.
- The auto-continue offer MUST NOT appear as a bare “continue?” that hides that verdict.
- When any Critical finding is present, the parent MAY offer session auto-continue only together with an explicit “continue anyway” confirm (Fixed-choice when available). Do not subclass “safe to advance” Critical. See D9 (critical continue anyway) and G6 (audit offer).
- On “continue anyway”, arm mode and chain under SL2 (stage chaining) subject to SL3/R1 (offer after report) (open questions still withhold).
- On decline, write nothing beyond the audit report in chat.
