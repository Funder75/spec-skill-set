# Merge UI into vertical technical spec

## Proposal

- **What:** Merge implementable user interface technical details into the unified vertical technical specification, retire the separate user interface template and Design fold homes, retire Present? for new work, and keep a Design→Plan skip for chore or short work via Flow Tech n/a.
- **Why:** Keeping user interface components, interactions, states, and copy in a separate file reintroduces horizontal layering, splits phase read ranges across two files, and creates drift between slice rules or errors and interface states while Design already owns stakeholder interface intent and wireframes. Present? and Design Technical notes added ceremony once tech and UI collapse into one sibling.

Design documents already capture stakeholder user interface (UI) intent through **Experience and states**, user journeys, optional simple wireframes, and linked companion wireframes. The separate UI sibling only exists for developer-facing details such as component paths, binding interaction and state tables, copy keys, and implementable accessibility. Moving those details into optional subsections of the unified vertical technical specification keeps every capability self-contained in one slice, removes the last horizontal layer split, and lets implementers read one contiguous range per slice.

- **Who and when:** Spec authors promoting Design to a technical document, skipping tech for chore or short designs, iterating on UI or full-stack slices mid-flight, writing implementation plans, executing serial phases, or auditing a spec folder.

## Out of scope

- Changing Design **Experience and states**, user journeys, optional simple wireframes, or the Chalk wireframe companion offer during spec creation.
- Lowering the technical emit threshold; path-only component naming, copy-only edits, or visual changes already covered by Design still skip tech (Flow Tech **n/a**) or stay as short omit-unused notes inside `<slug>.tech.md` when emitted — see D5 (keep ui emit bar).
- Rewriting archived or untouched historical spec folders that carry a separate UI sibling or Present? tables; expanding historical UI dual-read and tech-plus-UI sibling mix rules — deferred to a later spec (was earlier draft goals/decisions, not current IDs).
- Adding mechanical validator heading bans for technical template sections; structure, anti-mirroring, and slice-smell checks remain in the audit checklist.
- Introducing a separate UI identifier prefix; existing slice and rule identifiers cover UI-bearing and UI-only slices — see D3 (no ui id prefix).
- Reintroducing Depth as the sibling contract for new folders.

## Goals and acceptance criteria

**In short:** Three goals absorb implementable UI into the vertical technical template, retire Present? and Design fold homes while preserving Design→Plan skip via Flow Tech n/a, and align planning and serial execution around contiguous slice reads.

### G1 (unified tech with ui) — One vertical technical template covers backend and implementable UI

- The unified technical seed template extends its existing adaptive zones to carry implementable UI detail when needed, while omitting unused subsections on non-UI slices:
  - An optional opener **Design reference** cites Design or a Design-owned wireframe companion (such as a Chalk file or design-tool link) without pasting layout prose or wireframe markup.
  - **System footprint** (when two or more boundaries change) may include route or information-architecture boundaries (route, authentication, iframe or host behaviour, and change), each pointing at its owning slice.
  - **Shared / Generalised** (when two or more slices depend on an item) holds shared UI components, composables, tokens, or UI principles under the existing shared-promotion rule, and is omitted when empty.
  - Each vertical slice (or a collapsed flat single-concern body) adds an optional **UI** subsection holding surface location, component landing path, binding **Interactions**, binding **States**, **Copy**, and local **Components to reuse**; single-concern UI-only features collapse flat with only the UI subsections they need.
  - **Cross-cutting boundaries and rollout** covers cross-cutting **Accessibility**, **Responsive**, internationalisation or theming, and authentication or iframe UI constraints that span slices.
- Remaining template chrome is removed across all technical emits: no emitted emit-reason callout and no top summary section.
- The retired separate UI seed template is removed from the skill tree — see D1 (merge ui into tech).

### G2 (retire present skip tech) — Retire Present? and Design fold homes; skip tech via Flow Tech n/a

