# Design proposal lead — implementation plan

Phases for [design-proposal-lead.spec.md](./design-proposal-lead.spec.md).

Per-phase Status lives on [design-proposal-lead.gate.md](./design-proposal-lead.gate.md) (`phase_status`). Values: `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

Structural packet index only (matches Design Work split). Status is gate `phase_status`, not this table.

| Phase | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ---- | ----- | ---------- | --------------- |
| **1** | Proposal-led Design emit | Medium | automated | — | — |
| **2** | Gate Code scope and stages | High | automated | 1 | — |

## Phase 1 — Proposal-led Design emit

**Tracker phase:** n/a

**Goal:** New Design opens on Proposal and Out of scope with designer states and trimmed noise; Linear Abstract and create seeding follow Proposal.

**Covers:** G1 (proposal lead), G4 (abstract proposal), R1 (proposal emit), R4 (abstract proposal), D1 (proposal name), D2 (intro in proposal)

**Read first:**

- [design-proposal-lead.logic.md › R1 (proposal emit)](./design-proposal-lead.logic.md#r1-proposal-emit)
- [design-proposal-lead.logic.md › R4 (abstract proposal)](./design-proposal-lead.logic.md#r4-abstract-proposal)
- [design-proposal-lead.spec.md › G1 (proposal lead)](./design-proposal-lead.spec.md#g1-proposal-lead--design-opens-on-proposal-and-trims-stakeholder-noise)

**Tier:** Medium — many coupled emit rules inside known template and stage patterns

**Close:** automated

**Not in this phase:** Gate `## Code scope`; removing epic-child gate delay; plan invent-phases wording; validate / fixture scope rules; downstream Touched-paths rewires

**Deliverables:**

- `skills/spec/templates/spec.md` — extend: Proposal → Out of scope → Goals order; Experience and states; drop TL;DR, Proposed solution, Non-goals, Capabilities, Work split, and both code-path tables
- `skills/spec/stages/create-spec.md` — extend: emit Proposal-led Design; map epic What / Why / excludes / includes into child Proposal, Out of scope, and Goals; stop requiring Work split on feature Design
- `skills/spec/writing-style.md` — extend: Design skim opens on title and Proposal; plain-language What / Why rules
- `skills/spec/stages/linear-sync.md` — extend: spec Abstract uses Proposal; epic Abstract stays on TL;DR
- `skills/spec/stages/linear-sync/link-document.md` — extend: Abstract content and refresh use Proposal on specs
- `skills/spec/stages/tech-specs.md` — extend: stale Proposal or goals refresh note (keep Touched-paths rewire for phase 2)
- `skills/spec/analysis-checklist.md` — extend: audit Proposal, Out of scope, no empty Constraints padding; drop summary-bullet and Work-split expectations that conflict with G1 (proposal lead)
- `skills/spec/SKILL.md` — extend: Kind shape and Spec docs / Infer notes for Proposal and Out of scope (leave Code scope rename and child-gate rule for phase 2)
- `README.md` — extend: Proposal lead and Out of scope overview lines only

**Approach** (advisory):

1. Rewrite `skills/spec/templates/spec.md` to the 14-item order in G1 (proposal lead). Seed `## Proposal` with What / Why / optional Who and when. Put `## Out of scope` next. Drop `## TL;DR`, `## Proposed solution`, `## Non-goals`, default Capabilities, `## Work split`, Touched paths, and the opened-modules table.
2. In `skills/spec/stages/create-spec.md`, make Write and Self-review emit that shape. For create-spec-for, map epic seed What / Why → child Proposal, excludes → Out of scope, includes plus Outcomes → Goals. Do not change child gate delay yet.
3. Point `skills/spec/writing-style.md` skim and Reader notes at Proposal first.
4. Point Linear Abstract builders at title + Proposal for `.spec.md`; leave `.epic.md` on TL;DR. Stale-description refresh follows Proposal / Out of scope / Goals edits.
5. Update analysis-checklist and SKILL Kind / Spec-docs sentences that still require TL;DR, Non-goals, or Work split on Design.
6. Add a short README overview line for Proposal lead; leave Code scope and Work-split removal docs for phase 2.

