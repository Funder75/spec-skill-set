# Design quality

Judgment bar for promote readiness and implementation phases. Tech promote and phase promote read [Cold-reader pass](#cold-reader-pass) immediately before Stop. Phase promote and audits that rate sizing, tier, or close also use the Ready and phase sections below (R9 (helper doc cites)). The short Ready walk also lives in [stages/plan.md](stages/plan.md).

Do not copy this file into `spec_docs/<slug>/`. Spec folders use the templates.

---

## Cold-reader pass

**In short:** After the promote write, re-read only the written artifacts. Triage every finding before Stop.

Tech promote and phase promote run this pass immediately before Stop in [stages/tech-specs.md](stages/tech-specs.md) and [stages/plan.md](stages/plan.md). Stages cite this section. They MUST NOT paste a second full checklist.

### Checklist

Evaluate only the written promote artifacts plus cited Design or Tech contracts those artifacts already name. MUST NOT fill gaps from chat memory.

Look-fors:

- Missing interface, rule branch, or Lands in detail an implementer would have to invent
- Unstated error, empty, permission, or bootstrap edge the artifact touches
- Caller or mirror gap when a contract changes
- Product or behaviour fork with no Open question and no explicit local choice

MUST NOT invent product scope. Surface missing contracts, edges, and implementer guesses only.

### Three-bucket triage

Every finding MUST land in exactly one bucket. Apply or record all findings before the Stop reply. Phase promote MUST finish this before phase 1 may start.

| Condition | Bucket | Action |
| --------- | ------ | ------ |
| Gap belongs in the technical sibling or phase packet and the answer is already known from Design or cited contracts | Tighten docs | Edit `<slug>.tech.md` or the phase packet in the same promote session |
| Gap needs a person (product, behaviour, or irreversible choice) | Ask person | Add `Qn (short name)` under Tech or root Open questions with Priority, Blocks, Owner |
| Gap is a reversible implementer detail with no product fork | Safe local choice | Write the choice into the artifact with an explicit local-choice marker; do not leave it only in chat |

Findings that would block phase 1 MUST set **Blocks** to that phase (or the gate it would cross). A silent “already fine” with no record is a defect when a look-for fired.

---

## Ready to implement

Before handing the folder to an implement session:

| Check | Pass when |
| ----- | --------- |
| **Cold-reader before Stop** | Tech promote and phase promote each record a completed cold-reader pass before Stop |
| **Three-bucket complete** | Every finding is tighten, ask-person, or safe-local with an artifact record |
| **Phase-1 Blocks clear** | No unresolved Tech or root Open question Blocks phase 1 after phase promote |
| **Implementer test** | Someone who was not in the chat can run phase 1 using only the plan, the linked sections, and the **Lands in** lines |
| **Decisions closed or Open** | Every architecture, persistence, or UX fork is a **D** or a **Q** item |
| **Traceability** | Each goal is in a **Covers** line; phases list their rules, scenarios, and Done when |
| **Named IDs** | Every `G`, `R`, `D`, `Q` citation uses the full form, such as `G1 (short name)` (including scoped `SL…/R…` / `Shared/R…` when vertical tech is present) |
| **Journey trace** | **Feature / missing Kind:** each acceptance scenario has a title-line checkbox, names its journey step or `Journey: —`, and a **Check** of `automated`, `agent`, or `human`; for UI-bearing features with `<slug>.tech.md`, screen-touching steps cite the owning tech **UI** subsection (or Shared UI) when binding states exist without restating Design layout. **Kind: bugfix:** each scenario Traces 1:1 to a behaviour-list item; at least one scenario is marked Regression; the regression Close-out shape (red-before-green) is noted for implement |
| **Read first** | Each phase links whole slices, or the flat tech document when there are no slices. Multi-slice vertical tech: whole contiguous slices (**Shared** when needed, plus target slices). Flat body: one document-level tech cite spanning first content heading through end (or through **Cross-cutting**) — R10 (contiguous read first), SL3/R3 (read first cites tech). MUST NOT invent fake `SL` wrappers for flat tech. Do not cite Design because `tech` was `skipped`. Historical `.logic.md`, `.contracts.md`, and `.ui.md` keep per-section anchors until a person converts them |
| **Approach UI wiring** | Component and state detail stays in the tech **UI** subsection. **Approach**, when present, does not restate UI tables and does not use a file-path list that replaces Lands in. Symbol-level wiring notes are allowed (SL3/R2 (approach optional)) |
| **Approach as file list** | **Approach**, when present, has no file-path build list that replaces Lands in |
| **Empty Test plan** | Each executable phase has a filled Test plan; doc-only phases omit or mark n/a with a reason |
| **Approach omit noise** | Approach is omitted when it would only restate covered slices |
| **Slice coverage** | When sliced vertical tech is present: every slice appears in ≥1 phase or dotted sub-phase **Covers**; small or coupled slices combine by default; no Shared-only / types-only phase (R9 (phases from slices), D10 (slice phase cardinality)). Skip when historical horizontal docs only, flat-without-footer, or historical Present? `not needed`. Do not pass because tech was skipped |
| **Shared landing** | When **Shared** is non-empty: it rides with the first phase that exercises it — not a standalone unverifiable phase (R9 (phases from slices)) |
| **Cross-cutting readiness** | When tech has **Cross-cutting boundaries and rollout**: every migration, secret, authentication, stored-data, accessibility, responsive breakpoint, or iframe / host UI boundary maps to at least one Pre-flight row, Ask-before stop, or Gates / Close owner. Prefer `agent` for observable visual, layout, or copy checks; keep `human` for auth, host, device, non-observable behaviour, secrets, stored-data, and migrations — a Pre-flight note MUST NOT replace required human Close (R11 (crosscut to gates)). Skip when no Cross-cutting section exists |
| **Failure modes** | Empty, error, and permission (or an explicit "n/a") where the work touches users or stored data |
| **Phase sizing** | As few phases as safely possible; verify for the phase tier passes at the end; split only for a real reason — see [Phase sizing](#phase-sizing) |
| **Tier** | Each phase has a tier and a reason naming its deciding factor. The tier is rated for that phase alone, and the gate Phases / plan overview label matches the phase block — see [Phase tier](#phase-tier) |
| **Close** | Gate Phases **Close** (and the plan overview cell) is `automated` or `human` and matches the phase line. Every scenario **Check** appears in **Gates**. `automated` only when every owner is `automated` or `agent` — see [Phase close](#phase-close) |
| **Executable owner** | Scenario **Check** / Gates owner is not `agent` when the subject is executable behaviour under a **Lands in** line; the **Test plan** names the committed automated tests |
| **Non-goals are real** | Out-of-scope names concrete deferrals |
| **Concrete paths** | **Lands in** lines name real modules discovered while exploring (SL2/R1 (lines bind)) |
| **New files justified** | Every **Lands in** line that says new has a one-line reason. Default is extend (SL2/R1 (lines bind)) |
| **Risks are selective** | Risks only list items that change approach, sequencing, or testing |
| **Spec and siblings agree** | No scope, glossary, or non-goal drift between `<slug>.spec.md` and the other docs |
| **Open questions Blocks** | A Tech (or root) Q item MAY remain only when its **Blocks** line does not include phase 1 (SL2/R4 (phase one blocks)). Ready checks look at Tech Open questions (and root when present) — not Design product Open questions |
| **Loose wire contract** | Each wire line is an exact token or `n/a` |
| **Missing branch evidence** | Each multi-condition rule has a table or two examples |
| **Empty pin** | No empty Interfaces block, branch table, or caller callout |
| **Missing mirror or callers** | Each pattern and caller found by the Lands in / nearby-tests search has its callout |

Multi-phase serial implement expects a brief-sized phase packet (linked **Read first**, **Done when**, **Close**, and **Gates**) so the orchestrator can build the chat-only phase brief without the full plan.

---

## Phase sizing

**Default: as few phases as safely possible.** A phase is one reviewable outcome. Extra phases cost a full session of loading the plan, the linked docs, and the source.

**Split a phase only when one of these is true:**

- It would span unrelated surfaces.
- It cannot reach a passing verify partway through.
- It is honestly easier to review in two passes, for a stated reason.

**Do not split a phase just because:**

- The suggested approach has several tightly coupled steps.
- It feels tidier to use one phase per file or per layer when those layers always ship together.
- Vertical tech has one slice per capability — slices inform phases; they MUST NOT force one phase per slice (D10 (slice phase cardinality)). Combine small or coupled slices by default. Split one slice into dotted `N.M` sub-phases only for verify or human-close boundaries. MUST NOT invent a Shared-only / types-only phase (R9 (phases from slices)).

A typical spec lands in **2–5 phases**. More than that needs a one-line reason under the gate body **Phases** table (and the plan packet-index overview that mirrors it). No reason is a finding for an audit.

Name true siblings in **Combinable with** so a later implement session can combine them. **Depends on** is the order gate. Add a Mermaid graph only when there are more than four phases; the gate **Phases** table is the structural source of truth when present (plan overview Status is not — see R7 (packets on plan)).

Place human-checked work as late as **Depends on** allows. A migration, auth, or secrets phase that a later automated phase does not need can sit after that automated work, so person sign-off does not stall independent units.

Deferrals belong in **Non-goals**. There is no stretch list.

---

## Phase tier

**Tier** rates how hard this phase is to implement correctly, assuming every phase in its **Depends on** cell is already `Done`. It exists so the implementer, person or agent, can choose effort: which model to use, how hard to reason, how much to read, and how carefully to check.

It rates complexity, not size. File count and line count do not set the tier. It rates this phase, not the feature. A late phase of a hard feature can be Low.

The tier selects the default row in **Verify tiers**. A phase that needs a stronger check names that command in **Done when** and keeps its tier. Config, dependency, or generated-type changes that only a full `build` catches are the usual case. Who may mark the phase `Done` is [Phase close](#phase-close), not the tier.

### Levels

- **Low.** The implementer applies a change that is already decided. The deliverables and tech docs say what to write. Mistakes show up in lint or typecheck. Size does not matter: a rename across 40 files can be Low.
- **Medium.** The implementer makes local design choices within a known pattern. That includes composing existing pieces, wiring a new view, route, or composable, and handling the listed empty, error, and permission states. Mistakes show up in typecheck or when running the feature locally.
- **High.** The implementer has to reason about behaviour that cannot be seen in one place: ordering, lifecycle, contracts other code relies on, security, or stored data. Mistakes can pass lint and typecheck, then surface only at runtime, on another surface, or for another user.

### Factors that raise complexity

- A new or changed contract that other code relies on: an exported SDK symbol, a cross-service or iframe message, an event payload, route params or query, or a shared composable signature.
- A persisted or shared state shape, such as `localStorage` keys or cached data, especially when existing stored values must keep working.
- Async ordering and lifecycle: races, cancellation, subscriptions and cleanup, router guards, handshakes, and retries.
- Auth, permissions, tenancy, or secrets.
- Many interacting rules or edge cases, such as several **R** rows with exceptions or a state machine.
- A wide blast radius: changed behaviour in code many callers use, or removing legacy code whose callers are hard to find.
- No pattern to follow: the first instance of something in this repo, or an unfamiliar or poorly documented third-party API.
- Weak feedback: the result can only be verified by a person, inside an embedding host, or at build time. A person-only result sets **Close** to `human`. A build command in **Done when** can stay **Close** `automated`.
- The phase deliberately leaves real choices to the implementer.

### Factors that lower complexity

- A nearby example the phase can copy, because it is the second instance of an existing pattern.
- Mechanical or repetitive edits.
- A fully specified change, where field tables, copy, and rules are already in the tech docs.
- Strong feedback: typecheck catches most mistakes, and the behaviour is visible when the page runs.
- Additive and isolated work, such as a new view nobody else imports, that is easy to revert.

### How to apply

- Start from the strongest factor that raises complexity. Drop one level only when a lowering factor clearly covers that same factor.
- Write a one-line reason naming the deciding factor, for example `High — overlay cleanup order across router navigation`.
- A combinable group takes the highest tier among its members. A sub-task takes its phase's tier.
- Tier is not a reason to split. Use [Phase sizing](#phase-sizing). A phase that is High because it bundles an unrelated hard part already meets the unrelated-surfaces split rule. Tier is not **Close**. A High phase can be `automated` when commands cover it. A Low phase can be `human` when a person must look.
- Read **Complexity hotspots** in `spec_docs/README.md` when that subsection has filled bullets. It names project areas the generic factors cannot see. An empty list means none yet — use the generic rubric.

---

## Phase close

**Close** says whether this phase can finish with no person. Tier is how hard the work is. Close is who must sign off.

The gate Phases **Close** cell, the plan overview **Close** cell, and the phase **Close** line use the same word.

- **automated.** The implementer runs the **Verify tiers** command and the scenario checks owned `automated` or `agent`. The parent runs one review subagent. On pass, the parent marks `Done` and may start the next ready unit.
- **human.** The same agent verify and review run first. On pass, status moves to `Awaiting sign-off` until a person accepts. The runner may start other ready units meanwhile.

### How to apply

- Set each acceptance scenario **Check** to `automated`, `agent`, or `human`.
- **automated** when a command, a test, or the review can show the result from the repo.
- **agent** when the implementer can observe the result in-session and record evidence (for example a browser layout or on-screen copy the tools can show). Prefer `agent` over `human` for visual or copy checks the agent can observe. When owner is `agent`, Close-out MUST name the check and an evidence ref (path, screenshot, or artifact); a missing evidence ref fails that row at review.
- **human** when a person must judge or accept: a host or device the agent cannot run, auth or secrets sign-off, persisted data that must keep working, or a migration. Auth, secrets, stored-data, and migration checks MUST stay `human` — do not recommend `agent` for them.
- When the subject is executable behaviour under a **Lands in** line (rules, scripts, or other runnable logic), **Check** / Gates owner MUST be `automated` and the phase **Test plan** MUST name the committed tests. Owner `agent` MUST NOT satisfy that gate. Throwaway manual runs (ad-hoc REPL, one-off shell, uncommitted scratch) MUST NOT count as `automated` evidence. A Verify tiers row of `none` MUST NOT authorize owner `agent` for that executable behaviour.
- Put pass state on the scenario title checkbox. **Gates** lists those checks. Owner matches **Check**. One row may cover a range that shares an owner. Do not add a Gates tick column.
- **Done when** lists the tier verify, any stronger command, and phase-specific regressions only — not `A2.1–A2.4 pass` or lone scenario-id pass lines.
- **Close** is `human` if any owner is `human`. Otherwise `automated`. Owner `agent` counts as automated for Close. Close MUST remain only `automated` or `human` (no third Close value).
- A combinable group is `human` if any member is `human`. A sub-task takes its phase's **Close**.
- **Ask-before** is a person stop during the phase. Write `—` when there is none. It does not replace **Close**. A security choice is **Ask-before** and **Close** `human` when a person must accept the result.
- Do not add a **Gates** row for the implement review subagent. That review always runs, for both values.
- Do not leave **Close** unset. A missing value is not `automated`.

### Needs-sign-off on Depends on

When a later phase must wait for person accept of an earlier **Close** `human` phase, mark that dependency in the gate Phases **Depends on** cell (and the matching plan overview cell) with the suffix on the phase id: `1 (needs sign-off)`. Do not add a new column.

- **Default needs-sign-off** when the earlier phase is a migration, stored-data change, auth, or secrets work — later phases that truly need that accept should wait.
- **Default unmarked** when the earlier phase is visual or copy still owned `human` — `Awaiting sign-off` on that phase can still satisfy **Depends on**, and sign-off can wait. Prefer owner `agent` for those checks when the agent can observe, so Close stays `automated` and no sign-off wait is needed.
- Place the human-checked phase as late as **Depends on** allows (see [Phase sizing](#phase-sizing)).

---

## Bad vs good

### Done when

| Bad | Good |
| --- | ---- |
| Improved booking UX | User can create a desk booking from the chat composer; conflict shows inline error copy X |
| Types updated | `Booking` includes `resourceId`; `createBooking` rejects a missing resource with validation error Y |
| Works on mobile | Primary flow usable at 390px width; no horizontal scroll on the booking sheet |
| `- [ ] A2.1–A2.4 pass` (or lone `A2.3 pass`) in Done when | Tier verify / stronger command / regression lines only; scenario ticks on the title lines |
| Plain scenario titles with range pass lines in Done when | `- [ ] **A2.1 — …**` on each scenario; Done when stays slim |

### Non-goals

| Bad | Good |
| --- | ---- |
| Stretch / polish later | Recurring bookings; admin bulk import; iCal feed |
| Not in scope | Side-panel conflict calendar (chat-only conflict message for now) |

### Phase sizing

| Bad | Good |
| --- | ---- |
| Phase 1 schema, Phase 2 API, Phase 3 UI — always shipped and reviewed together | One phase: schema, API, and UI for the create flow |
| One phase that also includes empty states and a full accessibility pass | Phase 1: schema and repository; Phase 2: command, validation, and the composer UI |
| 7 phases, no reason | 7 phases — noted under gate Phases / plan packet index: migration needs a backfill check before enforcing NOT NULL |
| One phase per vertical slice by default; Shared-only types phase first | Combine small/coupled slices; Shared rides with the first phase that exercises it; dotted `1.1` / `1.2` only for verify or human-close splits |

### Landing lines

| Bad | Good |
| --- | ---- |
| A packet lists `src/features/items/` under **Deliverables** | **Lands in:** `src/features/items/ItemList.tsx` › `ItemList` |
| New `itemService.ts` with no reason | **Lands in** says new, with a one-line reason. Default is extend |
| A helper used once gets its own file | **Lands in** extends the file that uses it |
| A phase edits a different file and **Close-out** is silent | **Close-out** records that departure from the **Lands in** line |

### Approach (guiding vs pasteable)

**Approach** is optional and stays advisory (SL3/R2 (approach optional)). Omit it when slice flows already order the work. When present, it states build order, useful vertical checkpoints, and non-obvious seams; cites rule ids. Symbol-level wiring notes are allowed. Full file lists and pasted modules are not — Lands in stays the file contract. It is not a sentence that only says the flows already decide the order. Component and state detail stays in the tech **UI** subsection. No Deliverables heading and no second file list.

| Bad | Good |
| --- | ---- |
| Approach lists source files as the file contract, or pastes modules | Omit **Approach** when flows already order the work. When present, order slices or delivery steps and cite rule ids; symbol wiring notes are allowed |
| Approach is only "the flows already decide the order" | Omit the heading |
| Approach holds a sketch or a pasteable module | The sketch sits next to the type in the technical spec. **Approach** does not paste modules |
| Approach restates tech UI component and state tables | That detail stays in the tech **UI** subsection |
| Approach is a 2–5 minute micro-step checklist as the default unit | **Approach**, when present, stays outcome-sized; micro-steps only when Project conventions require them |

### Phase tier

| Bad | Good |
| --- | ---- |
| A prop rename across 30 components marked High because many files change | Low — the edit is mechanical, and typecheck catches misses |
| A settings view built from existing form and list composables marked Low | Medium — a new route and its states, with a pattern to follow |
| A small host-message payload change marked Medium because the diff is small | High — a contract with another runtime. Close `human` — only a person can verify it in the host |
| A new persisted filter preference marked Low | Medium — or High when existing stored values must keep working |
| A one-file edit to token refresh marked Low | High — auth and async ordering |
| A copy-only change marked Medium because users see it | Low |

### Phase close

| Bad | Good |
| --- | ---- |
| A UI sheet marked `automated` because typecheck passes | `agent` when the agent can screenshot the layout; `human` only when a person must still judge |
| A layout check left `human` though the agent can observe it | Prefer `agent` with Close-out evidence; Close stays `automated` |
| Auth or migration Check set to `agent` | `human` — auth, secrets, stored data, and migrations stay with a person |
| Executable behaviour under Lands in with Check `agent` | `automated` with **Test plan** naming committed tests; `agent` MUST NOT close that gate |
| Owner `agent` Close-out says "looks fine" with no path | Close-out names the check and a path, screenshot, or artifact ref |
| Verify tiers `none` used to set owner `agent` for runnable logic | `none` does not authorize `agent` for executable Lands in behaviour; keep `automated` with named tests |
| **Close** `human` on a rename because the tier is High | `automated` — typecheck catches misses; no person check |
| "Manual test" in **Done when**, and **Close** `automated` | **Gates** owner `human`, and **Close** `human` |
| Every phase `human` with no person check named | `automated` or `agent` where those owners cover the scenarios; `human` only for a named person check |
| Scenario range listed only in Done when so a reviewer must hop to tick it | Title checkbox on the scenario; Gates stays owner-only |

### Risks

| Bad | Good |
| --- | ---- |
| Might be complex | Backfill `resourceId` before enforcing NOT NULL |
| Users might not like it | Omit. Taste is not an implementation risk unless it changes the shipping surface |

---

## Author habits

1. Prefill from the code, then cut anything the implementer does not need.
2. Prefer one sentence over a padded subsection. Prefer no section over an empty one.
3. Default a new file to "no" until there is a concrete reason.
4. Re-read as someone starting phase 1. Anything you would ask in chat becomes a doc fix or a **Q** item.
5. Keep glossary terms the same in `<slug>.spec.md`, the tech docs, and `<slug>.plan.md`. If `<slug>.spec.md` changes later, update the siblings that reference the change before calling the edit done.