- New folder gates **omit** `## Present?`. After UI merges into tech there is no useful two-row (or single-row) presence table left to maintain — see D2 (retire present no fold).
- Historical Present? tables stay dual-readable when they already exist; new emits never write Present? or seed a `ui` Doc row.
- Design never receives folded tech or UI notes. **Technical notes (folded)** is removed as a write target for new work.
- When Design needs about three or more additive rules, a multi-step workflow, non-obvious state transitions, types or API or persistence detail beyond Design, **or** binding UI interaction or state tables plus component paths beyond Design **Experience and states**, emit `<slug>.tech.md` and settle Progress through `tech` — see D5 (keep ui emit bar).
- Otherwise skip tech: no `<slug>.tech.md`, gate Flow marks **Tech docs** as **n/a**, and Progress may go Design → Plan (chore / short / easy designs). Thin detail that still warrants a tech file uses short notes and omit-unused subsections inside `<slug>.tech.md` — never Design.
- Promotion guidance removes temporary UI chrome carve-outs, preserves UI anti-mirroring against Design layout intent and wireframes, and extends slicing heuristics and **Bad slice smells** for UI-bearing slices: shared UI belongs in its **own slice** or the **first slice that needs it**, with later slices depending on that owner; repeating UI detail across slices is a smell — see D6 (shared ui ownership).

### G3 (plan and implement ui handoff) — Plans, serial dispatch, design quality, and audit align UI detail with contiguous slices

- Phase read-first lists link whole contiguous slices (**Shared / Generalised** when needed plus target slices) in the single technical document, so serial execution resolves a few inclusive line ranges containing rules, contracts, errors, and UI tables together instead of jumping across two files. When tech was skipped, invent phases from Design goals and journeys.
- Per-file approach blocks for UI deliverables specify concrete component, property, and state wiring plus one-line full-identifier reminders without re-pasting UI interaction, state, or copy tables already owned by the cited slice.
- Serial dispatch chat-only just-in-time (JIT) briefs may carry concise UI state and interaction reminders from cited slices alongside rules and relevant prior close-out deviations, while repository documents stay cite-once and Linear tracker phase bodies remain pointer-only.
- Cross-cutting UI boundaries in **Cross-cutting boundaries and rollout** (accessibility, responsive breakpoints, authentication, or host and iframe constraints) map to plan pre-flight items, ask-before stops, or gates — preferring agent-owned checks for visual, layout, or copy behaviour the agent can observe, and human-owned checks for authentication, host or device constraints, and non-observable behaviour.
- Design quality, writing style, and audit checklist guidance update UI checks (UI versus rules, landing sites, journey trace, restatement, and cross-cutting gates) to target the unified technical document. **Skipped gate** and optional-doc checks use Flow Tech **n/a** plus file presence, not Present?.

## User journeys

**In short:** Authors promote UI-bearing designs into one technical document or skip tech for short work, edit capabilities in one slice without cross-file sync, and hand planners and workers single contiguous line ranges.

### Author promotes a UI-bearing feature to a unified technical spec

Starting point: Design is accepted (including **Experience and states** and any companion wireframe) and the author promotes the folder to technical documentation.

1. Promotion evaluates Design against the unified technical emit bar and proposes emit `<slug>.tech.md` or skip tech (Flow Tech **n/a** → plan) with the matching emit-bar reason in chat.
2. When approved for emit, the author structures the document into vertical slices (or collapses flat for a single-concern UI-only feature), placing component landing, binding interactions, states, copy, and reused components inside each owning slice's **UI** subsection.
3. Any component, composable, token, or UI principle shared by two or more slices moves into **Shared / Generalised** or lives in the first owning slice with later slices depending on it; multi-slice routes land in **System footprint**; cross-cutting accessibility, responsive, or host constraints land in **Cross-cutting boundaries and rollout**.
4. The author checks **Bad slice smells** and anti-mirroring so Design layout prose and wireframes are cited rather than restated, refreshes the gate Flow/Progress without Present?, and emits no top summary or emit-reason chrome.

End state: Reviewers and implementers get rules, payloads, errors, and UI detail for each capability inside one contiguous slice.

Goes wrong when:

