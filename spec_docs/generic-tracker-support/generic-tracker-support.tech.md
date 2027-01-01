# Generic tracker support — technical spec

What users get is in the [design](./generic-tracker-support.design.md). This file says how the skill does it.

## Used by several parts

Only what a second part needs.

### Rules

#### R1 (tracker values)

**File:** `skills/spec/stages/tracker-sync.md` › Before writing

- **Work items** under Project conventions MUST name one tracker: `Linear`, `Azure DevOps`, or `None`. Any other value warns once and skips write-back.
- The tracker value picks the adapter file: `tracker-sync/adapter-linear.md` or `tracker-sync/adapter-azure-devops.md`. `None` picks neither.

#### R2 (neutral operations)

**File:** `skills/spec/stages/tracker-sync.md` › Operations (new section)

- Sync rules name seven operations and no tool call: fetch item, create item, update state, add comment, set parent, set blocker, apply tag. Design: G2 (neutral operations).
- An operation the tracker cannot do MUST warn once and skip. It MUST NOT invent a workaround.

## Part 1 (neutral sync rules)

The sync rules decide what to write and when. They speak in tracker terms and never name a tool call. The adapters own the calls.

Boundary: this part decides what to write, and it names no tool.

### Rules

#### R3 (operations, not calls)

**File:** `skills/spec/stages/tracker-sync.md` › Sync on request; `skills/spec/stages/tracker-sync/status.md` › The spec; `skills/spec/stages/tracker-sync/status.md` › A phase; `skills/spec/stages/tracker-sync/link-document.md` › Link-back; `skills/spec/stages/tracker-sync/tracker-phases.md` › Create

- Each sync step MUST name an operation from R2 (neutral operations). A step MUST NOT name a Linear or Azure DevOps tool call.

#### R4 (tracker wording)

**File:** `skills/spec/stages/tracker-sync.md` › opening table; `skills/spec/stages/tracker-sync/status.md`; `skills/spec/stages/tracker-sync/link-document.md`; `skills/spec/stages/tracker-sync/tracker-phases.md`

- Stage text uses "tracker" for the concept. "Linear" names only the Linear adapter and places that list Linear as one supported tracker. Design: G1 (tracker wording).

#### R5 (routing)

**File:** `skills/spec/SKILL.md` › What the user asked for (the "linear sync" row)

- The row MUST route `sync with tracker`, `sync to tracker`, and the existing Linear wordings to `tracker-sync.md`. Both forms reach the same stage.

#### R6 (stage file rename)

**File:** `skills/spec/stages/tracker-sync.md` (new, renamed from `linear-sync.md`); `skills/spec/stages/tracker-sync/` (new, renamed from `linear-sync/`)

- Both paths move in one change set. Every citation of the old paths updates in that change set. No redirect stub stays behind.

#### R7 (conventions gate)

**File:** `skills/spec/stages/tracker-sync.md` › Before writing

- **Before writing** reads **Work items** by tracker. The chosen adapter names the fields each operation needs. A missing field warns once and skips write-back.
- The skill MUST NOT invent a project, type, state, tag, or area. Design: G4 (tracker choice in conventions).

> **Must keep working:** Linear write-back, the repo-is-canonical rule, selective routine writes, the reference gate, and the archive gate work as they do today.

## Part 2 (tracker adapters)

One adapter per tracker. Each maps the seven operations to that tracker's calls and lists the fields it relies on. An adapter decides no sync rule.

Boundary: an adapter maps operations to calls and names its gaps. It never decides when to write.

### Rules

#### R8 (Linear adapter keeps behaviour)

**File:** `skills/spec/stages/tracker-sync/adapter-linear.md` (new) › Operation map

- Fetch → `get_issue`. Create item → `save_issue` create with `parentId` or `project`. Update state → `save_issue` `state`. Add comment → `save_comment`. Set parent → `parentId` or `project`. Set blocker → `blockedBy` on the dependent issue. Apply tag → `addLabels` / `removeLabels`.
- A Linear team sees no change except names. Design: G3 (tracker adapters).

#### R9 (Azure DevOps adapter)

**File:** `skills/spec/stages/tracker-sync/adapter-azure-devops.md` (new) › Operation map

- Fetch → `getWorkItemById`. Create item → `createWorkItem` with the conventions project and work item type. Update state → `updateWorkItemState`. Add comment → `addWorkItemComment`. Set parent → `createLink` with the parent link type. Apply tag → `updateWorkItem` tags field, from the conventions tag map.
- The parent link type name is confirmed in the Azure DevOps run. Design: G6 (proven on Azure DevOps).

