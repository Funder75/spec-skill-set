# Generic tracker support — technical

Technical surface for **generic-tracker-support**. [generic-tracker-support.design.md](./generic-tracker-support.design.md) owns scope, non-goals, glossary, journeys, and decisions. Cite them in full form (`see D3 (key names)`). Do not restate them here.

## Shared

Only items a second slice depends on.

### Rules

#### Shared/R1 (tracker values)

**Lands in:** `skills/spec/stages/tracker-sync.md` › Preconditions

- **Work items** under Project conventions MUST name one tracker: `Linear`, `Azure DevOps`, or `None`. Any other value warns once and skips write-back.
- The tracker value picks the adapter file: `tracker-sync/adapter-linear.md` or `tracker-sync/adapter-azure-devops.md`. `None` picks neither.

#### Shared/R2 (neutral operations)

**Lands in:** `skills/spec/stages/tracker-sync.md` › Operations (new section)

- Sync rules name seven operations and no tool call: fetch item, create item, update state, add comment, set parent, set blocker, apply tag. Design: `see G2 (neutral operations)`.
- An operation the tracker cannot do MUST warn once and skip. It MUST NOT invent a workaround.

## SL1 (neutral sync rules)

The sync rules decide what to write and when. They speak in tracker terms and never name a tool call. The adapters own the calls.

Boundary: this slice decides what to write, and it names no tool.

### Rules

#### SL1/R1 (operations, not calls)

**Lands in:** `skills/spec/stages/tracker-sync.md` › Steps; `skills/spec/stages/tracker-sync/status.md` › Progress → Tracker Spec; `skills/spec/stages/tracker-sync/status.md` › Phase status → Tracker Phase; `skills/spec/stages/tracker-sync/link-document.md` › Link-back; `skills/spec/stages/tracker-sync/tracker-phases.md` › Create

- Each sync step MUST name an operation from Shared/R2 (neutral operations). A step MUST NOT name a Linear or Azure DevOps tool call.

#### SL1/R2 (tracker wording)

**Lands in:** `skills/spec/stages/tracker-sync.md` › Hooks; `skills/spec/stages/tracker-sync/status.md`; `skills/spec/stages/tracker-sync/link-document.md`; `skills/spec/stages/tracker-sync/tracker-phases.md`

- Stage text uses "tracker" for the concept. "Linear" names only the Linear adapter and places that list Linear as one supported tracker. Design: `see G1 (tracker wording)`.

#### SL1/R3 (routing)

**Lands in:** `skills/spec/SKILL.md` › Infer, otherwise ask (the explicit linear-sync row)

- The row MUST route `sync with tracker`, `sync to tracker`, and the existing Linear wordings to `tracker-sync.md`. Both forms reach the same stage.

#### SL1/R4 (stage file rename)

**Lands in:** `skills/spec/stages/tracker-sync.md` (renamed from `linear-sync.md`); `skills/spec/stages/tracker-sync/` (renamed from `linear-sync/`)

- Both paths move in one change set. Every citation of the old paths updates in that change set. No redirect stub stays behind.

#### SL1/R5 (conventions gate)

**Lands in:** `skills/spec/stages/tracker-sync.md` › Preconditions

- Preconditions read **Work items** by tracker. The chosen adapter names the fields each operation needs. A missing field warns once and skips write-back.
- The skill MUST NOT invent a project, type, state, tag, or area. Design: `see G4 (tracker choice in conventions)`.

> **Agent — Preserve:** Linear write-back, the repo-is-canonical rule, selective routine writes, the reference gate, and the archive gate work as they do today.

## SL2 (tracker adapters)

One adapter per tracker. Each maps the seven operations to that tracker's calls and lists the fields it relies on. An adapter decides no sync rule.

Boundary: an adapter maps operations to calls and names its gaps. It never decides when to write.

### Rules

#### SL2/R1 (Linear adapter keeps behaviour)

**Lands in:** `skills/spec/stages/tracker-sync/adapter-linear.md` (new) › Operation map

- Fetch → `get_issue`. Create item → `save_issue` create with `parentId` or `project`. Update state → `save_issue` `state`. Add comment → `save_comment`. Set parent → `parentId` or `project`. Set blocker → `blockedBy` on the dependent issue. Apply tag → `addLabels` / `removeLabels`.
- A Linear team sees no change except names. Design: `see G3 (tracker adapters)`.

#### SL2/R2 (Azure DevOps adapter)

**Lands in:** `skills/spec/stages/tracker-sync/adapter-azure-devops.md` (new) › Operation map