- Promotion emits a separate UI sibling, keeps top chrome, writes Present?, or re-authors Design layout prose and wireframes — prevented by G1 (unified tech with ui) and G2 (retire present skip tech).
- A thin copy-only or path-only UI change triggers a technical document instead of skip-tech — prevented by G2 (retire present skip tech) and D5 (keep ui emit bar).

Covers: G1 (unified tech with ui), G2 (retire present skip tech)

### Author skips tech for a chore or short design

Starting point: Design is accepted and the emit bar is not met (or the author explicitly chooses skip for a chore / short / easy change).

1. Create or plan writes a thin plan and sets gate Progress to `plan` with Flow **Tech docs** as **n/a**.
2. No `<slug>.tech.md` is written and Design receives no folded technical notes.

End state: Implementation proceeds from Design and the plan alone.

Goes wrong when:

- Stages require Present? `not needed` or fold notes into Design before planning — prevented by G2 (retire present skip tech).

Covers: G2 (retire present skip tech)

### Author iterates on a UI capability mid-flight

Starting point: A requirement or error-handling decision changes during review or implementation, affecting both backend behaviour and on-screen states or copy.

1. The author opens the single owning slice in the technical document and updates its rule, error row, and **UI** state or copy rows together in one place.
2. If a second slice starts reusing a local component or composable, the author promotes it to **Shared / Generalised** or keeps ownership on the first slice with a depends link in the same edit.

End state: Backend and UI technical detail stay aligned in one slice with no cross-file drift.

Goes wrong when:

- Updating an error or state leaves stale copy or interaction rows in a separate UI file — prevented by G1 (unified tech with ui).

Covers: G1 (unified tech with ui), G2 (retire present skip tech)

### Planner and serial implementer hand off a full-stack or UI phase

Starting point: The unified technical document (with UI subsections and optional cross-cutting UI boundaries) is approved and promoted to an implementation plan, then executed under serial subagent-driven development.

1. The planner maps slices to outcome-based phases, combining full-stack or coupled slices by default and linking whole contiguous slices (**Shared / Generalised** plus target slices) in each phase's read-first list.
2. The planner maps cross-cutting UI boundaries into pre-flight rows, ask-before stops, and gates (preferring agent-owned visual checks where observable and human-owned checks for authentication, host, or device constraints).
3. In per-file approach blocks, the planner writes concrete component, property, and state wiring with one-line full-identifier reminders instead of re-pasting UI interaction, state, or copy tables.
4. At dispatch, the orchestrator resolves inclusive contiguous line ranges for those linked slices and compiles compact chat-only JIT reminders while keeping repository documents cite-once and Linear tracker phase bodies pointer-only.

End state: The implementer reads one contiguous range per slice and lands backend and UI wiring cleanly on the first pass.

Goes wrong when:

- The implementer must read scattered ranges across two technical files, or the plan pastes UI tables into approach — prevented by G3 (plan and implement ui handoff).
- Cross-cutting accessibility, responsive, or iframe constraints are missed during planning — prevented by G3 (plan and implement ui handoff).

Covers: G1 (unified tech with ui), G3 (plan and implement ui handoff)

## Problem and current behaviour

**In short:** After the vertical technical specification merged business logic and contracts, keeping a separate UI sibling leaves one horizontal layer split, lingering template chrome, Present? bookkeeping, and inconsistent plan and dispatch handoffs.

- **Remaining horizontal split.** Full-stack vertical slices hold rules, shapes, interfaces, storage, and errors in the unified technical document while splitting their UI components, interactions, states, and copy into a second file.
- **Lingering chrome and carve-outs.** The UI template still opens with an emit-reason callout and a top summary block, forcing promotion guidance to maintain temporary UI-only exceptions.
- **Split handoffs and missing zones.** The UI template lacks a shared-promotion zone, adaptive single-surface collapse, and explicit contiguous line-range and per-file approach rules aligned with the unified technical document and per-file plan handoff.
- **Redundant control-plane rows.** New gates still track Present? for tech and UI, and Design still offers Technical notes fold homes, even though one tech sibling (or skip via Flow Tech n/a) is enough.

## Constraints

