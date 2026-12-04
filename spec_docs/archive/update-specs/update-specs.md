---
kind: feature
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
---

# Update specs

- **Design:** [update-specs.design.md](./update-specs.design.md)
- **Tech:** [update-specs.tech.md](./update-specs.tech.md)

## Source

> From `spec_docs/todos.md` (update-specs skill subcommand) plus chat investigation: post-branch schema versioning, `UPDATE_CHANGES` hops, `/spec update` for active specs and project settings only, this-repo maintainer check/CI/project rule, and CI rule that a changed schema version must be exactly `main + 1`.

## Pre-flight

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| Add `scripts/check-schema-version.sh` and list it under Other commands | new command | Yes — add script and list under Other commands | 3 |
| Add `.github/workflows/schema-version.yml` for PRs to `main` | new CI workflow | Yes — add workflow for PRs to `main` | 3 |

## Phases

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Schema stamp and catalog | Done | High | automated | — | — | n/a |
| 2 | Update action | Done | High | automated | 1 | 3 | n/a |
| 3 | Maintainer gate | Done | High | automated | 1 | 2 | n/a |

## Phase 1 — Schema stamp and catalog

**Goal:** The skill ships schema integer **1** and an empty hop catalog, stamps new feature and bugfix roots at create, and documents the settings stamp line under Project conventions.

**Covers:**

- G1 (schema stamp)
- G2 (changes catalog)
- Shared/R1 (integer schema), Shared/R2 (stamp read)
- SL1 (schema stamp), SL1/R1 (create stamps current), SL1/R2 (settings line home)
- SL2 (changes catalog), SL2/R1 (catalog files), SL2/R2 (hop block shape)

**Read first:**

