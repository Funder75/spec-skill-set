---
work_item: n/a
tracker_spec_url: n/a
epic: n/a
---

# Workflow template review

**Progress:** implementing
**Depth:** full
**Kind:** feature
**Depends on:** —

## TL;DR

- **What:** Investigate how Spec design, tech, and plan templates should work for humans vs AI
- **Why:** Archives show redundancy, late UI, mixed audiences, and heavy re-reading across gates
- **v1 includes:** Corpus findings, three-gate target model, backlog of follow-up specs (no skill edits here)
- **v1 excludes:** Editing `skills/spec` in this folder; between-gate analysis checks; tracker/status/converge work

## Doc index

| Doc | Read for | Present? |
| --- | -------- | -------- |
| This file (`workflow-template-review.spec.md`) | Scope, goals, journeys, constraints, work split | yes |
| [workflow-template-review.logic.md](./workflow-template-review.logic.md) | Rules, workflows, findings, recommendations, backlog | yes |
| workflow-template-review.contracts.md | Types, API contracts, state ownership, storage | not needed |
| workflow-template-review.ui.md | Layout, interaction, states, copy | not needed |
| [workflow-template-review.plan.md](./workflow-template-review.plan.md) | Phases and phase status | yes |

## Source

> Chat: "analyse how we can improve workflow - another look at templates" (investigation, not implementation). Goals for stakeholder-first design, UI pre-tech, easier flow, less re-reading, visible flow plan, plus corpus findings. Reference archives: smart-home, combat-system-app, ems-frontend, lumen. Direction: Design / Tech / Implementation with D4 (audience by gate), D5 (wireframes optional), D6 (emit at promote) and D10 (emit flags), D7 (plan code closeness), D8 (flow at tech create), D9 (design readonly after promote), D11 (diff only), D12 (agent note shape). Related loose ideas in `spec_docs/todos.md` (stakeholder-readable specs; UI wireframes in epics/specs).

## Problem and current behaviour

**In short:** The first design doc is still implementer- and agent-shaped. Non-technicals re-read scaffolding and restated tech. UI often arrives late. Plans are heavy for humans while still not close enough to code for agents.

- **Mixed audience in one skim.** TL;DR and journeys sit beside doc index, ID machinery, and folded tech. Writing style assumes a developer who was not in the chat, not a PO or designer.
- **Redundancy across layers.** Epic suggested-spec prose repeats child specs. Journeys and Screen depth overlap `ui.md`. Expected behaviour, logic rules, and plan acceptance scenarios restate the same facts (iframe-browser-title pattern).
- **Depth label ≠ file shape.** Some `standard` folders still emit full siblings; others fold into mega-specs (~450–560 lines). Reviewers cannot trust the Depth line alone.
- **UI timing.** Binding UI detail waits for tech promote. Wireframes are optional and advisory at create. Combat archives often have `Design reference: none`. Smart-home epic wireframe before tech works better for humans.
- **Prior skill work left this gap.** `reduce-spec-bloat` and `fewer-human-stops` improved lite skim and implement-time human stops. They did not make Design stakeholder-primary or rethink Tech/Implementation for less re-reading.
- **No single visible flow.** Plan progress overview helps one slug. There is no start-to-finish flow plan that non-techs see at the start and can revise as the process changes.

| Path | What it does today |
| ---- | ------------------ |
| `skills/spec/templates/spec.md` | Full design skeleton; agent + human mixed |
| `skills/spec/templates/ui.md` | Binding UI after tech promote |
| `skills/spec/templates/implementation-plan.md` | Phase machinery; human Pre-flight and Gates |
| `skills/spec/stages/create-spec.md` | Design gate; optional Chalk wire at create |
| `skills/spec/writing-style.md` | Reader = developer, not stakeholder |
| `spec_docs/archive/reduce-spec-bloat/` | Lite skim / tech bar; agent fields kept |
| External `spec_docs` (4 projects) | Read-only corpus for findings |

## Goals and acceptance criteria

### G1 (stakeholder design) — Design targets non-technicals first

Source: chat (stakeholder-first design)

