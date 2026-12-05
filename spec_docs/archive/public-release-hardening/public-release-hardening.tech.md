# Public release hardening — technical

Technical surface for **public-release-hardening**. [public-release-hardening.design.md](./public-release-hardening.design.md) owns scope, non-goals, journeys, and decisions; cite them in full form (`see D1 (drop root stages table)`). Do not restate those Design-owned facts here.

## SL1 (scripts and ci)

Owns validator speed and correctness, fixture packaging outside the skill tree, CI coverage of those fixtures, and accurate dry-run orphan preview in the local sync helper.

It leaves template contracts, stage prompt cleanup, and public packaging docs to other slices.

> **Agent — Mirror:** `skills/spec/scripts/validate` › `is_fence_line`. Keep optional-indent fence detection when rewriting prose scans.

> **Agent — Update callers:**
>
> - Fixture Done when / path cites under the old `skills/spec/scripts/fixtures/` tree (rewrite after the move)
> - Any maintainer docs that hardcode that fixtures path

### Rules

#### SL1/R1 (single awk prose scan)

**Lands in:** `skills/spec/scripts/validate` › prose-scan loops (approx. lines 138–260; symbols `strip_inline_code`, `is_fence_line`, and the three `while read` passes)

- The implementer MUST replace the three separate line-by-line shell loops for placeholders / suggestions / HTML comments, bare citations, and reused short names with one `awk` (or equal single-process) pass per file (`see G1 (fast accurate validator)`).
- That pass MUST treat indented fence openers the same as column-0 fences (reuse the optional-indent fence rule from `is_fence_line`).
- Validating a typical active folder MUST finish in under one second on a normal developer machine.
- Existing pass and fail findings for valid folders and for stored `tech: skipped` without a tech file MUST remain intact.

> **Agent — Preserve:** Exit codes and finding wording for folders that already pass or fail today, including `lean-skipped-ok`.

| Input | Output |
| ----- | ------ |
| Indented fenced block with `{{…}}` or `<!--` | No placeholder / comment finding for those lines |
| Indented fenced block with bare-citation or short-name markers | No bare-citation / short-name finding for those lines |
| Column-0 fence with the same markers | Same skip behaviour as today |
| Prose line with leftover `{{…}}` | Emit leftover-placeholder finding |
| Prose line with bare citation or conflicting short name | Emit today’s finding |

#### SL1/R2 (plan pending tech fail)

**Lands in:** `skills/spec/scripts/validate` › `check_root_tech` (and/or adjacent root checks after `check_root_phases`)

- When root frontmatter `progress` is `plan` or `implementing` and `tech` is `pending`, validate MUST emit a finding and exit non-zero (`see G1 (fast accurate validator)`).
- This finding MUST NOT fire for `progress: archived` solely from Design scope (`see G1 (fast accurate validator)` — plan or implementing only).
- Stored `tech: skipped` without a tech file MUST NOT gain this finding solely from that combination (`see G1 (fast accurate validator)` acceptance for legacy skipped).
- **Local choice:** Finding wording matches existing `check_*` style; MAY include the substrings `tech` and `pending` so fixtures can assert stably.

| Input | Output |
| ----- | ------ |
| `progress: plan`, `tech: pending`, no `.tech.md` | Finding; exit non-zero |
| `progress: implementing`, `tech: pending`, no `.tech.md` | Finding; exit non-zero |
| `progress: plan` or `implementing`, `tech: pending`, `.tech.md` present | Finding; exit non-zero (frontmatter-only; file presence does not clear it) |
| `progress: design`, `tech: pending`, no `.tech.md` | No this finding |
| `progress: archived`, `tech: pending`, no `.tech.md` | No this finding |
| `progress: plan`, `tech: skipped`, no `.tech.md` | No this finding (legacy skip) |
| `progress: plan`, `tech: emitted`, `.tech.md` present | No this finding |

#### SL1/R3 (fixtures outside skills)

**Lands in:** `skills/spec/scripts/fixtures/` → `tests/fixtures/` › tree move

