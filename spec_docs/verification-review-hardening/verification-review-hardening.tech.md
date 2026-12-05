# Verification review hardening — technical

Technical surface for **verification-review-hardening**. [verification-review-hardening.design.md](./verification-review-hardening.design.md) owns scope, non-goals, and decisions. Cite them in full form (`see D1 (hard stop drift)`).

## SL1 (check ownership)

Constrains when plan and design-quality may set scenario **Check** / Gates owner `agent`.

It leaves Medium/High pre-code drift and the five-point review rubric to the other slices.

> **Agent — Mirror:** Copy the existing Gates owner definitions and Phase close Bad / Good rows in `skills/spec/stages/plan.md` and `skills/spec/design-quality.md`. Extend those tables the same way sibling precision and blueprint checks were added.

> **Agent — Update callers:**
>
> - `skills/spec/stages/plan.md` › Gates owner bullet under Phases from tech slices
> - `skills/spec/design-quality.md` › `## Phase close` › How to apply
> - `skills/spec/design-quality.md` › Bad vs good › Phase close
> - `skills/spec/design-quality.md` › `## Ready to implement` (new executable-owner row)
> - `skills/spec/stages/implement.md` › Match the session to the tier / verify bullet (Verify tiers `none` path)

### Rules

**In short:** Executable logic needs committed automated tests. Owner `agent` stays for prose or observable artifacts with Close-out evidence. Throwaway manual runs do not close executable gates.

#### SL1/R1 (agent check bar) — Owner `agent` is not for executable logic

**Lands in:** `skills/spec/stages/plan.md` › Phases from tech slices › Gates owner bullet

**Lands in:** `skills/spec/design-quality.md` › `## Phase close` › How to apply

**Lands in:** `skills/spec/design-quality.md` › `## Ready to implement` (new row)

**Lands in:** `skills/spec/stages/implement.md` › Match the session to the tier / verify bullet (Verify tiers `none` path)

See G1 (automated check bar). When a scenario or Gates row checks executable behaviour under a Lands in line (rules, scripts, or other runnable logic), the owner MUST be `automated` and the phase Test plan MUST name the committed tests. Owner `agent` MUST NOT satisfy that gate.

| Subject under check | Allowed Check / Gates owner |
| ------------------- | --------------------------- |
| Executable behaviour (code, script, rule engine) | `automated` only |
| Prose doc or skill wording the agent can quote | `agent` (Close-out evidence required) |
| Observable layout, copy, or UI the agent can capture | `agent` (prefer over `human`; Close-out evidence required) |
| Auth, secrets, stored-data, migration, or host the agent cannot run | `human` |

Throwaway manual runs (ad-hoc REPL, one-off shell, uncommitted scratch) MUST NOT count as `automated` evidence for executable logic.

A Verify tiers row of `none` MUST NOT authorize owner `agent` for executable behaviour under a Lands in line. Those rows stay `automated` with named committed tests, or the plan is defective.

Ready to implement and Phase close Bad / Good MUST gain an explicit check: scenario Check / Gates owner MUST NOT be `agent` when the subject is executable behaviour under a Lands in line; the Test plan MUST name the automated tests.

Implement's Verify tiers `none` path MUST match that bar: for executable behaviour under a Lands in line, `none` does not open owner `agent`; non-executable review-observable evidence may still use `agent` with Close-out evidence (or Close `human` when a person must judge).

> **Agent — Preserve:** Prefer `agent` over `human` for observable visual and copy checks. Auth, secrets, stored-data, and migrations stay `human`. Close remains only `automated` or `human` (owner `agent` still counts as automated for Close). No TDD mandate unless Project conventions already require it. The existing Verify tiers `none` path for non-executable, review-observable evidence stays for those non-executable cases only.

#### SL1/R2 (agent evidence) — Agent rows need reproducible Close-out evidence

**Lands in:** `skills/spec/stages/plan.md` › Gates owner bullet (evidence clause)

**Lands in:** `skills/spec/design-quality.md` › Bad vs good › Phase close

See G1 (automated check bar). When owner is `agent`, Close-out MUST name the check and an evidence ref (path, screenshot, or artifact). A missing evidence ref is a fail for that row at review.

Examples:

- Input: Layout Check `agent`, Close-out cites screenshot path → Output: row may pass.
- Input: Layout Check `agent`, Close-out says "looks fine" with no ref → Output: row fails.

## SL2 (pre-code drift)

Adds a hard-stop Lands in existence and symbol check before coding on Medium and High phases.

It leaves check-owner policy and the review rubric to the other slices.

> **Agent — Mirror:** Extend the existing "Match the session to the tier" bullets in `skills/spec/stages/implement.md`. Keep Low's lighter pre-code bar. Copy the hard-stop / Blocked Close-out shape used elsewhere in that stage.

> **Agent — Update callers:**
>
> - `skills/spec/stages/implement.md` › Match the session to the tier (Medium and High pre-code step)
> - `skills/spec/stages/implement.md` › Status / Blocked Close-out path used when the pre-code miss parks the unit

### Rules

