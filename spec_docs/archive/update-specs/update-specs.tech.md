# Update specs — technical

Technical surface for **update-specs**. [update-specs.design.md](./update-specs.design.md) owns scope, non-goals, journeys, and decisions; cite them in full form (`see D4 (product vs maintainer)`). Do not restate those Design-owned facts here.

This skill change versions the emitted schema, ships a hop catalog, adds `/spec update` for active work and settings, and adds this-repo maintainer gates. It lands in skill prose, templates, scripts, and repo CI — not application runtime.

## Shared

Items every slice depends on: schema integer meaning, stamp read rules, and active vs archive targets.

### Rules

#### Shared/R1 (integer schema)

**Lands in:** `skills/spec/SCHEMA_VERSION` — new; `skills/spec/UPDATE_CHANGES.md` — new

- The skill’s current schema MUST be a single positive integer in `SCHEMA_VERSION` (plain text, one line, no quotes).
- Schema **1** MUST mean this branch’s emitted model (see G1 (schema stamp)).
- A breaking change that alters emitted shape or project-settings shape MUST bump that integer by exactly one in the same change set as its hop block (see G2 (changes catalog)).
- Non-breaking guidance tweaks MUST NOT bump the integer and MUST NOT add a hop block.

#### Shared/R2 (stamp read)

**Lands in:** feature/bugfix `<slug>.md` frontmatter; tree `README.md` › Project conventions

- An active feature or bugfix root stamp is frontmatter `schema_version` (integer).
- A project-settings stamp is a `schema_version: <n>` line under that tree’s **Project conventions** (see D5 (settings stamp)).
- When an otherwise current-shaped active root has no `schema_version` key, readers MUST treat it as baseline **1** (or stamp **1** on first update) — not as pre-model (see G1 (schema stamp)).
- Epics have no progressive root and MUST NOT carry a folder schema stamp.

#### Shared/R3 (active targets only)

**Lands in:** `skills/spec/stages/update.md` — new; update routing in `skills/spec/SKILL.md`

- Update and stamp writes MUST target active folders under a tree’s `…/spec_docs/<slug>/` and that tree’s project-settings stamp only (see D3 (active and settings)).
- Update MUST NEVER walk or rewrite `archive/`.
- Pre-model active folders are out of update scope: report them and do not invent a bridge (see D2 (post-branch only)).
- Update MUST treat a folder as pre-model when it lacks a progressive root or quiet-Design markers (see D9 (pre-model detect); G1 (schema stamp)). Missing `schema_version` alone on an otherwise current-shaped root is baseline **1**, not pre-model (Shared/R2 (stamp read)).

### Data shapes

### SchemaVersion

**Lands in:** `skills/spec/SCHEMA_VERSION` — new

Single positive integer. Source of truth for the skill’s current schema.

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| value | positive integer | yes | matches last hop end, or `1` with empty hops | maintainer |

### FolderStamp

**Lands in:** `<slug>.md` frontmatter `schema_version` — extend the skill’s root frontmatter key list

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| schema_version | positive integer | yes on new create after ship | ≥ 1 | create / update |

### SettingsStamp

**Lands in:** tree `README.md` › Project conventions — extend template + live READMEs

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| schema_version | positive integer | yes after first settings hop | ≥ 1 | update / maintainer |

## SL1 (schema stamp)

Owns create-time and settings stamp writes. Leaves hop catalog text and the update apply loop to other slices.

Create stamps new feature and bugfix roots. Settings stamps live on the tree README. Pre-model folders are reported, not rewritten.

### Rules

#### SL1/R1 (create stamps current)

**Lands in:** `skills/spec/templates/root.md`; `skills/spec/stages/create-spec.md` › write root; `skills/spec/SKILL.md` › root frontmatter keys

- Every new feature or bugfix root MUST set frontmatter `schema_version` to the integer in `skills/spec/SCHEMA_VERSION` at create (see G1 (schema stamp)).
- Create MUST NOT stamp epics.
- The skill’s root frontmatter key list MUST list `schema_version` with the other durable keys.
- Validate fixtures used as current-shaped examples SHOULD gain a stamp when touched for this feature.

> **Agent — Preserve:** Existing frontmatter keys (`kind`, `epic`, `depends_on`, tracker FKs, `progress`, `tech`) stay. Do not invent `phase_status`.

#### SL1/R2 (settings line home)

**Lands in:** `skills/spec/templates/spec-docs-readme.md` › Project conventions; live tree `README.md` files when settings hops run

- The settings stamp MUST be a plain `schema_version: <n>` line under **Project conventions**, not YAML frontmatter on the README (see D5 (settings stamp)).
- The tree README template MUST document that line so bootstrap copies include the home.
- Ordinary create, promote, implement, and archive MUST NOT silently migrate stamps or folder shape (forward-only; see Constraints on Design).