#### R10 (unsupported operations)

**File:** `skills/spec/stages/tracker-sync/adapter-azure-devops.md` › Gaps (new)

- Azure DevOps has no link-removal tool. Set blocker MUST warn once and skip, and the gap is recorded. Design: D6 (blocker removal).
- The adapter MUST NOT add an add-only blocker or search for a raw-field removal path.

#### R11 (adapter field list)

**File:** `skills/spec/stages/tracker-sync/adapter-linear.md` › Fields (new); `skills/spec/stages/tracker-sync/adapter-azure-devops.md` › Fields (new)

- Each adapter lists the states, tags, and fields the skill relies on.
- Azure DevOps lists project, work item type for specs, work item type for phases, area path, state map, and tag map.

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Set blocker on Azure DevOps | Warn once; skip the step; record the gap | `adapter-azure-devops.md` › Gaps |
| Work items value not in R1 (tracker values) | Warn once; skip write-back | `tracker-sync.md` › Before writing |
| Conventions field missing | Warn once; skip write-back | `tracker-sync.md` › Before writing |

## Part 3 (conventions and interview)

Records the tracker choice and asks only the questions that tracker needs. Live lookups only offer choices. They never fill a setting the user did not give.

Boundary: this part asks and records settings, and it writes no tool call.

### Rules

#### R12 (tracker question)

**File:** `skills/spec/stages/fill-conventions.md` › 1. Look

- The proposal names `None`, `Linear`, or `Azure DevOps`, and the user can change it. The answer sets the **Work items** tracker value. Value rule: R1 (tracker values).

#### R13 (Azure DevOps questions)

**File:** `skills/spec/stages/fill-conventions.md` › 1. Look, a paragraph for Azure DevOps beside the one for Linear

- On Azure DevOps the one list of proposals also covers: project; work item type for specs; work item type for phases; area path; state map; tag map.
- The state map covers Progress and phase status, including `Removed`. The tag map covers the **Needs you** values, `yes` and `no`.

#### R14 (ask only what the tracker needs)

**File:** `skills/spec/stages/fill-conventions.md` › 2. Ask once

- `None` leaves out every tracker setting. `Linear` keeps the settings it has today. `Azure DevOps` shows only those in R13 (Azure DevOps questions).

#### R15 (write shape per tracker)

**File:** `skills/spec/templates/spec-docs-readme.md` › Work items; `skills/spec/stages/fill-conventions.md` › 3. Write

- Each tracker writes its own **Work items** block. The Linear block keeps today's field names.
- The Azure DevOps block names project, work item types, area path, state map, and tag map. Design: G4 (tracker choice in conventions).

## Part 4 (keys and schema hop)

Renames the frontmatter tracker keys, moves the folder format to version 5, and teaches validate the old keys. It owns the key names. The sync rules only use them.

Boundary: this part owns key names and the hop that renames them, and no sync rule.

### Data shapes

#### Root and epic tracker keys

**File:** `skills/spec/templates/root.md` › frontmatter (extend); `skills/spec/templates/epic.md` › frontmatter (extend)

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| `tracker_spec_id` | string | yes | id, `n/a`, or `pending`. Replaces `work_item` | user; tracker response |
| `tracker_spec_url` | string | yes | URL or `n/a`. Name unchanged | tracker response |
| `tracker_project` | string | epic only | id, `n/a`, or `pending`. Replaces `linear_project` | tracker response |
| `tracker_project_url` | string | epic only | URL or `n/a`. Replaces `linear_project_url` | tracker response |

### Rules

#### R16 (keys renamed everywhere)

**File:** `skills/spec/stages/tracker-sync.md` › What is stored where; `skills/spec/stages/epic.md` › Create an epic; `skills/spec/stages/small.md` › Finish; `skills/spec/old-folders.md` › Old and new names; `skills/spec/repo-and-bootstrap.md` › Work items; `skills/spec/templates/root.md` › frontmatter; `skills/spec/templates/epic.md` › frontmatter; `skills/spec/templates/small.md` › frontmatter; `skills/spec/stages/tracker-sync/status.md` › The spec; `skills/spec/stages/tracker-sync/link-document.md` › Link-back; `skills/spec/scripts/validate` › `check_quiet_design`

- Every frontmatter read and write uses the four keys in the table above. After the hop, no file writes `work_item`, `linear_project`, or `linear_project_url`.
- The epic project pair follows the same pattern as the spec pair. Design: D3 (key names).
- Retired `document_id` and `document_url` stay ignored. Nothing writes them.