- Fetch → `getWorkItemById`. Create item → `createWorkItem` with the conventions project and work item type. Update state → `updateWorkItemState`. Add comment → `addWorkItemComment`. Set parent → `createLink` with the parent link type. Apply tag → `updateWorkItem` tags field, from the conventions tag map.
- The parent link type name is confirmed in the Azure DevOps run. Design: `see G6 (proven on Azure DevOps)`.

#### SL2/R3 (unsupported operations)

**Lands in:** `skills/spec/stages/tracker-sync/adapter-azure-devops.md` › Gaps (new)

- Azure DevOps has no link-removal tool. Set blocker MUST warn once and skip, and the gap is recorded. Design: `see D6 (blocker removal)`.
- The adapter MUST NOT add an add-only blocker or search for a raw-field removal path.

#### SL2/R4 (adapter field list)

**Lands in:** `skills/spec/stages/tracker-sync/adapter-linear.md` › Fields (new); `skills/spec/stages/tracker-sync/adapter-azure-devops.md` › Fields (new)

- Each adapter lists the states, tags, and fields the skill relies on.
- Azure DevOps lists project, work item type for specs, work item type for phases, area path, state map, and tag map.

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Set blocker on Azure DevOps | Warn once; skip the step; record the gap | `adapter-azure-devops.md` › Gaps |
| Work items value not in Shared/R1 | Warn once; skip write-back | `tracker-sync.md` › Preconditions |
| Conventions field missing | Warn once; skip write-back | `tracker-sync.md` › Preconditions |

## SL3 (conventions and interview)

Records the tracker choice and asks only the questions that tracker needs. Live lookups only offer choices. They never fill a setting the user did not give.

Boundary: this slice asks and records settings, and it writes no tool call.

### Rules

#### SL3/R1 (tracker question)

**Lands in:** `skills/spec/stages/fill-conventions.md` › Q1 — Tracker

- Q1 offers `None`, `Linear`, and `Azure DevOps`. The answer sets the **Work items** tracker value. Value rule: `Shared/R1 (tracker values)`.

#### SL3/R2 (Azure DevOps questions)

**Lands in:** `skills/spec/stages/fill-conventions.md` › Azure DevOps questions (new section)

- On Azure DevOps the interview asks for: project; work item type for specs; work item type for phases; area path; state map; tag map.
- The state map covers Progress and phase status, including `Removed`. The tag map covers the Close values.

#### SL3/R3 (ask only what the tracker needs)

**Lands in:** `skills/spec/stages/fill-conventions.md` › Interview order

- `None` skips every tracker question. `Linear` keeps Q2–Q8. `Azure DevOps` asks only `SL3/R2 (Azure DevOps questions)`.

#### SL3/R4 (write shape per tracker)

**Lands in:** `skills/spec/stages/fill-conventions.md` › Linear Work items write shape; `skills/spec/stages/fill-conventions.md` › Azure DevOps Work items write shape (new)

- Each tracker writes its own **Work items** block. The Linear block keeps today's field names.
- The Azure DevOps block names project, work item types, area path, state map, and tag map. Design: `see G4 (tracker choice in conventions)`.

## SL4 (keys and schema hop)

Renames the frontmatter tracker keys, moves the folder contract to schema 4, and teaches validate the old keys. It owns the key names. The sync rules only use them.

Boundary: this slice owns key names and the hop that renames them, and no sync rule.

### Data shapes

#### Root and epic tracker keys

**Lands in:** `skills/spec/templates/root.md` › frontmatter (extend); `skills/spec/templates/epic.md` › frontmatter (extend)

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| `tracker_spec_id` | string | yes | id, `n/a`, or `pending`. Replaces `work_item` | user; tracker response |
| `tracker_spec_url` | string | yes | URL or `n/a`. Name unchanged | tracker response |
| `tracker_project` | string | epic only | id, `n/a`, or `pending`. Replaces `linear_project` | tracker response |
| `tracker_project_url` | string | epic only | URL or `n/a`. Replaces `linear_project_url` | tracker response |

### Rules

#### SL4/R1 (keys renamed everywhere)

**Lands in:** `skills/spec/stages/tracker-sync.md` › Store; `skills/spec/stages/create-spec.md` › Child pointer; `skills/spec/stages/plan.md` › Tracker Phases after promote write or edit; `skills/spec/stages/implement.md` › Tracker Phase fallback create; `skills/spec/stages/tech-specs.md` › Update root; `skills/spec/SKILL.md` › Infer, otherwise ask; `skills/spec/repo-and-bootstrap.md` › Work items; `skills/spec/templates/root.md` › frontmatter; `skills/spec/templates/epic.md` › frontmatter; `skills/spec/stages/tracker-sync/tracker-phases.md` › Guards; `skills/spec/stages/tracker-sync/status.md` › Guards; `skills/spec/stages/tracker-sync/link-document.md` › Link-back; `skills/spec/scripts/validate` › `check_quiet_design`

