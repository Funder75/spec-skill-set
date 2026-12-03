# Logic and contracts overhaul

## Proposal

- **What:** Overhaul the business-logic and contracts technical templates to eliminate internal duplication, unify interface definitions, and stop rules from mirroring Design goals and plan phase goals.
- **Why:** Authors currently edit the same change in multiple places inside a single technical document, avoid emitting contracts because of heavy ceremony, and rewrite Design goals one-for-one as business rules just to attach file paths.

Design and implementation plans recently shifted to leaner, audience-first structures with exact line-range handoffs. The business-logic and contracts templates still carry summary boilerplate, repeated tables, and rigid sections that make iteration slow and split a single rule or interface across scattered headings. Tightening both templates and forbidding one-for-one goal restatement keeps each technical subsection self-contained, faster to edit, and clean to cite during implementation.

- **Who and when:** Spec authors promoting Design to technical docs, iterating on rules or contracts, writing implementation plans, or auditing a spec folder.

## Out of scope

- Overhauling the user interface (UI) technical template (later) — see D5 (defer ui template).
- Rewriting archived or untouched historical spec folders.
- Adding mechanical validator heading bans for technical siblings (templates remain starting shapes; judgment checks stay in the audit checklist).
- Changing folder gate control-plane fields or serial dispatch brief mechanics beyond making technical subsections clean line-range targets.

## Goals and acceptance criteria

**In short:** Four goals slim the business-logic template, unify and streamline the contracts template, forbid goal-to-rule mirroring across Design, Tech, and Plan, and align stage and audit guidance.

### G1 (slim logic template) — Business logic template drops summary noise and keeps each rule self-contained

- The business-logic template omits the top summary section, the emitted emit-reason callout, the separate entry-points table, and boilerplate ownership prose; author comments drop historical epic ID clutter.
- Each rule subsection works as a self-contained slice for line-range reads: optional goal-refinement pointer, concise landing paths (or a cross-cutting pointer to gate code scope), binding rules, optional inline edge cases, and optional preservation notes.
- Workflows lead with binding numbered steps and treat sequence diagrams as opt-in (only when three or more boundaries or branching and asynchronous handoffs make a diagram clearer than steps); multiple entry surfaces fold into a workflow triggers line unless many distinct paths exist.
- A conditional cross-rule decision and error matrix replaces the catch-all conditions table, forbids merely negating rules already stated above, and adds a user-copy column only when user-facing copy varies per case.
- The rules section may be omitted when the document exists solely for a state machine or multi-step orchestration workflow.

### G2 (unified contracts template) — Contracts template unifies interfaces, adapts tables to shape, and removes triple summaries

- The contracts template omits the top summary section, the multi-layer change summary table, the standalone reused-types section, the emitted emit-reason callout, and leaked stack-notes prose; an optional compact contract index appears only when four or more shapes or interfaces span layers.
- Commands and external contracts merge into one **Interfaces** section with self-contained subsections tagged by kind (application programming interface, command, remote procedure call, event, or storage), inline access rules, single-use input and output shapes, boundary validation, optional side effects, and a structured errors table, with no redundant summary table above the subsections.
- **Data shapes** holds shared, exported, or persisted shapes with adaptive table columns (struct, enum or union, and configuration or frontmatter), language-neutral wording with no hardcoded language or framework bias, inline reused-type notes, and advisory code fences only when a flat table cannot express the shape.
- Persistence and runtime lifecycle merge into **Storage and state**, and migration steps merge with rollout and compatibility into **Migration and rollout**.

### G3 (additive rules only) — Business rules add domain complexity beyond Design instead of mirroring Goals or Plan phase goals

Source: `spec_docs/todos.md` (Goals in plan and Rules mirroring)

- Design goals are already binding; promotion and template guidance forbid creating a rule solely to reword a Design goal in mandatory language or to attach file paths (which live on gate code scope and plan deliverables or approach).
- Rules that elaborate a Design goal cite it with a refinement pointer and state only the technical delta (invariants, precedence, calculations, concurrency or ordering constraints, state guards, or non-obvious edge cases).
- The business-logic emit bar requires domain invariants, calculations, state transitions, multi-step orchestration, or multi-condition error matrices beyond what Design goals and decisions already state.
- Validation ownership splits cleanly: structural and boundary validation lives in contracts; semantic and domain validation lives in business logic and is cited by full ID from contracts.
- Plan phase goals describe the concrete delivery increment for that phase rather than paraphrasing Design goals or rules, and phase coverage cites goals for outcomes and rules only for additive domain invariants.