### Acceptance scenarios

- [x] **A1.1 — Stakeholder opens on Proposal**
  - Journey: Stakeholder or designer reviews Design, step 1
  - Check: agent
  - Given the Design template after this phase
  - When a reviewer opens a new Design seed
  - Then title and `## Proposal` (What, Why, short prose) lead, with no TL;DR or Proposed solution heading

- [x] **A1.2 — Out of scope replaces Non-goals and exclusion bullets**
  - Journey: Stakeholder or designer reviews Design, step 2
  - Check: agent
  - Given the Design template and create emit rules
  - When a new feature or bugfix Design is written
  - Then `## Out of scope` sits immediately under Proposal and `## Non-goals` is absent

- [x] **A1.3 — Designer sees Experience and states before journeys**
  - Journey: Stakeholder or designer reviews Design, step 3
  - Check: agent
  - Given a UI-primary feature Design
  - When User journeys opens
  - Then an Experience and states block is required before numbered journey steps

- [x] **A1.4 — Design has no Work split or code-path tables**
  - Journey: Stakeholder or designer reviews Design, step 4
  - Check: agent
  - Given the Design template after this phase
  - When the seed is scanned for planning or code tables
  - Then Work split, Touched paths, and Path / What it does today are absent

- [x] **A1.5 — Epic child seeds Proposal from epic What and Why**
  - Journey: Author creates a standalone or epic-child spec, step 2
  - Check: agent
  - Given create-spec-for guidance after this phase
  - When a child Design is written from an epic suggested spec
  - Then epic What / Why land in child Proposal, excludes in Out of scope, and includes plus Outcomes in Goals

- [x] **A1.6 — Linear Abstract reads Proposal on specs**
  - Journey: Promoting, planning, and syncing Linear, step 3
  - Check: agent
  - Given linear-sync Abstract rules after this phase
  - When Abstract is built for a feature or bugfix
  - Then it uses the title and Proposal, while epic Abstract still uses TL;DR

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/design-proposal-lead/` from repo root)
- [x] Design template seed has no TL;DR, Proposed solution, Non-goals, Work split, or code-path tables
- [x] Project docs mention Proposal lead per Documenting changes (`README.md`)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Medium validate on this folder | automated | Close-out command result |
| A1.1–A1.6 | agent | Close-out note + cited paths / excerpts |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/design-proposal-lead/` → pass (exit 0). Template bans: `skills/spec/templates/spec.md` opens `#` → `## Proposal` → `## Out of scope` with no `## TL;DR` / `## Proposed solution` / `## Non-goals` / `## Work split` / Touched paths headings. README Proposal lead: `README.md` › What `spec_docs/` is for. **A1.1** `skills/spec/templates/spec.md` — `# {{Feature title}}` / `## Proposal` / What+Why+prose; no TL;DR or Proposed solution heading. **A1.2** same file — `## Out of scope` immediately under Proposal; create omit list bans `## Non-goals` (`skills/spec/stages/create-spec.md` › Write). **A1.3** template `### Experience and states` before journey title; create `MUST open User journeys with … Experience and states … before numbered journey steps`. **A1.4** section map drops Work split, Touched paths, Path / What it does today; create MUST NOT emit those. **A1.5** create-spec-for Seed: What/Why → child Proposal; v1 excludes → Out of scope; v1 includes + Outcomes → Goals. **A1.6** `skills/spec/stages/linear-sync.md` + `link-document.md` Abstract: `.spec.md` → title+Proposal; `.epic.md` → title+TL;DR.
- Deviations: — (Approach followed; Investigate still names “Touched paths” only as code-scope language pending Phase 2 gate Code scope rewire.)
- Follow-ups: Phase 2 — gate Code scope, child-gate-at-create, plan invent-phases, validate/fixtures, downstream Touched-paths rewires, README Kind/Work-split overview lines.
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Gate Code scope and stages