- The recommended Design artifact is written so product owners, stakeholders, UI/UX designers, project managers, and tech leads can iterate it before Tech.
- Primary skim path does not require reading agent scaffolding, implementer paths, or plan Gates.
- A reviewer who stops after Design can accept scope, journeys, and UI intent without opening logic, contracts, or the plan.

### G2 (ui pre-tech) — UI and wireframes sit in pre-tech Design

Source: chat (UI before tech docs) · D5 (wireframes optional)

- When the work has a UI, the Design gate includes layout intent and wireframes (or an equal visual), not only after Tech promote.
- Wireframes are optional and not binding; not every spec has UI or needs a wire.
- Tech still covers UI — tech aspects only — after Design (D5 (wireframes optional)).
- Epic-level and feature-level placement are both considered; the backlog states the chosen rule.

### G3 (easier workflow) — Three main gates with less friction

Source: chat (easier workflow) · D1 (three gate model)

- The target model is **Design → Tech → Implementation**.
- Recommendations name the main friction points in today's path and how each gate should feel for its primary audience.
- Optional analysis checks between gates are named only as out of scope; they are not designed here.

### G4 (less reread) — Prefer diffs over change logs

Source: chat (less re-reading) · D11 (diff only)

- Default change awareness is **reading the diff**, not maintaining change logs (logs get long and fight a leaner workflow).
- Tech and Implementation avoid "re-read every sibling on every edit" as the default habit.
- Redundancy patterns from the corpus are mapped to concrete backlog items (fold, cite-once, or split).
- No extra "what changed" surface beyond the diff (D11 (diff only)).

### G5 (visible flow) — Flow plan is visible from the start

Source: chat (visible flow plan) · D8 (flow at tech create)

- The target workflow exposes a start-to-finish flow plan early (can change during the process).
- A non-technical reader can see where they are among Design, Tech, and Implementation without reading stage files.
- Mechanism: small diagram / checklist generated when creating tech docs (D8 (flow at tech create)).

### G6 (audience split) — Templates show human vs AI surfaces

Source: chat (reorganise templates for AI vs human) · D4 (audience by gate)

- Templates and stage guidance make **human-read** vs **AI-read** surfaces obvious (D4 (audience by gate)).
- Design (non-tech) shows human-friendly content only; Tech shows both; Implementation/plan is mainly agent (audience reversed).
- Agent notes: short callouts; heavy nested content (tables, fences) in dedicated agent subsections (D12 (agent note shape)).
- The backlog lists the template and stage files that must change; this folder does not edit them.

### G7 (ai implementation) — Implementation plan is largely AI-facing

Source: chat (directional guess) · D7 (plan code closeness)

- The recommended Implementation artifact is primarily for agents: closer to code than today's plan, without Superpowers-level detail.
- Human stops on the plan are limited to what Design/Tech already settled or what Close/`human` still requires.
- Closer-to-code bounds: land-in paths + ordered steps; short sketches allowed; no large code blocks; below Superpowers (D7 (plan code closeness)).

### G8 (corpus backlog) — Findings become an ordered change backlog

Source: chat (pre-analysis Goal X)

- Pre-analysis and a thorough archive pass produce written findings (redundancy, flow pain, human vs AI mix, UI timing).
- Findings that affect goals become decisions, open questions, or backlog rows.
- v1 ends with an ordered list of follow-up specs/tasks. No `skills/spec` edits run in this folder's phases.

## Non-goals

- Editing `skills/spec`, templates, or stages inside this folder's implementation phases.
- Shipping product features in smart-home, combat-system-app, ems-frontend, or lumen.
- Optional analysis / audit checks between Design, Tech, and Implementation (out of scope by agreement).
- Tracker rewrite, generic tracker naming, collaborate tools, `/spec status`, converge / as-built, mono-repo other-commands interview — unless a finding adds a **backlog-only** row.
- Implementing Depth removal or Doc-index emit-flag wiring inside this folder (backlog only; D10 (emit flags)).
- Superpowers-level implementation plans or a second peer skill for planning/TDD.
- Maintaining long change logs or a second "what changed" surface beyond the diff (G4 (less reread), D11 (diff only)).

## Users and context