- The implementer MUST move every validator fixture folder out of `skills/spec/` so published plugins and local skill sync copies do not include them (`see G3 (clean plugin bundle)`).
- **Local choice:** destination root is `tests/fixtures/` at the repo root (one folder per existing fixture slug).
- After the move, `.cursor-plugin/plugin.json` `"skills": "./skills/"` MUST continue to exclude those fixtures because they no longer live under `skills/`.
- `scripts/update-user-spec-skill.sh` MUST keep copying only `skills/spec` (fixtures stay out of that tree).

#### SL1/R4 (ci fixture job)

**Lands in:** `.github/workflows/validate-fixtures.yml` › `new` (reason: no CI job runs validate fixtures today; `schema-version.yml` stays separate)

- Continuous integration MUST run every `*-ok` and `*-fail` fixture under the post-move fixtures root on pull requests and pushes that touch validator or fixture paths (`see G2 (ci fixture coverage)`).
- **Local choice:** trigger on `pull_request` and `push` to `main`, with path filters for `skills/spec/scripts/validate`, `tests/fixtures/**`, and this workflow file.
- The job MUST invoke `/bin/sh skills/spec/scripts/validate <fixture-folder>` for each fixture: expect exit `0` for `*-ok`, non-zero for `*-fail`.
- The suite MUST cover path checking (`check-paths-fail`), and MUST add fixtures for active and archived epic-child link cases (including matching no-dependency forms) plus the invalid plan-with-pending-tech failure from SL1/R2 (plan pending tech fail).
- **Local choice:** New folders under `tests/fixtures/` use the existing fixture layout; slugs encode the case (epic-child active/archived ± no-dependency; `plan-pending-tech-fail`). Bodies are minimal files that trip only the intended check.

#### SL1/R5 (dry-run orphan preview)

**Lands in:** `scripts/update-user-spec-skill.sh` › `DELETE_ORPHANS` / dry-run branch (approx. lines 133–160)

- When both `--dry-run` and `--yes` are set and destination-only files exist, the script MUST set `DELETE_ORPHANS=1` for preview purposes so the dry-run path prints that those orphans would be deleted (`see G3 (clean plugin bundle)`).
- Dry-run MUST NOT delete or copy files.

| Input | Output |
| ----- | ------ |
| `--dry-run --yes`, orphans present | Print would-delete lines; no filesystem change |
| `--dry-run` without `--yes`, orphans present | Keep today’s ask-preview message; no delete |
| `--yes` without `--dry-run`, orphans present | Delete orphans after copy (unchanged) |

### Interfaces

### Validate fixture runner

- **Kind:** command · **Lands in:** `.github/workflows/validate-fixtures.yml` › job step
- **Command or route:** `/bin/sh skills/spec/scripts/validate`
- **Flags:** n/a
- **Environment:** n/a
- **Parameters:** one positional path — a fixture folder under `tests/fixtures/<slug>/`
- **Exit or status:** `0` for `*-ok`; non-zero for `*-fail`
- **Format markers:** n/a
- **Payload:** fixture folder path only
- **Side effects:** none beyond validate findings on stdout/stderr

### Sync skill helper

- **Kind:** command · **Lands in:** `scripts/update-user-spec-skill.sh` › main
- **Command or route:** `./scripts/update-user-spec-skill.sh`
- **Flags:** `--dry-run` `--yes` (`-y`)
- **Environment:** n/a
- **Parameters:** optional `[source] [destination]`
- **Exit or status:** `0` on success; `1`/`2` on usage or missing source
- **Format markers:** `(dry-run) would delete`, `(dry-run) would copy`
- **Payload:** n/a
- **Side effects:** copy and optional orphan delete unless `--dry-run`

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Plan or implementing + `tech: pending` | reject (finding) | `skills/spec/scripts/validate` › SL1/R2 (plan pending tech fail) |
| Fixture move leaves stale path cites | reject until callers updated | implement session › SL1/R3 (fixtures outside skills) |
| CI `*-ok` exits non-zero or `*-fail` exits 0 | fail the job | `.github/workflows/validate-fixtures.yml` |

## SL2 (templates and stages)

Owns root and tech template contract fixes, bootstrap schema stamping, multi-tree path corrections, and prompt strip/dedupe under one schema hop.