- **Preserve:** Cite-once authoring across Design, Technical, and Plan; tiered agent-note markup (short agent-named callouts and dedicated agent subsections for tables or code blocks); diff-only technical change awareness; folder gate ownership of code scope, progress, Flow, and phase status; Design ownership of stakeholder UI intent and optional Chalk wireframes; untouched archived and historical spec folders (no archive smoke or rewrite this pass).
- **Security:** Never write secret values into UI, route, authentication, iframe, cross-cutting, or close-out text; record secret names only.

## Decisions

**In short:** Settled choices absorb implementable UI into the unified technical document, retire Present? and Design fold homes, reuse existing identifiers, preserve the emit threshold, and own shared UI on the first requiring slice.

### D1 (merge ui into tech) — Merge implementable UI into the unified vertical technical document and retire the separate UI template

- **Date:** 2026-12-03 · **Area:** architecture
- **Why:** Design already owns stakeholder UI intent and wireframes, leaving only developer-facing UI technical detail. Merging that detail into vertical slices removes the last horizontal layer split, eliminates cross-file drift between slice errors or state and UI states, and gives implementers one contiguous read range per slice. This supersedes the earlier deferral that assumed a separate UI sibling template would remain.
- **Rejected:** Keep a separate UI sibling template updated with vertical zones; split technical specs into separate backend and frontend files per capability.

### D2 (retire present no fold) — Retire Present? for new work; never fold tech or UI into Design

- **Date:** 2026-12-03 · **Area:** workflow
- **Why:** With UI absorbed into one technical document, Present? rows and Design Technical notes fold homes add ceremony with no routing value. Skip-tech is Flow Tech **n/a** plus no `.tech.md`; emit is `.tech.md` plus Flow Tech checked. Historical Present? tables remain dual-readable until a later migration.
- **Rejected:** Keep a two-row or single-row Present? table on new gates; fold thin tech or UI notes into Design **Technical notes (folded)**.

### D3 (no ui id prefix) — Reuse existing slice and rule identifiers without adding a UI prefix

- **Date:** 2026-12-03 · **Area:** conventions
- **Why:** Existing slice identifiers (`SL<n>`) and rule identifiers (`SL<n>/R<m>`, `Shared/R<m>`, and flat `R<m>`) already identify UI-bearing and UI-only slices cleanly without expanding the identifier alphabet or complicating mechanical validation.
- **Rejected:** Introduce a separate `UI<n>` surface prefix or `UI<n>/R<m>` rule grammar in documentation and mechanical validation.

### D5 (keep ui emit bar) — Combine the UI emit trigger into the unified technical emit bar without lowering the threshold

- **Date:** 2026-12-03 · **Area:** workflow
- **Why:** Skipping thin tech prevents empty technical documents for copy tweaks, path naming, or layouts already clear in Design. Keeping the existing trigger (binding interaction or state tables plus component paths beyond Design **Experience and states**) inside the single technical emit bar preserves discipline while unifying promotion.
- **Rejected:** Emit a technical document for any user-visible change; drop the UI trigger so complex multi-state interfaces lack a clear emit criterion.

### D6 (shared ui ownership) — Own shared UI on the first requiring slice or a dedicated slice; later slices depend

- **Date:** 2026-12-03 · **Area:** architecture
- **Why:** Correct slice paths avoid repeating UI detail. Common UI is either its own slice or lands in the first slice that needs it; following slices depend on that owner. Promote to **Shared / Generalised** only when two or more slices truly share the item.
- **Rejected:** Duplicate UI tables across backend slices; require a special composite-screen slice pattern that cites every upstream slice by default.

## Glossary

- **UI subsection:** The optional **UI** block inside a vertical slice (or collapsed flat technical document) that holds developer-facing surface location, component landing path, binding interactions, binding states, copy keys, and local reused components.
- **Skip tech:** Intentional absence of `<slug>.tech.md` with gate Flow **Tech docs** marked **n/a**, allowing Design → Plan for chore or short work.
- **Shared UI owner:** The slice that first requires a UI surface or component (or a dedicated UI slice); later slices depend on that owner instead of repeating UI detail.