### G4 (stage and audit alignment) — Promotion, planning, folded notes, writing style, and audit checks agree with the overhauled templates

- Technical promotion drops the emitted emit-reason callout and mandatory summary opener for business logic and contracts while keeping the UI template note scoped until its separate overhaul, updates stale non-goals wording to out of scope, and documents the validation split and standalone read-slice rule.
- Folded technical notes on Design align their rules and contracts hints with the standalone templates so folding a thin sibling back or promoting folded notes requires no rewrite.
- Writing style records the goal-to-rule anti-mirror rule under cite-once and updates the technical document skim path.
- The audit checklist flags goal-to-rule mirroring under document restatement and updates stale progress, depth, and document-index rows to match the folder gate and sibling presence table.
- Project overview guides stay aligned wherever business-logic or contracts sibling roles are described.

## User journeys

**In short:** Authors emit technical siblings only when they add real technical detail, iterate in one spot per change, and give implementers self-contained slices to read by line range.

### Author promotes Design to business logic or contracts

Starting point: Design is accepted and the author promotes the spec to technical documents.

1. Promotion evaluates Design against the tightened emit bar and proposes sibling presence with reasons in chat only.
2. When Design goals and decisions already specify the full behaviour, business logic is skipped or limited to folded invariants instead of rewording goals into rules.
3. Emitted business-logic and contracts files open directly on their primary binding sections without summary blocks, emitted emit-reason callouts, or leaked stack-notes prose.
4. Structural boundary validation lands in contracts, while semantic domain invariants land in business logic and are cited by full ID.

End state: Technical siblings hold strictly additive technical detail with clear ownership boundaries.

Goes wrong when:

- Promotion emits a business-logic file whose rules merely rewrite Design goals with mandatory language — fails G3 (additive rules only).
- Emitted logic or contracts files still include top summary sections, emit-reason blockquotes, or separate commands and external-contracts buckets — fails G1 (slim logic template) or G2 (unified contracts template).

Covers: G1 (slim logic template), G2 (unified contracts template), G3 (additive rules only), G4 (stage and audit alignment)

### Author iterates on a rule or contract mid-flight

Starting point: A requirement changes during review or implementation and needs one new field or validation constraint.

1. The author updates the single owning subsection — a shared shape or interface in contracts, or an additive domain rule in business logic.
2. They do not need to sync a top summary section, a multi-layer summary table, an entry-points table, a duplicate interface fence, or a mirrored sequence diagram.
3. If the change starts small and later grows (or shrinks), folded technical notes on Design share the same structure as the standalone templates.

End state: A single requirement change touches one to two local spots rather than cascading across repeated sections.

Goes wrong when:

- Adding one constraint forces updates across summary tables, flat tables, code sketches, and error matrices in the same file — fails G1 (slim logic template) or G2 (unified contracts template).

Covers: G1 (slim logic template), G2 (unified contracts template), G4 (stage and audit alignment)

### Implementer reads a cited technical section during serial execution

Starting point: An implementation plan phase links a specific rule or interface subsection in its read-first list for line-range dispatch.

1. The orchestrator resolves the line range for that single rule or interface subsection and compiles concise just-in-time reminders.
2. The worker reads that contiguous slice and finds the rule's local edge cases and preservation notes, or the interface's kind, access rule, payload, validation, side effects, and error table in one place.
3. The plan phase goal names the concrete delivery increment without repeating Design goals or business rules verbatim.

End state: Workers land the phase cleanly without hunting across four scattered sections of a technical document.

Goes wrong when:

- Rule edge cases or interface error mappings live in separate catch-all sections outside the cited line range — fails G1 (slim logic template) or G2 (unified contracts template).
- Plan phase coverage and goals double-state mirrored goals and rules — fails G3 (additive rules only).

Covers: G1 (slim logic template), G2 (unified contracts template), G3 (additive rules only)

## Problem and current behaviour

**In short:** While Design and implementation plans were overhauled for clarity and line-range handoffs, the business-logic and contracts templates still carry heavy boilerplate, internal duplication, and goal mirroring.

