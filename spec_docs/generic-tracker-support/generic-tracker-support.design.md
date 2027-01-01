# Generic tracker support

**What changes:** Specs can be linked to Azure DevOps as well as Linear, and adding another tracker later takes one new file.
**Why:** Teams use different trackers. Today every rule is written for Linear, so others cannot use the sync.

## Done when

- [ ] The skill says "tracker" when it means any tracker (G1).
  - "Linear" is used only where Linear itself is meant.
  - `/spec-linear-sync` is now called `/spec-tracker-sync`.
  - Asking to "sync with Linear" still works.
- [ ] The sync rules say what to do, not which Linear tool to call (G2).
  - They use seven actions: read, create, change status, comment, put under a parent, mark as blocked, and label.
  - Everything the sync does today keeps working the same way.
- [ ] Linear and Azure DevOps each have one file that says how to do those actions (G3).
  - It lists the statuses, labels and fields the skill needs.
  - It says what the tracker cannot do. The skill then warns once and skips that step.
  - A Linear team notices nothing but the new names.
- [ ] You choose the tracker in the project settings: Linear, Azure DevOps or none (G4).
  - You are only asked for what that tracker needs. For Azure DevOps that is the project, the item types, the area, and how statuses and labels match.
  - When a setting is missing, the skill says so once and writes nothing to the tracker. It never makes one up.
- [ ] The fields that link a spec to its item have names that fit any tracker (G5).
  - Running `/spec update` renames them in active folders, after you confirm. Archived folders stay as they are.
  - The checker points out an old name, and says what it should be.
- [ ] The sync has worked once on a real Azure DevOps project (G6).
  - The run covers creating a spec from an item, linking back, creating a phase and changing a status.
  - Each step is recorded as passed or failed.
  - Nothing is written there before a person approves the run.

## How it works

1. A team chooses Azure DevOps in the project settings, and confirms the other values.
2. Someone creates a spec from an item number.
3. The skill reads the item, and adds a comment there that points to the spec.
4. While the spec is planned and built, its status in Azure DevOps follows.

A team that already uses Linear runs `/spec update` once, and goes on as before.

## Not included

- Other trackers, such as Jira or GitHub Issues (later).
- Starting a cloud agent from a tracker (later).
- Copying text from the tracker back into the repo.
- Automatic tests that write to Azure DevOps.

## Choices made

- **Shared rules, and one file per tracker.** A new tracker then needs one new file, and the rules stay as they are. Rejected: a table that translates Linear's words, and settings that describe every action.
- **The field names change in the same spec.** Otherwise every folder would have to be updated twice.
- **The new names are `tracker_spec_id` and `tracker_spec_url`.** They match how the skill already talks about specs. Rejected: `tracker_item`.
- **The old command disappears.** One clear name is easier than two. Rejected: keeping `/spec-linear-sync` for one more release.
- **The test uses the project `EnityDev`.** It is meant for safe tests. Rejected: `EnityDev management`, and a new project.
- **Azure DevOps does not show which phase blocks another.** Its tools can add such a link but not remove it, so old links would stay. Rejected: adding links that nobody can remove.

## Worth knowing

- The new field names reach every active folder. Until a team runs `/spec update`, the checker reports the old ones.
- The names of secrets may be written to a tracker, but never their values.