#### SL1/R3 (missing means one)

**Lands in:** `skills/spec/stages/update.md` — new; optional validate awareness in `skills/spec/scripts/validate`

- On a current-shaped active root with no `schema_version`, update MUST treat the folder as at baseline **1** and MAY write `schema_version: 1` when applying the first hop or when restamping after a no-op hop list that still needs a stamp (see G1 (schema stamp)).
- Update MUST NOT treat missing stamp alone as a pre-model bridge signal (see D9 (pre-model detect)).

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Pre-model active folder | report; skip rewrite | `stages/update.md` |
| Epic named as stamp target | reject / ignore stamp | create / update |
| Archive path in target set | reject path; never write | `stages/update.md` |

## SL2 (changes catalog)

Owns the shipped hop log and integer pointer. Leaves apply mechanics and this-repo CI to other slices.

Maintainers append `N → N+1` blocks when they bump. Consumers read the same files to list pending hops.

### Rules

#### SL2/R1 (catalog files)

**Lands in:** `skills/spec/SCHEMA_VERSION` — new; `skills/spec/UPDATE_CHANGES.md` — new

- The skill MUST ship both files under `skills/spec/` (see D6 (catalog path)).
- `UPDATE_CHANGES.md` MUST hold ordered hop blocks from `1 → 2` onward (empty body after intro is valid while current is **1**).
- Each breaking bump MUST append the next `N → N+1` block in the same change set that writes `N+1` into `SCHEMA_VERSION`.

#### SL2/R2 (hop block shape)

**Lands in:** `skills/spec/UPDATE_CHANGES.md` — new

Each hop block MUST include:

- **Detect.** What on an active folder or settings marks this hop as still needed.
- **Change — specs.** What to change on active feature/bugfix folders.
- **Change — settings.** What to change on project settings (or `—` when none).
- **Human stops.** Confirm or manual steps before continue (or `—`).
- **Done when.** How to know the hop finished for a target.

Hop prose MUST be specific enough for `/spec update` to apply without inventing steps.

#### SL2/R3 (pending hops)

**Lands in:** `skills/spec/stages/update.md` — new

- Pending hops for a target are catalog blocks whose start integer is ≥ the target’s effective stamp and whose end integer is ≤ the skill’s `SCHEMA_VERSION`.
- Update MUST apply pending hops in ascending order, one integer at a time.
- Update MUST NOT skip a hop in the middle of the chain.

### Data shapes

### HopBlock

**Lands in:** `skills/spec/UPDATE_CHANGES.md` — new

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| from | positive integer | yes | equals previous `to`, or `1` for first | maintainer |
| to | positive integer | yes | `from + 1` | maintainer |
| detect | prose | yes | observable on folder or settings | maintainer |
| change_specs | prose | yes | active folders only | maintainer |
| change_settings | prose | yes | settings or `—` | maintainer |
| human_stops | prose | yes | steps or `—` | maintainer |
| done_when | prose | yes | verifiable | maintainer |

```md
## 1 → 2

### Detect
…

### Change — specs
…

### Change — settings
…

### Human stops
—

### Done when
…
```

## SL3 (update action)

Owns the explicit update stage and routing. Leaves catalog authorship and maintainer CI to other slices.

Authors ask to update one slug or active folders plus settings in a tree. The stage lists hops, confirms, applies, restamps, and validates.

### Rules

#### SL3/R1 (route update)

**Lands in:** `skills/spec/SKILL.md` › Infer, otherwise ask; Help; Stage detection as needed; `skills/spec/stages/update.md` — new

- An explicit update ask (`/spec update`, `update specs`, and clear equivalents) MUST open `stages/update.md`.
- Update MUST NOT run as a silent side effect of create, promote, implement, or archive.
- Help and next-stage copy MAY name update when schema stamps exist; they MUST NOT put maintainer CI process in the consumer skill body (see D4 (product vs maintainer)).

#### SL3/R2 (confirm then apply)

**Lands in:** `skills/spec/stages/update.md` — new

- Update MUST read each target’s effective stamp, list pending hops from the catalog, and wait for confirm before writing (Fixed-choice asks when available; lettered chat otherwise).
- Without confirm, update MUST stop with no writes.
- On confirm, update MUST apply hops in order, restamp each touched target to the skill’s current `SCHEMA_VERSION`, and run `/bin/sh skills/spec/scripts/validate` on each touched active folder (see G3 (update action); Verify tiers).
- Settings-only hops MAY restamp the README line without validating a folder.

#### SL3/R3 (target selection)

**Lands in:** `skills/spec/stages/update.md` — new

- Supported scopes: one active slug; or all active folders in a named tree plus that tree’s settings stamp.
- When more than one tree exists and the author gives only a bare slug that collides, ask which full path before continuing (R3 (path identity)).
- Named archive paths MUST be refused.