#### R17 (step 4 to 5)

**File:** `skills/spec/UPDATE_CHANGES.md` › `## 4 → 5`, a new section; `skills/spec/SCHEMA_VERSION` (4 → 5)

- The hop block uses the five-section shape from `UPDATE_CHANGES.md`.
  - **Detect:** a root or epic still has `work_item`, `linear_project`, or `linear_project_url`.
  - **Change — specs:** rename each key to its table name and keep its value.
  - **Change — settings:** stamp the tree README `schema_version` to `5`. Change no other setting.
  - **Human stops:** —.
  - **Done when:** no active root or epic has an old key, and the tree stamp reads `5`.
- `SCHEMA_VERSION` MUST move to `5` in the same change set as the hop.

#### R18 (update stage runs the hop unchanged)

**File:** `skills/spec/stages/update.md` › steps 2 to 4 (no edit)

- `update.md` applies the new hop from the catalog. It MUST NOT gain key-specific logic.
- Archived folders stay untouched. `update.md` already refuses `archive/` paths.

#### R19 (validate reports old keys)

**File:** `skills/spec/scripts/validate` › `check_quiet_design` (forbidden keys renamed); `skills/spec/scripts/validate` › `check_tracker_keys` (new)

- `check_tracker_keys` MUST report each old key on an active root or epic as outdated. It MUST name the replacement key.
- A folder with only the new keys passes this check.
- `check_quiet_design` MUST forbid `tracker_spec_id` and `tracker_spec_url` on Design.

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Active folder still has `work_item` | Validate reports outdated; names `tracker_spec_id` | `validate` › `check_tracker_keys` |
| Folder renamed in part | Validate names the old key and the fix | `validate` › `check_tracker_keys` |

## Part 5 (names and peer skill)

Renames the peer entry and the product wording so the product says tracker. It removes the Linear command name with no alias.

Boundary: this part renames the entry point and product wording, and it changes no rule.

### Rules

#### R20 (peer skill renamed)

**File:** `skills/spec-tracker-sync/SKILL.md` (new, renamed from `skills/spec-linear-sync/SKILL.md`) › frontmatter `name`

- The peer folder and `name` become `spec-tracker-sync`. The body points at `../spec/stages/tracker-sync.md`. It copies no stage, template, or validate script.
- `scripts/update-user-spec-skill.sh` needs no edit. It discovers `skills/spec-*/` peers by glob.

#### R21 (no Linear command alias)

**File:** `skills/spec-linear-sync/` (removed)

- The `/spec-linear-sync` command is removed with no alias. Design: D4 (old command alias). The removal and the R20 (peer skill renamed) rename land in one change set.

#### R22 (product wording)

**File:** `README.md` › wording that names Linear as the concept; `skills/spec/templates/spec-docs-readme.md` › Work items text

- README and the spec-docs README template use "tracker" for the concept. "Linear" names Linear only as one supported tracker. Design: G1 (tracker wording).

### Interfaces

#### /spec-tracker-sync

- **Kind:** command · **File:** `skills/spec-tracker-sync/SKILL.md` › frontmatter `name`
- **Command or route:** `/spec-tracker-sync`
- **Flags:** n/a
- **Environment:** n/a
- **Parameters:** folder slug or `@` path, as `/spec` takes them
- **Exit or status:** n/a
- **Format markers:** n/a
- **Payload:** n/a
- **Side effects:** none. `/spec-linear-sync` is removed.

## Risks across parts

- **Schema contract.** Part 4 (keys and schema hop) and Part 5 (names and peer skill) change `skills/spec/templates/`, a contract path. The `4 → 5` step and `SCHEMA_VERSION` 5 land in the same change set, and `./scripts/check-schema-version.sh` MUST pass. · **Needs you:** no. The version check runs in the plan's checks
- **Linear behaviour.** Part 1 (neutral sync rules) and Part 2 (tracker adapters) keep Linear write-back, selective writes, and one-way sync. Fixture validation and a diff review of `adapter-linear.md` show it. · **Needs you:** no. The agent reviews the diff
- **Secrets.** No secret value enters a tracker write. Name the secret, never its value. · **Needs you:** no
- **Azure DevOps run.** A manual, person-approved run on `EnityDev` covers create-from, link-back, phase create, and status mirror. Blockers are a recorded gap. It does not run in CI. Design: D5 (test project). · **Needs you:** yes, ask me before: the run; after: look at the results in Azure DevOps