- Every frontmatter read and write uses the four keys in the table above. After the hop, no file writes `work_item`, `linear_project`, or `linear_project_url`.
- The epic project pair follows the same pattern as the spec pair. Design: `see D3 (key names)`.
- Retired `document_id` and `document_url` stay ignored. Nothing writes them.

#### SL4/R2 (hop 3 to 4)

**Lands in:** `skills/spec/UPDATE_CHANGES.md` › `## 3 → 4` (new); `skills/spec/SCHEMA_VERSION` (3 → 4)

- The hop block uses the five-section shape from `UPDATE_CHANGES.md`.
  - **Detect:** a root or epic still has `work_item`, `linear_project`, or `linear_project_url`.
  - **Change — specs:** rename each key to its table name and keep its value.
  - **Change — settings:** stamp the tree README `schema_version` to `4`. Change no other setting.
  - **Human stops:** —.
  - **Done when:** no active root or epic has an old key, and the tree stamp reads `4`.
- `SCHEMA_VERSION` MUST move to `4` in the same change set as the hop.

#### SL4/R3 (update stage runs the hop unchanged)

**Lands in:** `skills/spec/stages/update.md` › Pending hops (no edit)

- `update.md` applies the new hop from the catalog. It MUST NOT gain key-specific logic.
- Archived folders stay untouched. `update.md` already refuses `archive/` paths.

#### SL4/R4 (validate reports old keys)

**Lands in:** `skills/spec/scripts/validate` › `check_quiet_design` (forbidden keys renamed); `skills/spec/scripts/validate` › `check_tracker_keys` (new)

- `check_tracker_keys` MUST report each old key on an active root or epic as outdated. It MUST name the replacement key.
- A folder with only the new keys passes this check.
- `check_quiet_design` MUST forbid `tracker_spec_id` and `tracker_spec_url` on Design.

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Active folder still has `work_item` | Validate reports outdated; names `tracker_spec_id` | `validate` › `check_tracker_keys` |
| Folder renamed in part | Validate names the old key and the fix | `validate` › `check_tracker_keys` |

## SL5 (names and peer skill)

Renames the peer entry and the product wording so the product says tracker. It removes the Linear command name with no alias.

Boundary: this slice renames the entry point and product wording, and it changes no rule.

### Rules

#### SL5/R1 (peer skill renamed)

**Lands in:** `skills/spec-tracker-sync/SKILL.md` (renamed from `skills/spec-linear-sync/SKILL.md`) › frontmatter `name`

- The peer folder and `name` become `spec-tracker-sync`. The body points at `../spec/stages/tracker-sync.md`. It copies no stage, template, or validate script.
- `scripts/update-user-spec-skill.sh` needs no edit. It discovers `skills/spec-*/` peers by glob.

#### SL5/R2 (no Linear command alias)

**Lands in:** `skills/spec-linear-sync/` (removed)

- The `/spec-linear-sync` command is removed with no alias. Design: `see D4 (old command alias)`. The removal and the SL5/R1 rename land in one change set.

#### SL5/R3 (product wording)

**Lands in:** `README.md` › wording that names Linear as the concept; `skills/spec/templates/spec-docs-readme.md` › Work items text

- README and the spec-docs README template use "tracker" for the concept. "Linear" names Linear only as one supported tracker. Design: `see G1 (tracker wording)`.

### Interfaces

#### /spec-tracker-sync

- **Kind:** command · **Lands in:** `skills/spec-tracker-sync/SKILL.md` › frontmatter `name`
- **Command or route:** `/spec-tracker-sync`
- **Flags:** n/a
- **Environment:** n/a
- **Parameters:** folder slug or `@` path, as `/spec` takes them
- **Exit or status:** n/a
- **Format markers:** n/a
- **Payload:** n/a
- **Side effects:** none. `/spec-linear-sync` is removed.

## Cross-cutting boundaries and rollout

- **Schema contract.** SL4 and SL5 change `skills/spec/templates/`, a contract path. The `3 → 4` hop and `SCHEMA_VERSION` 4 land in the same change set, and `./scripts/check-schema-version.sh` MUST pass. · **Maps to:** Gates (automated)
- **Linear behaviour.** SL1 and SL2 keep Linear write-back, selective writes, and one-way sync. Fixture validation and a diff review of `adapter-linear.md` show it. · **Maps to:** Gates (agent)
- **Secrets.** No secret value enters a tracker write. Name the secret, never its value. · **Maps to:** Pre-flight
- **Azure DevOps run.** A manual, person-approved run on `EnityDev` covers create-from, link-back, phase create, and status mirror. Blockers are a recorded gap. It does not run in CI. Design: `see D5 (test project)`. · **Maps to:** human Close; Pre-flight Ask-before