**In short:** Medium and High confirm each Lands in path and named symbol still match the tree before edits. A miss stops until the packet is fixed or an explicit Close-out departure is recorded.

#### SL2/R1 (lands in hard stop) — Stale Medium/High landing paths stop before code

**Lands in:** `skills/spec/stages/implement.md` › Match the session to the tier (new or extended Medium / High pre-code step)

See G2 (pre-code drift) and D1 (hard stop drift). Before writing code on a Medium or High phase (or combinable group whose highest tier is Medium or High), implement MUST confirm each Lands in path inside the unit's Read first range that is not marked `new` exists in the working tree, and each named non-`new` symbol still resolves where the tech doc says.

Skip path existence and symbol resolve when the Lands in symbol or mode is `new` (intentional create).

| Pre-code finding | Required action |
| ---------------- | --------------- |
| Non-`new` path missing or symbol gone, and no intentional departure | Stop. Do not edit code. Set Status `Blocked`. Fill Close-out **Blocked** with reason, date, and check id; command line `n/a — pre-code Lands in`. Free the active slot. Fix the packet or tech Lands in line, or record an explicit Close-out departure naming the new path or symbol, then resume |
| Path and symbol match (or line is `new`) | Continue with today's Medium / High session rules |
| Tier is Low | Keep today's lighter pre-code bar (no new hard stop) |

Soft warn-and-continue without a recorded departure MUST NOT be used for a miss.

> **Local choice:** For each Lands in symbol that is not `new`, treat resolve as: the path exists and contains that exact heading segment or identifier string (the `›` / extend-symbol token). Do not require AST or typecheck resolution.

> **Agent — Preserve:** Lands in lines on the technical spec stay the single binding file contract. Low tiers stay lighter. Explicit Close-out departure for a deliberate path change stays allowed.

## SL3 (review rubric)

Defines the five-point implement review rubric and the analysis-checklist flags that keep it from becoming checkbox theatre.

It leaves check-owner policy and pre-code drift to the other slices.

> **Agent — Mirror:** Extend the existing Review gate packet and pass/fail flow in `skills/spec/stages/implement.md`. Add analysis-checklist rows the same way sibling precision and blueprint checks were added. Keep exactly one review subagent.

> **Agent — Update callers:**
>
> - `skills/spec/stages/implement.md` › `## Review gate`
> - `skills/spec/analysis-checklist.md` › Missing — implementation (assertion-quality row)

### Rules

**In short:** Every implementation review scores five concrete points before Ready or Done. Empty or tautological assertions fail. Dual reviewers stay forbidden.

#### SL3/R1 (five-point rubric) — Review scores five fixed points

**Lands in:** `skills/spec/stages/implement.md` › `## Review gate`

See G3 (review rubric). After the worker marks `Reviewing`, the single review subagent MUST score the unit against all five points below before `pass` or `fail`. A phase MUST NOT move to `Done` or `Awaiting sign-off` until that review passes (or fails into the existing autofix / Blocked path).

| Point | Pass when |
| ----- | --------- |
| Diff vs Lands in | Changed paths match Lands in lines inside Read first, or Close-out records an explicit departure |
| Rule-by-rule | Each in-scope rule (full ID) is satisfied or an explicit deviation is recorded |
| Out of scope | Diff does not deliver Design Out of scope items |
| Test assertion quality | Required automated tests assert behaviour, not empty or tautological checks (see SL3/R2 (assertion quality)) |
| Close-out integrity | Close-out names verify results, agent evidence refs where needed, and deviations; scenario title ticks match passed Gates rows |

The Review packet MUST still include today's required fields. The five points are the scoring bar, not a second reviewer.

> **Local choice:** For the Out of scope rubric point, the review subagent reads `<slug>.design.md` › Out of scope directly. Do not add an Out of scope field to the Review packet table.

> **Local choice:** Reviewer verdict stays `pass` or `fail`. On `fail`, findings MUST name which of the five points failed. Do not add a second scored table or new Review packet columns for the five points.

> **Agent — Preserve:** Exactly one review subagent per unit. One autofix then re-check of findings only. Dual-reviewer loops stay forbidden. Human Gates rows still require person accept.

#### SL3/R2 (assertion quality) — Empty or tautological tests fail the rubric

**Lands in:** `skills/spec/analysis-checklist.md` › Missing — implementation (new assertion-quality row)

**Lands in:** `skills/spec/stages/implement.md` › `## Review gate` (test assertion quality point)

See G3 (review rubric) and Design Concerns › Rubric as checkbox theatre. The review and audit checklist MUST flag tests that assert only `true`, empty bodies, or statements that cannot fail for the behaviour under test. Such tests MUST NOT satisfy the test assertion quality point.

> **Local choice:** Add the empty or tautological-assertion flag under analysis-checklist › Missing — implementation. Do not also add parallel rows under Conflicts or Docs versus code in this change.

Examples:

- Input: Test plan required a negative path; suite only `expect(true).toBe(true)` → Output: fail test assertion quality.
- Input: Test asserts thrown error code and returned state for the named rule → Output: pass that point.