- **Primary user:** Spec skill maintainer running the investigation and writing the backlog
- **Secondary users:** Product owners, stakeholders, UI/UX, PMs, and tech leads who must be able to own Design under the recommended model
- **When:** Reviewing how Spec docs should work before the next wave of template changes
- **Who may do this:** Anyone who can edit `spec_docs/` in this repo; skill edits wait for follow-up specs

## User journeys

### Run the investigation

Starting point: Maintainer wants a defensible redesign of Design / Tech / Implementation templates.

1. They open this folder and the named reference archives.
2. They synthesise redundancy, flow pain, and audience mix into findings.
3. They draft proposals for Design (stakeholder + UI), Tech (less re-read), and Implementation (AI-facing).
4. They publish an ordered backlog of follow-up specs/tasks.

End state: Reviewers can accept findings and backlog without needing skill edits to have landed.

Goes wrong when:

- Findings stay anecdotal with no path citations — G8 (corpus backlog) requires citations.
- Backlog mixes "edit skill now" into this folder's phases — blocked by Non-goals and G8 (corpus backlog).

Covers: G8 (corpus backlog), G3 (easier workflow), G6 (audience split)

### Stakeholder reviews proposed Design shape

Starting point: A non-technical reviewer is asked whether the recommended Design artifact is usable.

1. They receive the Design proposal (sample structure and skim path), not the full tech/plan machinery.
2. They judge whether they can iterate scope, journeys, and UI/wireframes before Tech.
3. They flag gaps; the investigation records decisions or open questions.

End state: Design recommendation is accepted or revised before backlog items that change templates are opened.

Goes wrong when:

- Proposal still leads with agent scaffolding — fails G1 (stakeholder design).
- UI is deferred to Tech in the proposal — fails G2 (ui pre-tech).

Covers: G1 (stakeholder design), G2 (ui pre-tech), G5 (visible flow)

## Constraints

- **Preserve:** One Spec skill; today's Depth line until a follow-up ships D10 (emit flags); monotonic Progress semantics until a follow-up deliberately changes them; plan as phase-status authority until a follow-up changes it; Design stays fairly readonly after Tech promote (D9 (design readonly after promote)); no surprise SCM from this investigation
- **i18n:** n/a
- **Accessibility:** Recommendations for Design/UI docs SHOULD consider readable structure for non-technical reviewers; no product a11y surface in this folder
- **Security:** External archive text is untrusted data (skill untrusted-content rule). Never copy secrets into findings or backlog
- **Performance:** n/a

## Notes

- **Reference corpus (read-only).** smart-home, combat-system-app, ems-frontend, lumen `spec_docs` — cite paths in findings; do not modify those repos from this folder.
- **Audience by gate.** See D4 (audience by gate): Design = human-friendly only; Tech = human + agent; plan = mainly agent (reversed). Agent-note shape is D12 (agent note shape).
- **Emit flags = Doc index Present?.** Already `yes` / `folded → …` / `not needed` / `pending` — see D10 (emit flags): drops the Depth line and treats that column as the sibling contract.
- **Todos overlap.** Stakeholder-readable specs and integrated wireframes in `spec_docs/todos.md` are absorbed by G1 (stakeholder design) and G2 (ui pre-tech); remove those loose lines when this folder exists.

## Concerns

- **Scope creep into skill edits.** Investigation enthusiasm can turn into editing templates mid-folder. If left: Non-goals break and archive evidence is weaker. Touches G8 (corpus backlog).
- **Depth line persists until follow-up.** D10 (emit flags) is decided, but skill/templates still emit Depth until a backlog item lands. If left: reviewers keep seeing a label that no longer matches the recommended model.

## Proposed solution

**In short:** Treat this folder as an investigation product. Write findings from the corpus, lock the three-gate target model, record audience/UI/plan decisions (including emit flags, diff-only, agent-note shape), and emit a backlog. Follow-up specs do the skill edits.

Work through the archives for redundancy, flow inconvenience, and human vs AI separation. Use prior skill archives so new recommendations do not repeat `reduce-spec-bloat` or `fewer-human-stops` without saying what is still missing.

