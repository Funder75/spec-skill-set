---
kind: feature
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
progress: archived
tech: emitted
schema_version: 1
---

# Public release hardening

- **Design:** [public-release-hardening.design.md](./public-release-hardening.design.md)
- **Tech:** [public-release-hardening.tech.md](./public-release-hardening.tech.md)

## Source

> Pre-release review warnings W1–W13 on branch `flow-redux`, organized by the three review categories (Scripts & CI, Skill Templates & Stages, Packaging / Repo Hygiene / Public Docs) as candidate slices.

## Stages

| Stage | State |
| ----- | ----- |
| Design | Done |
| Tech | Done |
| Implementation plan | Done |
| Implementation | Done |

---

# Implementation plan

## Pre-flight

| Item | Kind | Answer | Asked from |
| ---- | ---- | ------ | ---------- |
| Confirm schema hop `1 → 2` covers: drop Stages/placeholder from roots that still have them; no forced rewrite of already-correct tech heading levels; stamp settings `schema_version` when still `{{n}}` or missing on current-shaped READMEs (`see` SL2/R6 (one schema hop)) | confirm | yes — hop list as written (person confirm) | 2 |

## Phases

Three phases match the three unrelated tech slices (scripts/CI, templates/stages, packaging/docs).

| Phase | Name | Status | Tier | Close | Depends on | Combinable with | Tracker phase |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- | ------------- |
| 1 | Scripts and CI | Done | High | automated | — | — | n/a |
| 2 | Templates and stages | Done | High | automated | — | — | n/a |
| 3 | Packaging and docs | Done | Medium | automated | — | — | n/a |

## Phase 1 — Scripts and CI

**Goal:** Validator prose scans finish in under one second with correct fence handling, plan-with-pending-tech fails, fixtures live under `tests/fixtures/`, CI runs every fixture, and dry-run orphan preview prints would-delete lines.

**Covers:**

- G1 (fast accurate validator)
- G2 (ci fixture coverage)
- G3 (clean plugin bundle)
- SL1 (scripts and ci)
- SL1/R1 (single awk prose scan)
- SL1/R2 (plan pending tech fail)
- SL1/R3 (fixtures outside skills)
- SL1/R4 (ci fixture job)
- SL1/R5 (dry-run orphan preview)

**Read first:**

