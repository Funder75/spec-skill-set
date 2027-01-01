# Generic tracker support

## Proposal

- **What:** The spec workflow syncs with any supported tracker through one neutral tracker layer, not Linear alone. Linear and Azure DevOps ship first.
- **Why:** Teams use different trackers, and today the text mixes "Linear" and "tracker". A second real tracker proves the layer is not Linear in disguise.

Today the sync rules are written as Linear calls: create an issue, set a parent, add a blocker, map a state. A team on Azure DevOps cannot use them. After this spec, the rules describe what to do in tracker terms. A short adapter per tracker says how.

Tracker work still follows today's rules. The repo stays canonical, writes are one way from repo to tracker, and a missing field means warn once and skip.

## Out of scope

- Adapters for trackers other than Linear and Azure DevOps, such as Jira or GitHub Issues (later).
- Migrating folders under `spec_docs/archive/` to the new key names.
- Cloud kickoff and `@Cursor` assign wording, and the wider agent-agnostic host work (later; separate todo).
- Renaming epic ids from `S*` to `Spec*` (later; separate todo).
- Automated live writes to Azure DevOps in CI. Real-tracker testing stays a manual, person-approved run.
- Pulling tracker text back into repo docs. The repo stays canonical and sync stays one way.

## Goals and acceptance criteria

### G1 (tracker wording) — The skill says "tracker", not "Linear"

- Skill text, stage files, peer skills, and the README use "tracker" for the concept.
- "Linear" appears only inside the Linear adapter and in places that name Linear as one supported tracker.
- The `linear-sync` stage files and the `/spec-linear-sync` peer skill are renamed to `tracker-sync`.
- Asking to "sync with Linear" or "sync to the tracker" still reaches the same stage.

### G2 (neutral operations) — Sync rules describe operations, not tool calls

- The sync rules name a fixed list of operations: fetch an item, create an item, update state, add a comment, set a parent, set a blocker, and apply a tag.
- No rule outside an adapter names a Linear or Azure DevOps tool call.
- Each existing rule keeps its behaviour. Selective writes, the reference gate, pending-marker repair, and the archive gate work as they do today.

### G3 (tracker adapters) — One adapter per tracker

- Linear and Azure DevOps each have one adapter that maps every operation to that tracker's calls.
- Each adapter lists the tracker's states, tags, and fields the skill relies on.
- Each adapter states which operations the tracker cannot do and what the skill does instead. The skill warns once and skips. It never invents a workaround.
- The Linear adapter keeps today's behaviour. A Linear team sees no change except names.

### G4 (tracker choice in conventions) — Project conventions pick the tracker

- **Work items** in Project conventions names the tracker: Linear, Azure DevOps, or none.
- The fill-conventions interview asks only the questions that tracker needs.
- For Azure DevOps, that means project, work item types for specs and phases, area path, a state map, and a tag map.
- A missing field still means warn once and skip write-back. The skill never invents a project, type, or map.

### G5 (tracker field names) — Frontmatter keys are clearly tracker fields

- Tracker keys on the root and the epic file have names that read as tracker fields, using `tracker_spec_id` and `tracker_spec_url` (plus matching epic project keys). See D3 (key names).
- The schema version goes up. A schema hop in the update stage renames the keys in active folders.
- After the hop, validate passes on a renamed folder and reports the old keys as outdated.
- Archived folders are not touched.

### G6 (proven on Azure DevOps) — One real run on a second tracker

- A manual, person-approved run on the `EnityDev` Azure DevOps project covers create from a work item id, link-back, phase create, and status mirror. Blockers are skipped on Azure DevOps and recorded as a known gap. See D5 (test project) and D6 (blocker removal).
- Each step records pass or fail in the result of that phase.
- Nothing is written to Azure DevOps without the person approving that run.

## User journeys

### Azure DevOps team sets up

Starting point: A team tracks work in Azure DevOps and wants specs linked to it.

1. They open Project conventions and choose Azure DevOps as the tracker.
2. The interview asks for project, work item types, area path, and the state and tag maps.
3. They create a spec from a work item id.
4. The skill reads the item, writes the tracker fields on the root, and links back.