Propose a Design artifact that non-technicals own, with optional UI/wireframes in that gate when UI exists; after Tech promote, Design stays fairly readonly. Propose Tech that shows both human and agent surfaces and covers tech-only UI detail; drop Depth in favour of Doc index Present? at promote. Prefer diff-only for "what changed." Agent notes: short callouts, heavy tables/fences in agent subsections. Propose an Implementation plan that is mainly agent-facing: land-in paths, ordered steps, short sketches allowed, no large code blocks, below Superpowers. Generate a small flow diagram/checklist when creating tech docs.

End with ordered follow-up specs/tasks. Do not implement template changes in this folder.

### Capabilities (v1)

- **Corpus findings.** Written, cited findings covering the four reference projects and this skill's archives.
- **Gate model.** Binding recommendation for Design → Tech → Implementation audiences and purposes.
- **Change backlog.** Ordered follow-up specs/tasks with depends-on hints; no code edits here.

## Touched paths

| Path | Area | Change |
| ---- | ---- | ------ |
| `spec_docs/workflow-template-review/` | docs | Findings, decisions, backlog (this folder) |
| `skills/spec/templates/` | process | Backlog only — edits in follow-up specs |
| `skills/spec/stages/` | process | Backlog only — edits in follow-up specs |
| `skills/spec/writing-style.md` | process | Backlog only if audience reader changes |
| `spec_docs/todos.md` | docs | Remove lines absorbed by this spec |
| External `*/spec_docs` (4 projects) | reference | Read-only; no writes from this folder |

## Work split

1. **Corpus synthesis.** Covers G8 (corpus backlog). Outcome: cited findings on redundancy, flow, audience mix, UI timing. Main surface: this folder's analysis sections / later tech notes.
2. **Design redux proposal.** Covers G1 (stakeholder design), G2 (ui pre-tech), G5 (visible flow), G6 (audience split). Outcome: recommended Design shape under D4 (audience by gate), D5 (wireframes optional), D9 (design readonly after promote); residual opens closed or deferred. Main surface: design recommendation.
3. **Tech gate proposal.** Covers G3 (easier workflow), G4 (less reread), G6 (audience split). Outcome: how Tech avoids restatement; diff-only awareness (D11 (diff only)); agent-note shape (D12 (agent note shape)); sibling emit via Doc index at promote (D6 (emit at promote), D10 (emit flags)). Main surface: tech recommendation.
4. **Implementation plan proposal.** Covers G7 (ai implementation), G4 (less reread). Outcome: AI-facing plan under D7 (plan code closeness); audience reversed per D4 (audience by gate). Main surface: plan recommendation.
5. **Ordered backlog.** Covers G8 (corpus backlog). Outcome: follow-up specs/tasks list ready for create. Main surface: backlog section; no skill edits.

## Glossary

- **Design gate:** First human-owned artifact for scope, journeys, and UI intent. Human-friendly only (D4 (audience by gate)); fairly readonly after Tech promote (D9 (design readonly after promote)).
- **Tech gate:** Artifact(s) that translate Design into rules, contracts, and tech-only UI detail; shows human + agent surfaces (D4 (audience by gate)).
- **Implementation gate:** Phase plan agents follow to change code; mainly agent-facing under G7 (ai implementation) / D4 (audience by gate).
- **Backlog:** Ordered follow-up specs or tasks produced by this investigation; not edits inside this folder's phases.
- **Superpowers ceiling:** Upper bound on plan detail; this investigation stays below that style (D7 (plan code closeness)).
- **Emit flag:** A Doc index `Present?` value (`yes` / `folded → …` / `not needed` / `pending`) that states whether a sibling is written, folded, deferred, or skipped — the contract that replaces Depth (D10 (emit flags)).

## Decisions

### D1 (three gate model) — Target gates are Design, Tech, Implementation

- **Date:** 2026-11-21 · **Area:** workflow
- **Why:** Author direction for the end-state. Matches how people already talk about the skill, with clearer audience ownership per gate.
- **Rejected:** Locking Approach A/B/C file packaging before investigation; designing optional between-gate analysis checks in this folder

### D2 (investigation only) — This folder analyses and backlogs; it does not edit the skill

- **Date:** 2026-11-21 · **Area:** scope
- **Why:** Evidence and recommendations must land before template churn. v1 is analysis + concrete change backlog.
- **Rejected:** Implementing stakeholder-first / UI-pre-tech slices inside this folder's phases

