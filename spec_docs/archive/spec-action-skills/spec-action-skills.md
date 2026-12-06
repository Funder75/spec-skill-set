---
kind: feature
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
schema_version: 3
---

# Spec action skills

- **Design:** [spec-action-skills.design.md](./spec-action-skills.design.md)
- **Tech:** [spec-action-skills.tech.md](./spec-action-skills.tech.md)

## Source

> `spec_docs/todos.md` — Steer off the "one skill to rule them all" toward stage-named peers (`spec_promote`, `spec_implement`, `spec_bootstrap`, …) for a clear action list and shorter autocomplete.

# Implementation plan

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Thin peers and umbrella allow | Done | Medium | automated | — | — | n/a |
| 2 | Ship docs list peers | Done | Low | automated | 1 | — | n/a |

## Phase 1 — Thin peers and umbrella allow

**Goal:** Every inventory peer has a thin `SKILL.md` under `skills/<peer>/`, the user-skill sync script copies those peers, and umbrella Bounds / Help allow them beside `/spec`.

**Covers:**

- G1 (peer discovery)
- G2 (shared body)
- G3 (umbrella stays)
- Shared/R1 (inventory complete), Shared/R2 (underscore tokens)
- SL1 (thin peers), SL1/R1 (redirect only), SL1/R2 (promote routes by progress), SL1/R3 (bootstrap peer), SL1/R4 (user skill sync), SL1/R5 (auto_continue peer)
- SL2 (umbrella allow), SL2/R1 (bounds peers allowed), SL2/R2 (help names peers)

**Read first:**