**Tracker phase:** n/a

**Goal:** Every feature or bugfix create writes gate Code scope (including epic children); downstream stages, audit, validate, and docs read that home and invent plan phases without Design Work split.

**Covers:** G2 (code scope on gate), G3 (no design work split), R2 (code scope home), R3 (plan invents phases), D3 (code scope on gate), D4 (no design work split), D5 (child gate at create), D6 (defer migration)

**Read first:**

- [design-proposal-lead.logic.md › R2 (code scope home)](./design-proposal-lead.logic.md#r2-code-scope-home)
- [design-proposal-lead.logic.md › R3 (plan invents phases)](./design-proposal-lead.logic.md#r3-plan-invents-phases)
- [design-proposal-lead.spec.md › G2 (code scope on gate)](./design-proposal-lead.spec.md#g2-code-scope-on-gate--all-code-path-tables-live-on-the-gate-for-every-spec)
- [design-proposal-lead.spec.md › D5 (child gate at create)](./design-proposal-lead.spec.md#d5-child-gate-at-create--epic-child-specs-write-a-design-stage-gate-at-create)
- [design-proposal-lead.spec.md › D6 (defer migration)](./design-proposal-lead.spec.md#d6-defer-migration--keep-stages-forward-only-and-defer-migration-to-spec-update)

**Tier:** High — cross-stage contracts, child-gate rule change, and validate scoping that must keep archive green

**Close:** automated

**Not in this phase:** Redesigning Proposal body copy already settled in phase 1; epic TL;DR redesign; `/spec update` migration command

**Deliverables:**

- `skills/spec/templates/gate.md` — extend: add `## Code scope` (`Path`, `Area`, `Today`, `Change`) to the design-stage seed
- `skills/spec/stages/create-spec.md` — extend: write design-stage gate with Code scope for standalone and create-spec-for children; store child `epic` / `depends_on` on the gate; remove temporary Design frontmatter exception and child gate delay
- `skills/spec/stages/tech-specs.md` — extend: read Code scope from the gate
- `skills/spec/stages/plan.md` — extend: invent phases from Goals / journeys / Decisions; read Code scope from the gate
- `skills/spec/stages/implement.md` — extend: convention lookup reads gate Code scope
- `skills/spec/stages/fill-conventions.md` — extend: multi-tree lookup cites gate Code scope
- `skills/spec/stages/linear-sync.md` — extend: epic-child parent lookup uses gate frontmatter
- `skills/spec/templates/business-logic.md` — extend: author header reads gate Code scope
- `skills/spec/templates/contracts.md` — extend: author header reads gate Code scope
- `skills/spec/templates/ui.md` — extend: author header reads gate Code scope
- `skills/spec/analysis-checklist.md` — extend: audit gate Code scope; drop Work-split-vs-phases checks
- `skills/spec/SKILL.md` — extend: rename Touched paths to Code scope; child gate at create; one-sentence grace note for older folders
- `skills/spec/scripts/validate` — extend: read child epic links from gate; enforce new Design bans only when Proposal or gate Code scope is present
- `skills/spec/scripts/fixtures/` — extend: update active fixtures; add Proposal + Code scope coverage
- `skills/spec/templates/spec-docs-readme.md` — extend: Design, gate Code scope, and child-gate role notes
- `spec_docs/README.md` — extend: mirror those role notes
- `README.md` — extend: gate Code scope, universal child gates, and no Design Work split

**Approach** (advisory):

1. Add `## Code scope` to `skills/spec/templates/gate.md` with Path / Area / Today / Change. Keep Phases plan-or-later only.
2. Change create so every feature or bugfix write — including create-spec-for — emits `<slug>.gate.md` at `progress: design` with Code scope filled from Investigate. Children stop at design with no tech siblings and no plan. Drop Design `epic` frontmatter.
3. Rewire tech-specs, plan, implement, fill-conventions, tech templates, and analysis-checklist to read gate Code scope. Plan invents phases without requiring Design Work split.
4. Teach validate: child epic / depends_on from gate (Design frontmatter fallback only when no gate); new Design bans only when `## Proposal` or gate `## Code scope` is present so archive stays green. Update fixtures.
5. Add the SKILL grace note for older untouched folders. Do not add multi-stage dual-read branches (`see D6 (defer migration)`).
6. Align README surfaces for Code scope, child gates, and no Work split.

### Acceptance scenarios

- [x] **A2.1 — Gate seed includes Code scope**
  - Journey: Author creates a standalone or epic-child spec, step 3
  - Check: agent
  - Given the gate template after this phase
  - When a design-stage gate is written
  - Then `## Code scope` with Path, Area, Today, and Change is present

- [x] **A2.2 — Epic child gets a design-stage gate**
  - Journey: Author creates a standalone or epic-child spec, steps 3–4
  - Check: agent
  - Given create-spec-for after this phase
  - When a child folder is created
  - Then the child has quiet Design plus a gate with Code scope and epic frontmatter, and no plan or tech siblings

- [x] **A2.3 — Downstream stages read gate Code scope**
  - Journey: Promoting, planning, and syncing Linear, step 1
  - Check: agent
  - Given tech-specs, plan, implement, fill-conventions, and tech templates after this phase
  - When those stages resolve code paths
  - Then they cite gate `## Code scope`, not Design Touched paths

- [x] **A2.4 — Plan invents phases without Design Work split**
  - Journey: Promoting, planning, and syncing Linear, step 2
  - Check: agent
  - Given plan stage and analysis-checklist after this phase
  - When a plan is written for a feature
  - Then phases come from Goals, journeys or behaviour lists, and Decisions, with no Work-split requirement

- [x] **A2.5 — Validate keeps older folders green**
  - Journey: — (D6 (defer migration))
  - Check: automated
  - Given validate after this phase and existing fixtures / archive-shaped folders
  - When validate runs on Proposal-less older folders
  - Then new Proposal / Code scope bans do not fail them, while Proposal-led fixtures enforce the new shape

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/design-proposal-lead/` from repo root)
- [x] Active fixtures under `skills/spec/scripts/fixtures/` cover Proposal plus gate Code scope
- [x] Historical / archive-shaped fixtures still pass validate
- [x] Project docs updated per Documenting changes (`README.md`, `spec_docs/README.md`, `skills/spec/templates/spec-docs-readme.md`)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| High validate on this folder | automated | Close-out command result |
| A2.1–A2.4 | agent | Close-out note + cited paths / excerpts |
| A2.5 | automated | Close-out command result on fixtures |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/design-proposal-lead/` → pass (exit 0; re-ran after fixing the bare citation). Fixtures: `design-gate-ok`, `present-gate-ok`, `plan-gate-ok`, `historical-depth-ok` → all exit 0. **A2.1** `skills/spec/templates/gate.md` — `## Code scope` with Path/Area/Today/Change. **A2.2** `skills/spec/stages/create-spec.md` › Create spec for an epic — child Design + design-stage gate with epic/depends_on/Code scope; no plan/tech. **A2.3** tech-specs/plan/implement/fill-conventions + business-logic/contracts/ui templates cite gate `## Code scope`. **A2.4** `stages/plan.md` invents phases from Goals/journeys/Decisions; analysis-checklist **Covers vs goals** (no Work-split require). **A2.5** historical-depth-ok (no Proposal/Code scope) stays green; Proposal-led fixtures enforce bans. Failure modes checked: child epic from gate frontmatter; Design bans gated on Proposal or Code scope; no dual-read stage branches added (`see D6 (defer migration)`).
- Deviations: —
- Follow-ups: Future `/spec update` migration for older folders still on TL;DR / Touched paths (`see D6 (defer migration)`).
- Blocked: —
- Ran while awaiting: —

## Risks

- **Scoped validate misses a new-shape folder.** Mitigation: trigger new bans on either `## Proposal` or gate `## Code scope`, and cover both triggers in fixtures (`see D6 (defer migration)`).