- **Goal-to-rule mirroring.** Most business-logic files rewrite Design goals one-for-one as rules just to add mandatory wording and file paths, and plans then paraphrase them a third time in phase goals.
- **Internal double-entry.** Business logic repeats the same flow across a top summary, rules, entry points, a sequence diagram, numbered steps, and a conditions table. Contracts repeats changes across a top summary, a change summary table, reused types, field tables, duplicate code snippets, a commands summary table, command subsections, and external contracts.
- **Contracts ceremony.** Nine rigid sections and framework-specific assumptions cause authors to avoid standalone contracts files in favour of folded notes.
- **Fragmented read slices.** Splitting one rule or interface across multiple sections fights line-range reads during serial implementation.
- **Stale audit checks.** Several audit checklist rows still expect progress, depth, and document-index lines on Design instead of the folder gate.

## Constraints

- **Preserve:** Cite-once authoring across Design, Tech, and Plan; tiered agent-note markup (short agent-named callouts and dedicated agent subsections for tables or fences); diff-only change awareness with no changelog sections; folder gate ownership of code scope, progress, and sibling presence; archived folders remain untouched.
- **Security:** Never write secret values into data shapes, interface examples, storage notes, or error tables; record secret names only.

## Concerns

- **Temporary UI template lag.** Leaving the UI template for a separate spec means technical promotion guidance must keep UI's header and opener rule scoped so authors do not hit conflicting instructions. If left unclear: authors emitting a rare UI sibling could drop or keep the wrong headings — scope UI wording explicitly under G4 (stage and audit alignment) and D5 (defer ui template).
- **Over-pruning business logic.** Tightening the business-logic emit bar could tempt authors to skip documenting real concurrency, calculation, or state-machine invariants. If left unguarded: non-obvious edge cases leak into implementation guesswork — name concrete additive triggers clearly under G3 (additive rules only).

## Decisions

**In short:** Five settled choices drop technical summaries and emitted emit-reason callouts, unify contracts interfaces, ban goal-to-rule mirroring, and defer the UI template overhaul to its own spec.

### D1 (drop tech tldr) — Drop top summary sections from logic and contracts templates

- **Date:** 2026-12-03 · **Area:** templates
- **Why:** Top summary bullets repeat primary rules and contracts within a few lines and drift during iteration; long sections already use an **In short:** line, and large contracts files can use an optional compact contract index.
- **Rejected:** Keep required top summary sections on logic and contracts.

### D2 (drop created because) — Drop emitted emit-reason callouts from logic and contracts files

- **Date:** 2026-12-03 · **Area:** templates
- **Why:** Emit-bar reasoning belongs in the promotion chat proposal (and the folder gate's sibling presence table), not as boilerplate at the top of every emitted technical document.
- **Rejected:** Keep the emit-reason blockquote at the top of emitted siblings; fold it into a subtitle line.

### D3 (unify interfaces) — Merge commands and external contracts into one Interfaces section

- **Date:** 2026-12-03 · **Area:** templates
- **Why:** Splitting commands from external contracts assumes one architecture, creates duplicate summary tables, and leaves authors unsure where routes, remote procedure calls, events, or storage boundaries belong. One **Interfaces** section tagged by kind keeps each contract self-contained.
- **Rejected:** Keep separate Commands and External contracts sections.

### D4 (additive rules only) — Ban one-for-one goal-to-rule mirroring across Design, Tech, and Plan

- **Date:** 2026-12-03 · **Area:** workflow
- **Why:** Design goals are already binding and code paths belong on gate code scope and plan deliverables or approach. Restricting rules to additive domain invariants with explicit goal-refinement pointers removes three-way restatement across Design, business logic, and plan phase goals.
- **Rejected:** Keep generating a matching rule for every Design goal; merge business logic into Design permanently.

### D5 (defer ui template) — Overhaul the UI technical template in a separate spec

- **Date:** 2026-12-03 · **Area:** scope
- **Why:** The UI template is the last template needing an overhaul and has its own surface, state, copy, and accessibility concerns; handling it separately keeps this change focused on business logic, contracts, and goal-versus-rule alignment.
- **Rejected:** Bundle a full UI template redesign into this spec.

## Glossary

- **Additive rule:** A binding business-logic rule that specifies domain invariants, precedence, calculations, concurrency constraints, state guards, or edge cases beyond what Design goals already state.
- **Standalone read slice:** A single rule or interface subsection whose line range gives an implementer all local context (edge cases, payload, validation, access, and errors) without hunting through separate catch-all sections.
- **Structural versus semantic validation:** The ownership split where type, requiredness, format, and boundary schema checks live in contracts, while cross-entity invariants, state guards, and domain rules live in business logic.