- [spec-action-skills.tech.md › Shared](./spec-action-skills.tech.md#shared)
- [spec-action-skills.tech.md › SL1 (thin peers)](./spec-action-skills.tech.md#sl1-thin-peers)
- [spec-action-skills.tech.md › SL2 (umbrella allow)](./spec-action-skills.tech.md#sl2-umbrella-allow)

**Tier reason:** Medium — compose many peer shells plus Progress routing and sync discovery within a known skill pattern.

**Not in this phase:** README / CONTRIBUTING / `spec_docs` README peer lists (SL3 (ship docs)).

**Approach** (advisory):

1. Emit Shared/R1 (inventory complete) peer folders with Shared/R2 (underscore tokens) frontmatter and SL1/R1 (redirect only) bodies.
2. Specialize `spec_promote` (SL1/R2 (promote routes by progress)), `spec_bootstrap` (SL1/R3 (bootstrap peer)), and `spec_auto_continue` (SL1/R5 (auto_continue peer)).
3. Extend `scripts/update-user-spec-skill.sh` per SL1/R4 (user skill sync); add committed peer-discovery tests.
4. Replace Bounds One-skill wording (SL2/R1 (bounds peers allowed)) and extend Help (SL2/R2 (help names peers)). Vertical check: every inventory token has `skills/<token>/SKILL.md` before Bounds edit.

### Test plan

- **New tests:** Destination-omitted dry-run discovers each `skills/spec_*/` sibling that has `SKILL.md` (including custom `[source]` only) and would sync into `~/.cursor/skills/<peer>/` plus Agent Store siblings beside an existing `skills/spec`; explicit `[source] [destination]` does not peer-discover; a folder without `SKILL.md` is skipped.
- **Negatives:** Missing peer `SKILL.md`; wrong frontmatter `name` warns and does not rewrite content; Agent Store root with no `skills/spec` is skipped for peers.
- **Lands:** `tests/update-user-spec-skill/` (new) — shell cases driven against a temp checkout fixture.

### Acceptance scenarios

- [x] **A1.1 — Full peer inventory on disk**
  - Journey: Discover and run a stage peer, step 2
  - Check: agent
  - Given Shared/R1 (inventory complete) lists the v1 peer tokens
  - When the implementer lists `skills/spec_*/SKILL.md`
  - Then every inventory token exists with frontmatter `name` equal to that token and `disable-model-invocation: true`

- [x] **A1.2 — Peer redirects into the shared tree**
  - Journey: Discover and run a stage peer, step 4
  - Check: agent
  - Given a peer such as `spec_implement`
  - When its body is read
  - Then it points at `../spec/SKILL.md` and the matching Infer / stage home, and does not copy `stages/` or `templates/`

- [x] **A1.3 — Promote routes by Progress**
  - Journey: Discover and run a stage peer, step 4
  - Check: agent
  - Given `skills/spec_promote/SKILL.md`
  - When Progress is `design` vs `tech` vs epic / already planned, or an odd Progress/`tech` combo
  - Then the body matches SL1/R2 (promote routes by progress): happy-path tech-specs / plan / refuse, no-tree halt, and fall-throughs defer to shared Stage detection

- [x] **A1.4 — User-skill sync discovers peers**
  - Journey: —
  - Check: automated
  - Given sibling peer folders next to `skills/spec` in a fixture checkout
  - When the sync script runs with destination omitted (dry-run ok), including custom source only
  - Then each peer with `SKILL.md` is listed for sync into `~/.cursor/skills/<peer>/` and Agent Store siblings beside existing `skills/spec`, and explicit source plus destination keeps umbrella-only behaviour

- [x] **A1.5 — Bounds allow listed peers**
  - Journey: Discover and run a stage peer, step 4
  - Check: agent
  - Given `skills/spec/SKILL.md` › Bounds
  - When One-skill is updated
  - Then adaptations stay in `skills/spec/`, Shared/R1 (inventory complete) peers are allowed, and brainstorming / planning / TDD peer trees stay forbidden

- [x] **A1.6 — Umbrella help and freeform stay**
  - Journey: Keep using the umbrella, step 2
  - Check: agent
  - Given Help after the peer edit
  - When an author would run bare `/spec` or `/spec help`
  - Then Help still describes that path, names that peers exist beside `/spec` without pasting the full inventory, and Infer routing stays in the shared skill

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/spec-action-skills/`
- [x] New sync peer-discovery tests under `tests/update-user-spec-skill/` pass (new command — confirm before running)
- [x] No peer folder copies `stages/`, `templates/`, or validate scripts

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 — Full peer inventory on disk | agent | Close-out lists each `skills/<token>/SKILL.md` path |
| A1.2 — Peer redirects into the shared tree | agent | Quote redirect + stage pointer from one peer body |
| A1.3 — Promote routes by Progress | agent | Quote Progress branches from `spec_promote` |
| A1.4 — User-skill sync discovers peers | automated | Passing tests under `tests/update-user-spec-skill/` |
| A1.5 — Bounds allow listed peers | agent | Quote updated Bounds One-skill bullet |
| A1.6 — Umbrella help and freeform stay | agent | Quote Help peer blurb; Infer table still in shared skill |

**Ask-before:** —

### Close-out

- Verified: validate exit 0; peer tests 16/16; A1.1–A1.6 evidenced (details below)
  - Validate: `/bin/sh skills/spec/scripts/validate spec_docs/spec-action-skills/` → exit 0
  - Peer-discovery tests: `/bin/sh tests/update-user-spec-skill/run.sh` → 16 Passed, 0 Failed
  - No peer `stages/`, `templates/`, or validate copies under `skills/spec_*/`
  - **A1.1** paths (each `name:` == token, `disable-model-invocation: true`):
    `skills/spec_explore/SKILL.md`, `skills/spec_create/SKILL.md`, `skills/spec_create_epic/SKILL.md`, `skills/spec_fill_conventions/SKILL.md`, `skills/spec_update/SKILL.md`, `skills/spec_promote/SKILL.md`, `skills/spec_next/SKILL.md`, `skills/spec_auto_continue/SKILL.md`, `skills/spec_implement/SKILL.md`, `skills/spec_archive/SKILL.md`, `skills/spec_audit/SKILL.md`, `skills/spec_linear_sync/SKILL.md`, `skills/spec_bootstrap/SKILL.md`
  - **A1.2** `skills/spec_implement/SKILL.md`: “Read the shared skill at `../spec/SKILL.md`” + Infer/stage → `../spec/stages/implement.md`; peer folders hold only `SKILL.md`
  - **A1.3** `skills/spec_promote/SKILL.md`: no-tree halt; epic Refusal; missing-tech/`pending`/`skipped` → tech-specs; `progress: design` → tech-specs; `progress: tech` → plan; `plan`+ with tech emitted → next-step refuse; other combos defer to shared Stage detection
  - **A1.4** automated evidence: `tests/update-user-spec-skill/run.sh` (destination-omitted dry-run peers + Agent Store siblings; custom source only; explicit source+dest umbrella-only; skip folder without `SKILL.md`; wrong-name warn without rewrite; store-without skipped)
  - **A1.5** Bounds One-skill: “Adaptations stay in this shared `skills/spec/` tree… Thin peer entry skills listed in Shared/R1 (inventory complete)… allowed beside `/spec`… MUST NOT duplicate stage files. Do not add separate skill trees or peer skills for brainstorming, planning, or TDD…”
  - **A1.6** Help: “Slash peers exist beside `/spec`… share this one workflow body… Full peer inventory lives in Shared/R1 (inventory complete)…”; bare `/spec` / `/spec help` stop blurb unchanged; Infer table still in shared skill
  - Re-validate after Close-out citation fix: `/bin/sh skills/spec/scripts/validate spec_docs/spec-action-skills/` → exit 0
- Deviations: none
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Ship docs list peers

**Goal:** Project README, CONTRIBUTING, and `spec_docs` README (plus the seed template when it shares the invoke line) name the peer slash skills next to `/spec` and say peers share one workflow body.

**Covers:**

- G4 (docs align)
- SL3 (ship docs), SL3/R1 (readme lists peers), SL3/R2 (contributing peers), SL3/R3 (spec docs readme)

**Read first:**

- [spec-action-skills.tech.md › SL3 (ship docs)](./spec-action-skills.tech.md#sl3-ship-docs)

**Tier reason:** Low — mechanical list and wording updates with stubs already decided.

**Not in this phase:** Peer `SKILL.md` bodies, Bounds, or sync script behaviour.

### Test plan

n/a — prose-only doc updates; no executable Lands in behaviour in this phase.

### Acceptance scenarios

- [x] **A2.1 — Project README lists peers**
  - Journey: Discover and run a stage peer, step 2
  - Check: agent
  - Given phase 1 peers exist
  - When `README.md` › How to use / Main actions is read
  - Then peer tokens from Shared/R1 (inventory complete) appear next to `/spec`, and the text says peers are thin entries over `skills/spec/`

- [x] **A2.2 — CONTRIBUTING mentions peers and sync**
  - Journey: —
  - Check: agent
  - Given `CONTRIBUTING.md` › Try skill changes live
  - When that section is updated
  - Then it names `skills/spec_*/` peers, local plugin reload, and that `scripts/update-user-spec-skill.sh` syncs peers

- [x] **A2.3 — spec_docs README (and seed) name peers**
  - Journey: —
  - Check: agent
  - Given `spec_docs/README.md` › How to use and Other commands › Update user skill
  - When those sections and `skills/spec/templates/spec-docs-readme.md` (same invoke line) are updated
  - Then How to use names peer slash skills beside `/spec` and repeats the shared-body note, and Update user skill notes peer sync after SL1/R4 (user skill sync)

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/spec-action-skills/`
- [x] Project docs / other markdown updated per Documenting changes (`README.md`, `CONTRIBUTING.md`, `spec_docs/README.md` How to use + Other commands Update user skill, `skills/spec/templates/spec-docs-readme.md` when the invoke line matches)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1 — Project README lists peers | agent | Close-out cites README peer list lines |
| A2.2 — CONTRIBUTING mentions peers and sync | agent | Close-out cites CONTRIBUTING peer / sync lines |
| A2.3 — spec_docs README (and seed) name peers | agent | Close-out cites both README paths |

**Ask-before:** —

### Close-out

- Verified: validate exit 0; A2.1–A2.3 evidenced (details below)
  - Validate: `/bin/sh skills/spec/scripts/validate spec_docs/spec-action-skills/` → exit 0
  - **A2.1** `README.md` › How to use: “Slash peers are thin entries over the same shared `skills/spec/` workflow”; Main actions lists Shared/R1 (inventory complete) tokens (`/spec_explore` … `/spec_bootstrap`) next to `/spec` (already present before this phase; no edit needed)
  - **A2.2** `CONTRIBUTING.md` › Try skill changes live: names `skills/spec_*/` peers, local plugin reload exposing peers with the umbrella, and `./scripts/update-user-spec-skill.sh` syncing peers when destination is omitted
  - **A2.3** `spec_docs/README.md` › How to use names peer slash skills beside `/spec` and shared-body note; Other commands › Update user skill notes peer sync; `skills/spec/templates/spec-docs-readme.md` How to use invoke line updated the same way (seed Other commands stays placeholder — no Update user skill row there)
- Deviations: none
- Follow-ups: template seed edit may need PR **No schema bump** (or hop) per maintainer schema-version rule — not a phase defect
- Blocked: —
- Ran while awaiting: —

## As built

- All Shared/R1 (inventory complete) peers live under `skills/<token>/SKILL.md` as thin redirects into `skills/spec/`.
- `scripts/update-user-spec-skill.sh` discovers and syncs `skills/spec_*/` peers when destination is omitted; tests under `tests/update-user-spec-skill/`.
- Umbrella Bounds allows those peers; Help names them without pasting the full inventory.
- Project README, CONTRIBUTING, `spec_docs/README.md`, and the seed How-to-use line list peers next to `/spec` and note the shared body.
- Follow-up: PR that touches `skills/spec/templates/spec-docs-readme.md` should mark **No schema bump** (or add a hop) per maintainer schema-version rule.