End state: The spec folder is linked to an Azure DevOps work item, and later promote and implement steps mirror status there.

Goes wrong when:

- A convention field is empty. The skill warns once and skips write-back (G4 (tracker choice in conventions)).
- Azure DevOps cannot do an operation, such as a blocker link. The skill warns once and skips that step (G3 (tracker adapters)).

Delivers: G2 (neutral operations), G3 (tracker adapters), G4 (tracker choice in conventions)

### Existing Linear team updates

Starting point: A team already syncs to Linear and installs the new skill version.

1. They run `/spec update`.
2. The skill lists the key rename hop and asks for confirmation.
3. After confirmation, active folders get the new key names and the new schema version.
4. Sync keeps working as before.

End state: Active folders use the new key names, and Linear sync behaves as it did.

Goes wrong when:

- A folder is partly renamed. Validate names the old key and the fix (G5 (tracker field names)).

Delivers: G1 (tracker wording), G3 (tracker adapters), G5 (tracker field names)

### Manual run on Azure DevOps

Starting point: A maintainer wants evidence that the layer works on a second tracker.

1. They approve the run against `EnityDev`.
2. The run exercises create-from, link-back, a phase, and a status change; blockers are skipped as a known gap.
3. Each result is recorded.

End state: The results show which operations passed on Azure DevOps and which are known gaps.

Delivers: G6 (proven on Azure DevOps)

## Constraints

- **Preserve:** Linear behaviour, the repo-is-canonical rule, selective routine writes, and one-way sync.
- **Security:** No secret values in any tracker write. Name a secret, never its value.

## Concerns

- **Schema hop reaches every active folder.** The key rename changes the folder contract. If the hop or validate lags, active folders fail validate. If left: teams see validate errors on upgrade.
- **Azure DevOps lacks blocker link removal.** The visible tool list has no way to remove a link, so blockers are skipped on Azure DevOps and recorded as a known gap. See D6 (blocker removal).

## Decisions

### D1 (adapter approach) — Neutral operations plus one adapter per tracker

- **Date:** 2026-12-18 · **Area:** structure
- **Why:** A new tracker later means one new adapter file. The shared rules stay unchanged.
- **Rejected:** Rename and add a translation table (rules stay Linear-shaped). Map every operation in Project conventions (long setup, no tracker-specific guidance).

### D2 (scope includes keys) — The frontmatter key rename is in this spec

- **Date:** 2026-12-18 · **Area:** scope
- **Why:** The key names are part of the same "it must say tracker" goal. Splitting them would rename the folder contract twice.

### D3 (key names) — Use `tracker_spec_id` and `tracker_spec_url`

- **Date:** 2026-12-18 · **Area:** schema
- **Why:** Matches the spec and phase terms the skill already uses.
- **Rejected:** `tracker_item` / `tracker_item_url` prefixing the old shape.

### D4 (old command alias) — Remove `/spec-linear-sync` with the rename

- **Date:** 2026-12-18 · **Area:** interface
- **Why:** Clean break to `/spec-tracker-sync` without carrying a legacy Linear-named command.
- **Rejected:** Keeping `/spec-linear-sync` as an alias for one release.

### D5 (test project) — Use `EnityDev` for the manual Azure DevOps run

- **Date:** 2026-12-18 · **Area:** verification
- **Why:** Designated safe project for the person-approved manual run.
- **Rejected:** `EnityDev management`; creating a new throwaway project.

### D6 (blocker removal) — Skip blockers on Azure DevOps as a known gap

- **Date:** 2026-12-18 · **Area:** adapter
- **Why:** The visible Azure DevOps MCP tool list has no link-removal path, so skipping blockers avoids partial reconciliation and keeps the adapter honest.
- **Rejected:** Add-only blockers with a warn-on-remove; hunting for a raw-field removal path.

## Glossary

- **Tracker:** The issue system a spec folder is linked to, such as Linear or Azure DevOps. In code: today's `work_item` family of keys.
- **Adapter:** The short file that maps neutral tracker operations to one tracker's calls.
- **Operation:** One thing the skill asks a tracker to do, such as create an item or set a blocker.