It leaves validator/CI scripts and public packaging docs to other slices.

> **Agent — Mirror:** `skills/spec/UPDATE_CHANGES.md` › hop block shape. New hop MUST use Detect / Change — specs / Change — settings / Human stops / Done when.

> **Agent — Update callers:**
>
> - `scripts/check-schema-version.sh` › contract-path grep for `D1 (role map)` (MUST keep that heading text)
> - Active-folder update path via `/spec update` after the hop lands

### Rules

#### SL2/R1 (drop root stages sections)

**Lands in:** `skills/spec/templates/root.md` › `## Stages` table and `# Implementation plan` placeholder

- The starter root template MUST drop the unused `## Stages` table and the empty `# Implementation plan` placeholder (`see D1 (drop root stages table)`, `see G4 (consistent templates schema)`).
- Frontmatter `progress` / `tech` and the later `## Phases` table remain the status homes; stages MUST NOT be instructed to maintain a duplicate Stages table.
- Author HTML comments in that template MUST be updated so they no longer require those sections.

#### SL2/R2 (tech nested headings)

**Lands in:** `skills/spec/templates/tech.md` › Data shapes / Interfaces item headings

- Nested type and interface item headings under `### Data shapes` and `### Interfaces` MUST sit at `####` (one level below their parent section wrappers) (`see G4 (consistent templates schema)`).
- Both the Shared and per-slice copies of those blocks **inside** `skills/spec/templates/tech.md` MUST receive the same heading-level fix (no other files).

#### SL2/R3 (bootstrap schema stamp)

**Lands in:** `skills/spec/SKILL.md` › `## Bootstrap`; `skills/spec/stages/fill-conventions.md`; `skills/spec/templates/spec-docs-readme.md` › `schema_version: {{n}}`

- When Bootstrap copies `templates/spec-docs-readme.md` into a new tree README, it MUST replace `schema_version: {{n}}` with the integer from `skills/spec/SCHEMA_VERSION` in the same write (`see G4 (consistent templates schema)`).
- Fill-conventions (including direct entry that copies the template first) MUST stamp that integer the same way when creating a new conventions file.
- Leaving `{{n}}` in a newly created tree conventions file is a defect.
- **Local choice:** If `SCHEMA_VERSION` is unreadable, stop as incomplete bootstrap; never leave `{{n}}`.

#### SL2/R4 (multi tree path fixes)

**Lands in:** `skills/spec/stages/create-spec.md` › wireframe write step; `skills/spec/stages/audit.md` › Preconditions; `skills/spec/stages/linear-sync.md` › conventions read

- Optional wireframe writes MUST use the resolved home-tree folder path `…/spec_docs/<slug>/<slug>.wire.html`, not a hardcoded root-only `spec_docs/<slug>/…` (`see G5 (multi tree consistency)`).
- Audit MUST treat a missing tree README using the same home-tree resolution as other stages (active tree first), not only root `spec_docs/README.md`.
- **Local choice:** Resolve conventions README via home tree first; if absent, fall back to root `spec_docs/README.md`; if both absent, keep today’s missing-conventions stop.
- Linear sync MUST load **Project conventions** via Convention lookup (home tree first, root for empty placeholders), not a hardcoded `spec_docs/README.md` path alone.

#### SL2/R5 (strip and dedupe prompts)

**Lands in:** `skills/spec/SKILL.md` and `skills/spec/stages/*.md` (plus linear-sync hooks as needed) › dangling parenthetical cites and duplicated policy blocks

- The implementer MUST remove dangling parenthetical citations that point at deleted historical specs (`see D2 (strip and deduplicate)`, `see G6 (lean public prompts)`).
- Repeated policy boilerplate across skill and stage files MUST consolidate so each rule lives in one owning place.
- Every existing workflow rule, stage gate, and the role-map heading anchor `D1 (role map)` verified by `scripts/check-schema-version.sh` MUST survive intact.
- **Local choice:** Prefer deleting dead cites and collapsing each duplicated policy into the earliest skill/stage file that already states it; other copies become one-line pointers. No full prose rewrite in this slice.
- **Local choice:** Treat a parenthetical cite as dangling when its target slug or folder is absent from the active tree and that tree’s `archive/`; do not strip cites that still resolve.