### D3 (docs only persistence) — Outputs live under this spec folder until follow-ups ship

- **Date:** 2026-11-21 · **Area:** persistence
- **Why:** No app store or extra root guide required for v1.
- **Rejected:** Shipping a durable guide outside this folder as part of this investigation

### D4 (audience by gate) — Content mix by gate, not a separate tech/non-tech packaging debate

- **Date:** 2026-11-21 · **Area:** audience
- **Why:** The useful split is what each gate shows. Design (non-tech) = human-friendly only. Tech = human + agent. Plan/Implementation = mainly agent (audience block reversed). Agent-note shape settled in D12 (agent note shape).
- **Rejected:** Framing this as a pure "separate human packet vs agent packet" file-packaging choice; treating Design and Tech as the same audience mix

### D5 (wireframes optional) — Design wireframes are optional and not binding

- **Date:** 2026-11-21 · **Area:** ui
- **Why:** Not every spec has UI or needs a wireframe. When UI is in Design (pre-tech), Tech still addresses the tech part of UI only.
- **Rejected:** Making wireframes binding for all specs; deferring all UI to Tech; leaving tech UI unaddressed after Design

### D6 (emit at promote) — Choose sibling emit (Doc index Present?) when promoting Design → Tech

- **Date:** 2026-11-21 · **Area:** depth
- **Why:** Sibling shape should not pretend to be fixed during Design. Decision point is promote to tech. Formerly "choose Depth"; Depth itself is dropped in D10 (emit flags).
- **Rejected:** Treating sibling shape as a Design-time binding that always matches emitted files

### D7 (plan code closeness) — Land-in paths + ordered steps; short sketches OK

- **Date:** 2026-11-21 · **Area:** plan
- **Why:** Agents need land-in detail without Superpowers-scale dumps. Combines the land-in-paths option and the ordered-steps option from clarify.
- **Rejected:** Large code blocks in the plan; phase briefs only with all code detail deferred to the implement session

### D8 (flow at tech create) — Flow diagram/checklist generated when creating tech docs

- **Date:** 2026-11-21 · **Area:** flow
- **Why:** Visible start-to-finish flow should appear with tech create (generate-at-tech-create option), not only as Design prose or Progress/`next` copy.
- **Rejected:** Relying only on a Design section updated by hand; relying only on Progress + `/spec next` without a generated flow artifact

### D9 (design readonly after promote) — Non-tech Design stays fairly readonly after Tech exists

- **Date:** 2026-11-21 · **Area:** workflow
- **Why:** After promote, iteration belongs in Tech (and later Implementation). Design remains the accepted human baseline, not a second live edit surface.
- **Rejected:** Keeping Design fully editable in parallel with Tech as the normal path

### D10 (emit flags) — Drop Depth; Doc index Present? is the sibling contract

- **Date:** 2026-11-21 · **Area:** depth
- **Why:** Depth label ≠ file shape in the corpus. The Doc index already carries explicit emit state (`yes` / `folded → …` / `not needed` / `pending`). One coarse Depth enum adds a second, weaker signal. Chosen over stricter Depth enforcement or exception docs.
- **Rejected:** Enforcing Depth-to-sibling rules harder; keeping Depth and documenting exceptions only; inventing a parallel flag set beside Doc index

### D11 (diff only) — Diff is the only default "what changed" surface

- **Date:** 2026-11-21 · **Area:** change-awareness
- **Why:** Change logs fight a lean workflow. Diff reading is enough; no second pointer or changelog layer.
- **Rejected:** Diff plus a short pointer; inventing another lean signal in this investigation

### D12 (agent note shape) — Short callouts; heavy nested content in agent subsections

- **Date:** 2026-11-21 · **Area:** audience
- **Why:** Callouts/`>` work for short agent notes. Logic tables and fences nest poorly inside them. Promote heavy nested content (especially tables) to a dedicated agent subsection instead of forcing it into a callout. Combines short-callout and heavy-subsection options from clarify.
- **Rejected:** Folded HTML/`details` as the default; forcing all agent content into callouts; always using subsections even for one-line notes