### Flows or states

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| Idle | `/spec update` | Targets resolved | List pending | No writes yet |
| List pending | Author confirms | Hops remain | Apply hop N | Write targets for hop |
| Apply hop | Hop has human stop | Stop text not `—` | Wait | Ask; then resume or abort |
| Apply hop | Hop done | More hops | Next hop | Continue chain |
| Apply hop | Chain done | — | Restamp + validate | Stamp = SCHEMA_VERSION |
| List pending | Author refuses | — | Stop | No writes |
| Resolve targets | Pre-model folder | — | Report skip | No rewrite |
| Resolve targets | Archive path | — | Reject | No writes |

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| No confirm | reject writes | `stages/update.md` |
| Mid-chain hop missing in catalog | reject; stop | `stages/update.md` |
| Validate fails after apply | report fail; leave stamps as written; do not invent fix | `stages/update.md` + `scripts/validate` |
| Skill SCHEMA_VERSION unreadable | reject update | `stages/update.md` |

### Interfaces

### SpecUpdate

- **Kind:** command · **Lands in:** `skills/spec/stages/update.md` › entry
- **Payload:** tree path and/or slug list; confirm flag after pending list
- **Side effects:** ordered hop writes; restamp; validate touched active folders

## SL4 (maintainer tooling)

Owns this-repo check script, CI, PR/CONTRIBUTING copy, and agent reminders. Leaves shipped catalog files and consumer update to other slices.

Product hops ship with the skill. Merge discipline stays in this repository only (see D4 (product vs maintainer)).

### Rules

#### SL4/R1 (version rule)

**Lands in:** `scripts/check-schema-version.sh` — new; `.github/workflows/schema-version.yml` — new

- On pull requests to `main`, when branch `SCHEMA_VERSION` equals `main`, the version rule passes (see D1 (equal ok)).
- When it differs from `main`, it MUST be exactly `main + 1`. Jumps and downgrades MUST fail the check (see G4 (maintainer gate)).
- The check script MUST compare this repo’s `skills/spec/SCHEMA_VERSION` to `main`’s copy.

#### SL4/R2 (hop or acknowledge)

**Lands in:** `scripts/check-schema-version.sh` — new; `.github/PULL_REQUEST_TEMPLATE.md`; `CONTRIBUTING.md`

- When contract paths change on the PR (see D7 (contract paths)), the check MUST require either a new catalog hop (and matching bump when the hop advances the integer) **or** an explicit no-bump acknowledgment via a checked box in the PR template (see D8 (no-bump form)).
- Contract paths for that check are: `skills/spec/templates/` (seed files including `root.md`, `design.md`, `tech.md`, and related seeds) and the emitted role map in `skills/spec/SKILL.md` — not the rest of `skills/spec/` (see D7 (contract paths)).
- PR template and CONTRIBUTING MUST name the same equal-ok / `main + 1` rule and the hop-or-acknowledge duty (see G4 (maintainer gate)). The PR template MUST include the no-bump checkbox the check accepts.

#### SL4/R3 (agent reminder local)

**Lands in:** `.cursor/rules/schema-version.mdc` — new (or equivalent project rule); `spec_docs/README.md` › Verify tiers / Other commands

- A project rule in this repo MUST tell agents editing contract paths to run the check script and update the catalog when needed (see G5 (agent reminder)).
- Verify / Other commands pointers in this repo’s `spec_docs/README.md` MUST name the check script for maintainers.
- That reminder MUST NOT be copied into the shipped consumer skill body as end-user process (see D4 (product vs maintainer)).

### Interfaces

### CheckSchemaVersion

- **Kind:** command · **Lands in:** `scripts/check-schema-version.sh` › main
- **Payload:** git base ref defaulting to `origin/main` or `main`
- **Side effects:** exit non-zero on jump, downgrade, or missing hop/ack when contract paths changed

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Branch version < main | fail | `scripts/check-schema-version.sh` |
| Branch version > main + 1 | fail | `scripts/check-schema-version.sh` |
| Contract paths changed, no hop, no ack | fail | `scripts/check-schema-version.sh` |
| SCHEMA_VERSION missing on branch or main | fail | `scripts/check-schema-version.sh` |

## Cross-cutting boundaries and rollout

- **Product vs maintainer packaging.** Catalog + stamps ship under `skills/spec/`. Check script, workflow, PR/CONTRIBUTING, and project rule stay this repo · **Maps to:** Pre-flight / human Close
- **Forward-only stages.** Create, promote, implement, and archive must not silently migrate · **Maps to:** Gates on those stages; update is the only migrate path
- **Install script unchanged.** Refreshing installed plugin or user skill copies stays out of scope · **Maps to:** human Close
- **No archive rewrite.** Update and check must not treat `spec_docs/archive/` as migration targets · **Maps to:** Gates / human Close