#### SL2/R6 (one schema hop)

**Lands in:** `skills/spec/SCHEMA_VERSION`; `skills/spec/UPDATE_CHANGES.md` › new `1 → 2` hop

- Template contract changes in SL2/R1 (drop root stages sections) and SL2/R2 (tech nested headings), plus bootstrap stamp guidance that changes emitted settings shape, MUST ship together under one schema integer bump (`see G4 (consistent templates schema)`).
- **Local choice:** bump `SCHEMA_VERSION` from `1` to `2` and append hop `1 → 2` with Detect / Change — specs / Change — settings / Human stops / Done when covering: drop Stages/placeholder from roots that still have them when hopping; no forced rewrite of already-correct tech heading levels in active folders; stamp settings `schema_version` when still `{{n}}` or missing on current-shaped READMEs.
- Guidance-only edits for SL2/R4 (multi tree path fixes) and SL2/R5 (strip and dedupe prompts) MUST NOT invent a second hop by themselves.

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| New tree README still has `schema_version: {{n}}` | treat as incomplete bootstrap | Bootstrap / fill-conventions › SL2/R3 (bootstrap schema stamp) |
| Prompt cleanup drops `D1 (role map)` heading text | CI / check-schema-version fails | `scripts/check-schema-version.sh` › contract path |
| Schema integer jumps more than +1 | reject | `scripts/check-schema-version.sh` |

## SL3 (packaging and docs)

Owns this-repo hygiene for release, contributor template wording, plugin manifest metadata/version, public README skim structure, and wireframe stylesheet integrity.

It leaves validator internals and skill-template contracts to other slices.

> **Agent — Mirror:** `.cursor-plugin/plugin.json` › existing fields. Extend metadata; do not rename `name` / `skills`.

> **Agent — Update callers:**
>
> - `skills/spec/assets/chalk/VOCAB.md` › stylesheet link guidance (keep pin + add integrity)
> - `skills/spec/stages/create-spec.md` › wireframe `<link>` example when SRI is added

### Rules

#### SL3/R1 (merge-prep archived)

**Lands in:** `spec_docs/archive/merge-prep/` › root frontmatter `progress`

- Before release polish lands on `main`, `merge-prep` MUST live under `spec_docs/archive/merge-prep/` with `progress: archived` (`see G7 (clean repo hygiene)`).
- **Local choice:** This checkout already satisfies that layout; implement verifies and records no-op when unchanged.
- The implementer MUST NOT delete or rewrite archived merge-prep content as part of this rule.

#### SL3/R2 (conventions placeholders)

**Lands in:** `spec_docs/README.md` › **Project conventions**

- Unfilled `{{…}}` placeholders in this repository’s conventions (including the inapplicable Close → label map under a no-tracker Work items section) MUST be resolved or removed (`see G7 (clean repo hygiene)`).
- **Local choice:** Keep “no work-item system” prose; remove the orphaned Close → label map line; set Stack notes fields that do not apply to this skill plugin to `none` (UI library, data access, validation, errors, i18n).
- `spec_docs/rebrand-naming.md` and `spec_docs/todos.md` MUST remain untouched (`see D3 (keep scratch notes)`).

#### SL3/R3 (contributor templates)

**Lands in:** `.github/ISSUE_TEMPLATE/bug_report.yml`; `.github/ISSUE_TEMPLATE/feature_request.yml`; `.github/PULL_REQUEST_TEMPLATE.md`; `CONTRIBUTING.md`

- Bug report, feature request, pull request, and contributing templates MUST drop retired Depth and lite-mode wording in favour of current workflow concepts (`see G7 (clean repo hygiene)`).
- Placeholders and dropdowns MUST NOT ask for Depth / `as lite` / lite plans.
- Mentions of Kind that still apply MAY remain when they refer to feature / bugfix / epic.
- **Local choice:** Replace Depth / lite examples with Kind (`feature` / `bugfix`) and `progress` / `tech` wording; feature-request Area option `Gates / Depth / Kind` becomes `Gates / Kind / progress`; PR test-plan Depth checkbox becomes Kind / progress behaviour.