- [public-release-hardening.tech.md › SL1 (scripts and ci)](./public-release-hardening.tech.md#sl1-scripts-and-ci)
- [public-release-hardening.tech.md › Cross-cutting boundaries and rollout](./public-release-hardening.tech.md#cross-cutting-boundaries-and-rollout)

**Tier reason:** High — validator correctness, fence scanning, and CI behaviour can pass type-free edits then fail only at runtime or in CI.

**Not in this phase:** Template contracts, schema hop, packaging docs, contributor forms, manifest metadata.

**Approach** (advisory):

1. Land SL1/R1 (single awk prose scan), keeping `is_fence_line` optional-indent behaviour.
2. Add SL1/R2 (plan pending tech fail) in root tech checks.
3. Move fixtures per SL1/R3 (fixtures outside skills); rewrite fixture path cites.
4. Add the CI job and new fixtures per SL1/R4 (ci fixture job).
5. Fix dry-run orphan preview per SL1/R5 (dry-run orphan preview).
6. Confirm fixtures are outside `skills/` so `"skills": "./skills/"` stays a safe publish root.

### Test plan

- **New tests:** `plan-pending-tech-fail` fixture; epic-child active/archived link fixtures (± no-dependency forms) under `tests/fixtures/`.
- **Negatives:** `*-fail` fixtures must exit non-zero; indented-fence markers must not false-positive; `progress: design` + `tech: pending` must not emit the new finding.
- **Lands:** `tests/fixtures/<slug>/` exercised by `/bin/sh skills/spec/scripts/validate <fixture-folder>` (and the new CI job).

### Acceptance scenarios

- [x] **A1.1 — Local validate under one second**
  - Journey: Contributor validates a spec folder locally or in continuous integration, step 1
  - Check: automated
  - Given a typical active folder such as this one
  - When the contributor runs `/bin/sh skills/spec/scripts/validate spec_docs/public-release-hardening/`
  - Then the run finishes in under one second and exits zero on a valid folder

- [x] **A1.2 — Plan with pending tech fails**
  - Journey: Contributor validates a spec folder locally or in continuous integration, step 2
  - Check: automated
  - Given a fixture at `progress: plan` with `tech: pending` and no tech file
  - When validate runs on that fixture
  - Then it emits a finding and exits non-zero

- [x] **A1.3 — CI runs the fixture suite**
  - Journey: Contributor validates a spec folder locally or in continuous integration, step 3
  - Check: automated
  - Given the new validate-fixtures workflow and moved fixtures under `tests/fixtures/`
  - When CI runs on a pull request that touches validator or fixture paths
  - Then every `*-ok` exits 0 and every `*-fail` exits non-zero, including path and epic-child cases

- [x] **A1.4 — Plugin tree has no fixtures**
  - Journey: Consumer installs and uses the skill in a single- or multi-tree repository, step 1
  - Check: automated
  - Given fixtures moved to `tests/fixtures/`
  - When a consumer installs from `"skills": "./skills/"` or runs the local sync helper
  - Then no validator fixture folders ship under `skills/spec`

- [x] **A1.5 — Dry-run orphan would-delete preview**
  - Journey: —
  - Check: automated
  - Given destination-only orphan files and `./scripts/update-user-spec-skill.sh --dry-run --yes`
  - When the helper runs
  - Then it prints would-delete lines and changes no files

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/public-release-hardening/` passes
- [x] Every fixture under `tests/fixtures/` is run with `/bin/sh skills/spec/scripts/validate <fixture-folder>` (`*-ok` → 0, `*-fail` → non-zero)
- [x] Maintainer docs that hardcoded `skills/spec/scripts/fixtures/` are updated per Documenting changes (when any such cite exists)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A1.1 — Local validate under one second | automated | Validate timing + exit 0 on this folder |
| A1.2 — Plan with pending tech fails | automated | `plan-pending-tech-fail` fixture exit non-zero |
| A1.3 — CI runs the fixture suite | automated | Workflow runs all fixtures; new epic-child / path cases included |
| A1.4 — Plugin tree has no fixtures | automated | No fixture tree under `skills/`; plugin `"skills"` path unchanged |
| A1.5 — Dry-run orphan would-delete preview | automated | Dry-run stdout shows would-delete; filesystem unchanged |

**Ask-before:** —

### Close-out

- Verified: A1.1 **pass** — validate this folder exit 0 in ~0.81s after person Pre-flight confirm. A1.2 **pass** — `plan-pending-tech-fail` emits `tech is pending` and exits non-zero. A1.3 **pass** — local suite 9 `*-ok` / 8 `*-fail` (check-paths-fail with `--check-paths`) + workflow present. A1.4 **pass** — no fixtures under `skills/`; plugin `"skills": "./skills/"` unchanged. A1.5 **pass** — `--dry-run --yes` prints `(dry-run) would delete` and leaves orphans on disk. Failure modes: indented-fence markers skipped; `design`+`tech:pending` and `tech:skipped` stay clean; dry-run without `--yes` keeps ask-preview.
- Deviations: Phase 1 owns validate/fixtures/CI/sync-helper (+ optional SL1/R2 (plan pending tech fail) I/O table row on tech.md). SL2 (templates and stages) local-choice lines and Open question Q2 (promote path lands) on `public-release-hardening.tech.md` are pre-existing/out of this unit; `spec_docs/rebrand-naming.md` is not part of this unit (reverted). Pre-flight Answer set after person confirm (hop list as written). CI special-cases `check-paths-fail` with `--check-paths` (fixture design: plain validate stays clean).
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Phase 2 — Templates and stages

**Goal:** Root and tech templates match the agreed contracts, bootstrap stamps schema version, multi-tree path lookups are home-aware, prompts are stripped and deduped, and hop `1 → 2` ships in one bump.

**Covers:**

- G4 (consistent templates schema)
- G5 (multi tree consistency)
- G6 (lean public prompts)
- SL2 (templates and stages)
- SL2/R1 (drop root stages sections)
- SL2/R2 (tech nested headings)
- SL2/R3 (bootstrap schema stamp)
- SL2/R4 (multi tree path fixes)
- SL2/R5 (strip and dedupe prompts)
- SL2/R6 (one schema hop)

**Read first:**

- [public-release-hardening.tech.md › SL2 (templates and stages)](./public-release-hardening.tech.md#sl2-templates-and-stages)
- [public-release-hardening.tech.md › Cross-cutting boundaries and rollout](./public-release-hardening.tech.md#cross-cutting-boundaries-and-rollout)

**Tier reason:** High — prompt cleanup and schema hop touch many skill files; mistakes can drop workflow rules while still looking fine in a skim.

**Not in this phase:** Validator scripts, fixture move/CI, packaging manifest, public README rewrite, contributor issue templates.

**Approach** (advisory):

1. Apply SL2/R1 (drop root stages sections) and SL2/R2 (tech nested headings) on the templates.
2. Wire SL2/R3 (bootstrap schema stamp) in Bootstrap and fill-conventions.
3. Fix multi-tree paths per SL2/R4 (multi tree path fixes).
4. Strip and dedupe per SL2/R5 (strip and dedupe prompts); keep `D1 (role map)` heading text.
5. Bump and document hop `1 → 2` last per SL2/R6 (one schema hop).

### Test plan

- **n/a.** This phase edits skill templates and stage prose; committed verification is `./scripts/check-schema-version.sh` plus agent inspection of stamped / path wording — not new validate fixtures.

### Acceptance scenarios

- [x] **A2.1 — Bootstrap stamps schema version**
  - Journey: Consumer installs and uses the skill in a single- or multi-tree repository, step 2
  - Check: agent
  - Given Bootstrap or fill-conventions creates a new tree README from the template
  - When that write completes
  - Then `schema_version` is the integer from `skills/spec/SCHEMA_VERSION`, not `{{n}}`

- [x] **A2.2 — Multi-tree paths and lean prompts**
  - Journey: Consumer installs and uses the skill in a single- or multi-tree repository, step 3
  - Check: agent
  - Given create, audit, and Linear sync stage text after this phase
  - When an agent follows those stages in a package-tree home
  - Then wireframe and conventions paths resolve via home tree first, and dangling historical cites / duplicated policy blocks are gone without dropping `D1 (role map)`

- [x] **A2.3 — One schema hop for template contracts**
  - Journey: —
  - Check: automated
  - Given SL2/R1 (drop root stages sections) and SL2/R2 (tech nested headings) land with bootstrap stamp guidance
  - When `SCHEMA_VERSION` and `UPDATE_CHANGES.md` are updated
  - Then the integer is `2`, hop `1 → 2` exists, and `./scripts/check-schema-version.sh` passes

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/public-release-hardening/` passes
- [x] `./scripts/check-schema-version.sh` passes
- [x] Other markdown for template / conventions wording updated per Documenting changes when those surfaces change (`skills/spec/templates/spec-docs-readme.md`, and `spec_docs/README.md` only if status-list wording drifted)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A2.1 — Bootstrap stamps schema version | agent | Close-out cites the stamped README path or stage excerpt |
| A2.2 — Multi-tree paths and lean prompts | agent | Close-out cites stage lines for home-tree resolution and surviving `D1 (role map)` |
| A2.3 — One schema hop for template contracts | automated | `SCHEMA_VERSION` = 2; hop block present; check-schema-version exit 0 |

**Ask-before:** —

### Close-out

- Verified: validate exit 0; A2.1 Bootstrap/fill-conventions stamp `schema_version` from `SCHEMA_VERSION` (`skills/spec/SKILL.md` › Bootstrap step 1; `stages/fill-conventions.md` Direct entry); A2.2 create-spec wireframe home-tree path, audit home-tree README first, linear-sync Convention lookup, create-spec Bootstrap pointer-dedupe, `D1 (role map)` heading intact in `SKILL.md`; A2.3 `SCHEMA_VERSION`=2, hop `## 1 → 2` in `UPDATE_CHANGES.md`, `BASE_REF=5c31f23` `./scripts/check-schema-version.sh` exit 0. Failure modes: template `root.md` has no `## Stages`; tech.md Shared and slice type/interface items are `####`; Q2 (promote path lands) Answer recorded (no promote Lands).
- Deviations: Default `./scripts/check-schema-version.sh` (BASE=`origin/main`) cannot read `SCHEMA_VERSION` on main yet — file was introduced on this branch — so A2.3 evidence uses `BASE_REF=5c31f23` (the commit that introduced `SCHEMA_VERSION=1`; main+1 / hop-or-ack ok). SL2/R5 (strip and dedupe prompts): no remaining dead folder-slug cites under `skills/spec/` vs active+archive folders; duplicated Bootstrap steps collapsed to SKILL pointer (no full prose rewrite). Also fixed phase 3 Close-out Verified same-line emptiness so validate accepts Done phases.
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## Phase 3 — Packaging and docs

**Goal:** Merge-prep is archived, conventions placeholders are resolved, contributor templates match current workflow, plugin manifest is release-ready, public README is scannable, and the chalk stylesheet link carries SRI.

**Covers:**

- G7 (clean repo hygiene)
- G8 (public release polish)
- SL3 (packaging and docs)
- SL3/R1 (merge-prep archived)
- SL3/R2 (conventions placeholders)
- SL3/R3 (contributor templates)
- SL3/R4 (plugin manifest release)
- SL3/R5 (readme skim sections)
- SL3/R6 (wireframe sri)

**Read first:**

- [public-release-hardening.tech.md › SL3 (packaging and docs)](./public-release-hardening.tech.md#sl3-packaging-and-docs)
- [public-release-hardening.tech.md › Cross-cutting boundaries and rollout](./public-release-hardening.tech.md#cross-cutting-boundaries-and-rollout)

**Tier reason:** Medium — most edits are decided local choices; README reshape and SRI pin need careful but patterned judgment.

**Not in this phase:** Validator internals, fixture/CI work, schema hop, skill prompt strip/dedupe beyond the wireframe `<link>` / VOCAB cites.

**Approach** (advisory):

1. Verify SL3/R1 (merge-prep archived); record no-op when already satisfied.
2. Resolve conventions placeholders per SL3/R2 (conventions placeholders); leave scratch notes untouched.
3. Update contributor templates per SL3/R3 (contributor templates).
4. Bump and fill manifest metadata per SL3/R4 (plugin manifest release).
5. Reshape public README per SL3/R5 (readme skim sections).
6. Add chalk SRI per SL3/R6 (wireframe sri) using the fetched pin hash — stop if the pin cannot be fetched.

### Test plan

- **n/a.** Docs, conventions, templates, and manifest metadata; verification is agent inspection plus validate on this folder — no new executable suite.

### Acceptance scenarios

- [x] **A3.1 — Public README is scannable**
  - Journey: New user evaluates the repository and files an issue or pull request, step 1
  - Check: agent
  - Given the post-edit `README.md`
  - When a new user skims How to use and what `spec_docs/` is for
  - Then dense walls are split into short subsections without new product claims

- [x] **A3.2 — Manifest and conventions look release-ready**
  - Journey: New user evaluates the repository and files an issue or pull request, step 2
  - Check: agent
  - Given `.cursor-plugin/plugin.json` and `spec_docs/README.md`
  - When the user inspects packaging and active conventions
  - Then version is `0.2.0` with author / repository / homepage filled, merge-prep is archived, and conventions have no leftover `{{…}}`

- [x] **A3.3 — Contributor templates use current workflow**
  - Journey: New user evaluates the repository and files an issue or pull request, step 3
  - Check: agent
  - Given issue, PR, and contributing templates
  - When a contributor opens a form or PR
  - Then Depth / lite prompts are gone and Kind / progress wording remains where it still applies

- [x] **A3.4 — Wireframe stylesheet has SRI**
  - Journey: —
  - Check: agent
  - Given create-spec wireframe `<link>` and chalk VOCAB guidance
  - When those surfaces are read after the edit
  - Then the pinned `chalk-css@0.2.0` URL remains and `integrity` + `crossorigin="anonymous"` match that pin

### Done when

- [x] `/bin/sh skills/spec/scripts/validate spec_docs/public-release-hardening/` passes
- [x] Project docs updated per Documenting changes (`README.md`; `spec_docs/README.md` when conventions placeholders change)

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| A3.1 — Public README is scannable | agent | Close-out cites README subsection headings |
| A3.2 — Manifest and conventions look release-ready | agent | Close-out cites manifest fields + conventions excerpt; merge-prep path |
| A3.3 — Contributor templates use current workflow | agent | Close-out cites template paths with no Depth/lite |
| A3.4 — Wireframe stylesheet has SRI | agent | Close-out cites `<link>` attributes (path or excerpt) |

**Ask-before:** If the pinned `chalk-css@0.2.0` bytes cannot be fetched to compute integrity, stop — do not ship a guessed hash (`see` SL3/R6 (wireframe sri)).

### Close-out

- Verified: validate exit 0; A3.1 README skim headings; A3.2 plugin 0.2.0 + conventions; A3.3 templates no Depth/lite; A3.4 matching SRI in create-spec + VOCAB (`sha384-0rtr3sUjrpEMLErOSH07rSo1dxUGj99JNSNBnCX4fNqIFc+ObijROJ8mLss+zq3o`). Detail: README `### Create` / `### Promote and implement` / `### Binding contracts` / `### What \`spec_docs/\` is for` / `### Trees and homes` / `### What a folder contains` / `### Tech, phases, and wireframes`; plugin `author.name` Funder75 repo/homepage filled; merge-prep `progress: archived` (SL3/R1 (merge-prep archived) no-op); Stack notes `none`; issue/PR/CONTRIBUTING paths as listed in Gates evidence.
- Deviations: none
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —

## As built

- **Scripts and CI.** Single awk prose scan and plan/implementing + `tech: pending` fail live in `skills/spec/scripts/validate`. Fixtures live under `tests/fixtures/` with `.github/workflows/validate-fixtures.yml`. Dry-run orphan would-delete preview is in `scripts/update-user-spec-skill.sh`.
- **Templates and stages.** Starter `templates/root.md` drops Stages / empty Implementation-plan placeholder; tech template type and interface items are `####`. Bootstrap stamps `schema_version`. Create-spec / audit / linear-sync resolve home-tree paths. `SCHEMA_VERSION` is `2` with hop `1 → 2` (schema check vs intro commit on this branch until the file exists on main).
- **Packaging and docs.** Merge-prep archived; conventions placeholders cleared; contributor templates drop Depth/lite; plugin `0.2.0` with author/repo/homepage; README skim subsections; chalk wireframe SRI on create-spec + VOCAB.