- [update-specs.tech.md › Shared](./update-specs.tech.md#shared)
- [update-specs.tech.md › SL1 (schema stamp)](./update-specs.tech.md#sl1-schema-stamp)
- [update-specs.tech.md › SL2 (changes catalog)](./update-specs.tech.md#sl2-changes-catalog)

**Tier reason:** High — new shared schema contract create and later stages rely on.

**Not in this phase:** Update apply loop (`stages/update.md`); maintainer check script, CI, PR ack, or project rule.

**Approach** (advisory):

1. Ship `SCHEMA_VERSION` and `UPDATE_CHANGES.md` per Shared/R1 (integer schema) and SL2/R1 (catalog files).
2. Wire create stamps and the skill’s root frontmatter key list per SL1/R1 (create stamps current).
3. Document the settings line home per SL1/R2 (settings line home) and the hop block shape per SL2/R2 (hop block shape).

### Acceptance scenarios

- [x] **A1.1 — Create stamps current schema**
  - Journey: —
  - Check: agent
  - Given `SCHEMA_VERSION` is `1`
  - When create writes a new feature or bugfix root
  - Then frontmatter `schema_version` is `1`, and epics stay unstamped

- [x] **A1.2 — Catalog ships at baseline one**
  - Journey: Maintainer ships a breaking skill change, step 2
  - Check: agent
  - Given the skill tree under `skills/spec/`
  - When phase 1 lands
  - Then `SCHEMA_VERSION` is `1` and `UPDATE_CHANGES.md` exists with ordered-hop intro and no `1 → 2` block yet

- [x] **A1.3 — Settings stamp home in template**
  - Journey: —
  - Check: agent
  - Given the tree README template
  - When authors bootstrap Project conventions
  - Then the template documents a plain `schema_version: <n>` line under Project conventions (not README YAML frontmatter)

- [x] **A1.4 — Non-breaking changes do not bump**
  - Journey: Maintainer ships a breaking skill change, step 1
  - Check: agent
  - Given Shared/R1 (integer schema) prose
  - When a maintainer makes a guidance-only tweak
  - Then the skill text forbids bumping the integer and forbids adding a hop block

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/update-specs/`
- [x] Current-shaped validate fixtures touched for this feature include a `schema_version` stamp when appropriate
- [x] Project docs / other markdown updated per Documenting changes (root template, README template, skill root frontmatter key list)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 | agent | New create path or fixture root shows `schema_version: 1`; epic path unchanged |
| A1.2 | agent | `skills/spec/SCHEMA_VERSION` and `UPDATE_CHANGES.md` on disk |
| A1.3 | agent | `skills/spec/templates/spec-docs-readme.md` documents the settings line |
| A1.4 | agent | Shared/R1 (integer schema) states non-breaking must not bump |
| Tier validate | automated | Validate exit 0 on this folder |

**Ask-before:** —

### Close-out

- Verified: A1.1 — `skills/spec/templates/root.md` + `stages/create-spec.md` stamp from SCHEMA_VERSION; fixtures `design-only-ok.md` / `tech-emitted-ok.md` show `schema_version: 1`; epic template unstamped. A1.2 — `SCHEMA_VERSION`=`1`, `UPDATE_CHANGES.md` intro only (no `## 1 → 2`). A1.3 — `templates/spec-docs-readme.md` › Project conventions plain `schema_version: {{n}}`. A1.4 — Shared/R1 (integer schema) + `UPDATE_CHANGES.md` intro forbid non-breaking bump/hop. Tier validate — `/bin/sh skills/spec/scripts/validate spec_docs/update-specs/` exit 0.
- Deviations: —
- Follow-ups: phases 2–3 (`stages/update.md`, maintainer gate) not started
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Update action

**Goal:** An explicit `/spec update` lists pending hops, confirms, applies them to active folders and project settings only, restamps, and validates touched active folders.

**Covers:**

- G3 (update action)
- Shared/R2 (stamp read), Shared/R3 (active targets only)
- SL1/R3 (missing means one)
- SL2/R3 (pending hops)
- SL3 (update action), SL3/R1 (route update), SL3/R2 (confirm then apply), SL3/R3 (target selection)

**Read first:**

- [update-specs.tech.md › Shared](./update-specs.tech.md#shared)
- [update-specs.tech.md › SL3 (update action)](./update-specs.tech.md#sl3-update-action)

**Tier reason:** High — ordered hop apply, confirm, and multi-target writes with mid-chain stops.

**Not in this phase:** Authoring new hop blocks; maintainer CI or project rule; silent migrate from create/promote/implement/archive.

**Approach** (advisory):

1. Route explicit update asks per SL3/R1 (route update).
2. Resolve targets and pending hops per Shared/R3 (active targets only), SL2/R3 (pending hops), and SL3/R3 (target selection).
3. Confirm then apply, restamp, and validate per SL3/R2 (confirm then apply) and SL1/R3 (missing means one).

### Acceptance scenarios

- [x] **A2.1 — Explicit update opens the stage**
  - Journey: Consumer updates after a skill bump, step 1
  - Check: agent
  - Given the skill Infer / Help tables
  - When the author asks `/spec update` (or a clear equivalent)
  - Then `stages/update.md` is the routed stage, and create/promote/implement/archive do not run update as a side effect

- [x] **A2.2 — Pending hops listed before writes**
  - Journey: Consumer updates after a skill bump, step 2
  - Check: agent
  - Given a target whose effective stamp is behind `SCHEMA_VERSION`
  - When update resolves that target
  - Then it lists pending catalog hops and waits for confirm with no writes yet

- [x] **A2.3 — Confirm applies, restamps, and validates**
  - Journey: Consumer updates after a skill bump, step 3
  - Check: agent
  - Given the author confirmed pending hops
  - When update finishes the chain
  - Then hops applied in order, each touched target restamped to current `SCHEMA_VERSION`, and each touched active folder was validated

- [x] **A2.4 — Archive and pre-model stay out**
  - Journey: Consumer updates after a skill bump, step 4
  - Check: agent
  - Given an archive path or a pre-model active folder
  - When update resolves targets
  - Then archive paths are refused, pre-model folders are reported without rewrite, and `archive/` is never walked

- [x] **A2.5 — Missing stamp means baseline one**
  - Journey: —
  - Check: agent
  - Given a current-shaped active root with no `schema_version` key
  - When update reads the effective stamp
  - Then the folder is treated as baseline **1**, not as pre-model

- [x] **A2.6 — Settings-only hop restamps README**
  - Journey: —
  - Check: agent
  - Given a settings-only pending hop
  - When update applies it after confirm
  - Then the tree README Project conventions `schema_version` line is restamped without requiring a folder validate

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/update-specs/`
- [x] `skills/spec/stages/update.md` exists and Infer / Help / Stage detection route explicit update asks to it
- [x] Project docs / other markdown updated per Documenting changes when Help or status wording changes

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1 | agent | SKILL Infer row + `stages/update.md` present; no silent side-effect wording on other stages |
| A2.2 | agent | Stage requires list-then-confirm before writes |
| A2.3 | agent | Stage orders apply → restamp → validate |
| A2.4 | agent | Stage forbids archive walk/rewrite; pre-model report-and-skip |
| A2.5 | agent | Stage or Shared cite: missing stamp alone is baseline 1 |
| A2.6 | agent | Stage allows settings-only restamp without folder validate |
| Tier validate | automated | Validate exit 0 on this folder |
| Install script untouched | agent | Diff does not change the install/refresh script (Out of scope) |

**Ask-before:** —

### Close-out

- Verified: A2.1 — `skills/spec/SKILL.md` Infer row routes `/spec update` → `stages/update.md`; Help names update; Stage detection includes update in no-tree stop; create/tech-specs/plan/implement Bounds forbid silent side-effect. A2.2 — `stages/update.md` › Workflow steps 1–2 list-then-confirm, no writes before confirm. A2.3 — Workflow steps 3–5 apply → restamp → validate. A2.4 — Target selection + Bounds refuse archive and report-skip pre-model. A2.5 — Effective stamp + SL1/R3 (missing means one): missing stamp alone = baseline 1. A2.6 — Workflow step 5 settings-only MAY skip folder validate. Tier validate — `/bin/sh skills/spec/scripts/validate spec_docs/update-specs/` exit 0. Install script untouched — `scripts/update-user-spec-skill.sh` not in diff. Docs — `README.md` How to use lists `/spec update`.
- Deviations: —
- Follow-ups: phase 3 maintainer gate not started
- Blocked: —
- Ran while awaiting: —

## Phase 3 — Maintainer gate

**Goal:** This repo’s check script, CI on PRs to `main`, PR template, CONTRIBUTING, and project rule enforce equal-ok / `main + 1` and hop-or-acknowledge on contract paths — without shipping that process into the consumer skill body.

**Covers:**

- G4 (maintainer gate)
- G5 (agent reminder)
- SL4 (maintainer tooling), SL4/R1 (version rule), SL4/R2 (hop or acknowledge), SL4/R3 (agent reminder local)

**Read first:**

- [update-specs.tech.md › Shared](./update-specs.tech.md#shared)
- [update-specs.tech.md › SL4 (maintainer tooling)](./update-specs.tech.md#sl4-maintainer-tooling)
- [update-specs.tech.md › Cross-cutting boundaries and rollout](./update-specs.tech.md#cross-cutting-boundaries-and-rollout)

**Tier reason:** High — merge-gate contract other PRs rely on (version compare and hop-or-ack).

**Not in this phase:** Consumer `/spec update` behaviour; catalog authorship beyond what the check requires; copying maintainer CI process into the shipped skill Help body.

### Acceptance scenarios

- [x] **A3.1 — Equal main passes the version rule**
  - Journey: Maintainer ships a breaking skill change, step 3
  - Check: automated
  - Given branch `SCHEMA_VERSION` equals `main`
  - When the check script runs against `main`
  - Then the version rule passes

- [x] **A3.2 — Jump or downgrade fails**
  - Journey: Maintainer ships a breaking skill change, goes wrong (jump)
  - Check: automated
  - Given branch version is below `main` or greater than `main + 1`
  - When the check script runs
  - Then it exits non-zero

- [x] **A3.3 — Contract-path change needs hop or checkbox**
  - Journey: Maintainer ships a breaking skill change, step 4
  - Check: automated
  - Given a PR that changes contract paths with no new hop and no checked no-bump box
  - When the check runs
  - Then it fails; with a hop (and matching bump when required) or a checked PR-template box, it can pass the hop-or-ack duty

- [x] **A3.4 — Reminder stays this-repo only**
  - Journey: —
  - Check: agent
  - Given the project rule and `spec_docs/README.md` Other commands / Verify pointers
  - When phase 3 lands
  - Then agents editing contract paths are pointed at the check script here, and the consumer skill body does not teach this-repo CI as end-user process

- [x] **A3.5 — PR template and CONTRIBUTING name the rule**
  - Journey: Maintainer ships a breaking skill change, step 4
  - Check: agent
  - Given `.github/PULL_REQUEST_TEMPLATE.md` and `CONTRIBUTING.md`
  - When phase 3 lands
  - Then both name equal-ok / `main + 1` and hop-or-acknowledge, and the PR template includes the no-bump checkbox

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/update-specs/`
- [x] `scripts/check-schema-version.sh` covers equal-ok, `main + 1`, jump/downgrade fail, and hop-or-ack (new command — confirm before running; Pre-flight)
- [x] `.github/workflows/schema-version.yml` runs that check on pull requests to `main` (Pre-flight)
- [x] Project docs / other markdown updated per Documenting changes (`CONTRIBUTING.md`, PR template, `spec_docs/README.md` Other commands)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A3.1 | automated | Check script exit 0 when versions match |
| A3.2 | automated | Check script non-zero on jump or downgrade |
| A3.3 | automated | Check script enforces hop or PR-template ack on contract-path diffs |
| A3.4 | agent | Project rule + README pointers present; skill Help omits maintainer CI process |
| A3.5 | agent | PR template checkbox + CONTRIBUTING prose match D1 (equal ok) / D8 (no-bump form) |
| Tier validate | automated | Validate exit 0 on this folder |
| Packaging split | agent | Check script, workflow, and project rule live outside shipped consumer update stage body |

**Ask-before:** Confirm Pre-flight answers for the new check script and CI workflow before first run. (Answered Yes in root Pre-flight; not re-asked.)

### Close-out

- Verified: A3.1 — temp git repo `BASE_REF=main`, equal `SCHEMA_VERSION=1` → exit 0. A3.2 — jump `3` vs main `1` → exit 1; downgrade `1` vs main `2` → exit 1. A3.3 — templates change no hop/ack → exit 1; checked `**No schema bump**` via `PR_BODY_FILE` → exit 0; hop `## 1 → 2` + bump to `2` → exit 0; role-map change no ack → exit 1. A3.4 — `.cursor/rules/schema-version.mdc` + `spec_docs/README.md` Other commands name `./scripts/check-schema-version.sh`; `skills/spec/stages/update.md` / Help omit maintainer CI process (D4 (product vs maintainer)). A3.5 — PR template + `CONTRIBUTING.md` name equal-ok / `main + 1` and hop-or-ack with D8 (no-bump form) checkbox. Packaging split — script/workflow/rule outside consumer update stage. Tier validate — `/bin/sh skills/spec/scripts/validate spec_docs/update-specs/` exit 0. Covers G4 (maintainer gate), G5 (agent reminder), SL4/R1 (version rule), SL4/R2 (hop or acknowledge), SL4/R3 (agent reminder local), D1 (equal ok), D7 (contract paths), D8 (no-bump form).
- Deviations: —
- Follow-ups: human review of Phase 3 (Status Reviewing; not marked Done)
- Blocked: —
- Ran while awaiting: —