#### SL3/R4 (plugin manifest release)

**Lands in:** `.cursor-plugin/plugin.json` › `version`, `author`, `repository`, `homepage`

- The plugin manifest MUST bump `version` to `0.2.0` and include author, repository, and homepage metadata (`see D4 (bump manifest version)`, `see G8 (public release polish)`).
- **Local choice:** `repository` and `homepage` use `https://github.com/Funder75/spec-skill-set`; `author` uses the GitHub owner display used on that repo (`Funder75`) unless packaging schema requires an object form — then `{ "name": "Funder75" }`.

#### SL3/R5 (readme skim sections)

**Lands in:** `README.md` › dense lifecycle paragraphs (approx. How to use / What `spec_docs/` is for)

- Dense lifecycle paragraphs MUST be broken into concise, scannable sections without losing accuracy (`see G8 (public release polish)`).
- **Local choice:** Split the long How-to-use and `spec_docs/` explainer walls into short subsections with one job each; do not invent new product claims.

#### SL3/R6 (wireframe sri)

**Lands in:** `skills/spec/stages/create-spec.md` › wireframe `<link>`; `skills/spec/assets/chalk/VOCAB.md` › stylesheet guidance

- The optional wireframe stylesheet reference MUST keep the pinned `chalk-css@0.2.0` URL and MUST add Subresource Integrity (`integrity` + `crossorigin="anonymous"`) matching that pin (`see G8 (public release polish)`).
- **Local choice:** Integrity is `sha384-…` of the pinned `chalk-css@0.2.0` unpkg bytes; same token in VOCAB and create-spec. If the pin cannot be fetched at implement time, stop — do not ship a guessed hash.

### Interfaces

### Plugin manifest fields

- **Kind:** message · **Lands in:** `.cursor-plugin/plugin.json` › root object
- **Command or route:** n/a
- **Flags:** n/a
- **Environment:** n/a
- **Parameters:** n/a
- **Exit or status:** n/a
- **Format markers:** n/a
- **Payload:** `version`=`0.2.0`; `author`; `repository`; `homepage`; existing `name` / `displayName` / `description` / `license` / `keywords` / `skills` unchanged in meaning
- **Side effects:** Marketplace / install metadata visible to consumers

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Scratch notes deleted | reject (out of scope) | implement session › SL3/R2 (conventions placeholders) / `see D3 (keep scratch notes)` |
| Manifest stays at `0.1.0` or omits metadata | reject vs G8 (public release polish) | implement session › SL3/R4 (plugin manifest release) |
| Wireframe link lacks integrity after edit | reject | implement session › SL3/R6 (wireframe sri) |

## Cross-cutting boundaries and rollout

- **Schema hop 1 → 2.** Template starter shape and settings stamp change with SL2/R6 (one schema hop). Active folders and tree READMEs pick it up only through `/spec update`, not silent side effects. · **Maps to:** Pre-flight (confirm hop list) / Gates (`./scripts/check-schema-version.sh`)
- **Plugin packaging boundary.** Fixtures MUST remain outside `skills/` after SL1/R3 (fixtures outside skills) so `"skills": "./skills/"` stays a safe publish root. · **Maps to:** Gates (CI fixture job + plugin path check)
- **External stylesheet trust.** Chalk CDN pin + SRI in SL3/R6 (wireframe sri). · **Maps to:** Gates (agent inspect of `<link>` attributes)

## Open questions

### Q2 (promote path lands)

- **Question:** Design Consumer journey step 3 names **promote** among stages that resolve home-tree paths. SL2/R4 (multi tree path fixes) Lands only create-spec wireframe, audit, and Linear sync. Should phase 2 also add tech-specs / plan (promote) Lands for home-tree path wording, or is journey “promote” already covered by existing Convention lookup outside this rule?
- **Priority:** high
- **Blocks:** —
- **Owner:** —
- **Answer:** Journey “promote” is already covered by existing Convention lookup. Do not add tech-specs / plan (promote) Lands for home-tree path wording in this phase.
