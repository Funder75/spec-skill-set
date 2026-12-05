# Merge prep for flow-redux — technical

Technical surface for **merge-prep**. [merge-prep.design.md](./merge-prep.design.md) owns scope, non-goals, journeys, layout intent, and decisions; cite them in full form (`see D1 (no changelog)`). Do not restate those Design-owned facts here.

This work prepares merge materials for the overhaul branch into `main`.

It leaves skill behaviour, merge execution, and upcoming product work to other folders or later steps.

### Rules

#### R1 (archive summary file)

**Lands in:** `spec_docs/archive/flow-redux-overhaul.md` › `new` (reason: durable post-squash record; no existing summary file)

- The implementer MUST write one markdown summary that covers the branch overhaul in enough detail for a reader who never sees the branch (`see G1 (archive summary)`).
- The summary MUST NOT depend on live branch commit SHAs as the only trail.
- The summary MUST NOT be shaped as a conventional changelog (`see D1 (no changelog)`).
- **Local choice:** filename `flow-redux-overhaul.md` under `spec_docs/archive/`.
- **Local choice:** outline follows R4 (whole-project review) scan themes plus overhaul narrative; MAY list retired archive folder names.

#### R2 (archive cleanup)

**Lands in:** `spec_docs/archive/` › folder contents

- After R1 (archive summary file) exists, the implementer MUST delete **all** immediate child directories under `spec_docs/archive/` (`see G1 (archive summary)`). There is no selective retention list.
- The implementer MUST remove every other archive-root entry (directories and non-directory files, including junk such as `.DS_Store`) so only the summary file and `.gitkeep` remain.
- The implementer MUST keep `spec_docs/archive/.gitkeep` and the new summary file.
- The implementer MUST NOT delete active folders under `spec_docs/` (including `merge-prep/`), nor non-archive files such as `spec_docs/todos.md` or `spec_docs/rebrand-naming.md`.

| Input | Output |
| ----- | ------ |
| Summary file present; other archive children remain | Delete all other archive-root entries; keep summary + `.gitkeep` |
| Summary file missing | MUST NOT delete archive dirs |

#### R3 (readme overhaul signal)

**Lands in:** `README.md` › `# Spec` lead and/or `## How to use` (cite Design › Experience and states)

- The implementer MUST extend `README.md` so a first-time reader sees that this branch’s overhaul is the current skill/docs shape (`see G2 (readme signal)`).
- **Local choice:** Place a short shipped-overhaul + upcoming-roadmap block near the existing intro / How to use material; label upcoming items as not done.
- The same edit MUST name upcoming work as roadmap only: rebrand, non-Cursor hosts (for example Claude Code), and generic tracker — not as shipped behaviour.
- The implementer MUST NOT add `CHANGELOG.md` or a changelog-style primary record (`see D1 (no changelog)`).

> **Agent — Preserve:** Existing install, `/spec` actions, Epic, Linear, Contribute, and License sections must remain accurate unless a factual fix is required for merge readiness.

#### R4 (whole-project review)

**Lands in:** repo root (read-only scan) › merge-readiness notes folded into summary and/or PR body

- The implementer MUST review beyond `git diff main...HEAD` (`see G3 (project review)`).
- The review MUST scan at least: root `README.md`, `CONTRIBUTING.md`, `spec_docs/README.md`, `.github/PULL_REQUEST_TEMPLATE.md`, `.github/workflows/`, `skills/spec/` entrypoints (`SKILL.md`, `SCHEMA_VERSION`, `UPDATE_CHANGES.md` when present), and active `spec_docs/` (non-archive).
- Merge-relevant findings MUST appear in the archive summary and/or the pull request body. Cosmetic-only notes MAY stay out.
- **Local choice for R1 (archive summary file) outline:** Structure the summary around this scan list plus the overhaul narrative; MAY append an index of retired archive folder names.

#### R5 (open pr stop)

**Lands in:** GitHub pull request via `gh` › `new` or existing open PR

- Before create or edit, the implementer MUST commit the docs changes on `flow-redux` and push that branch to the remote.
- The commit MUST stage only paths this folder changes: `spec_docs/archive/**` (summary plus deletions), `README.md`, and any summary or PR-body updates from R4 (whole-project review). The implementer MUST NOT stage unrelated dirty paths.
- **Local choice:** Commit message briefly states merge-prep durable docs (archive summary, archive cleanup, README signal) and any R4 (whole-project review) fold-ins.
- The implementer MUST ensure one open pull request targets `main` from `flow-redux` with a detailed body (`see G4 (open pr)`).
- **Local choice:** If such a PR already exists, update its title/body (`gh pr edit`) instead of creating a second PR. On edit, MUST keep (or set) base `main` and head `flow-redux`.
- **Local choice:** PR title is a short overhaul/merge-prep label derived from the Summary narrative (not a commit-SHA list).
- The body MUST follow `.github/PULL_REQUEST_TEMPLATE.md` section headings and fill Summary with the overhaul story (not commit lists alone).
- **Local choice for template checkboxes:** Fill Type of change, Schema version, and Test plan from the actual branch diff (for example Docs plus schema notes when contract paths or `SCHEMA_VERSION` changed). Related MUST be `n/a` for this folder.
- The implementer MUST NOT merge the pull request, delete the branch, or complete a squash merge (`see D3 (stop before merge)`).

### Interfaces

### Open pull request

- **Kind:** command · **Lands in:** shell › `gh pr create` or `gh pr edit`
- **Command or route:** `gh pr create` · or `gh pr edit` when an open PR already exists
- **Flags:** create: `--base main` `--head flow-redux` `--title` `--body` (or `--body-file`); edit: `--title` `--body` (or `--body-file`); on edit, keep or set base `main` and head `flow-redux`
- **Environment:** `GH_TOKEN` or `gh` auth session
- **Parameters:** title string; body markdown matching `.github/PULL_REQUEST_TEMPLATE.md`
- **Exit or status:** `0` on success; non-zero on auth, unpushed branch, or network failure
- **Format markers:** n/a
- **Payload:** PR title + body; base `main`; head `flow-redux`; Related `n/a`
- **Side effects:** Creates or updates an open, unmerged pull request on the GitHub remote

> **Agent — Mirror:** `.github/PULL_REQUEST_TEMPLATE.md` › section headings. Keep Summary / Type of change / Schema version / Test plan / Related; put the overhaul narrative in Summary; Related is `n/a`.

### Flows or states

| From | Event | Guard | To | Side effect |
| ---- | ----- | ----- | -- | ----------- |
| No summary | Write summary | — | Summary present | Creates `spec_docs/archive/flow-redux-overhaul.md` |
| Summary present | Cleanup archive | Summary exists | Archive cleaned | Deletes all other archive dirs + root junk; keeps summary + `.gitkeep` |
| Docs pending | Edit README | — | README updated | Shipped + upcoming copy |
| Docs ready | Project review | README + summary done | Review notes ready | Findings folded into summary and/or PR body |
| Review notes ready | Commit and push | Docs on `flow-redux` | Branch published | Remote matches local docs |
| Branch published | `gh pr create` or `gh pr edit` | Docs committed and pushed | PR open | Unmerged PR; stop |

### Errors

| Condition | Behaviour | Handled by |
| --------- | --------- | ---------- |
| Archive cleanup before summary exists | reject | implement session › R2 (archive cleanup) |
| Docs uncommitted or branch unpushed before PR step | reject; commit and push first | implement session › R5 (open pr stop) |
| Push auth, permission, or network failure | reject; leave docs committed locally; do not create or edit PR | shell › `git push` |
| `gh` auth or network failure | reject; leave docs committed; do not merge | shell › `gh pr create` / `gh pr edit` |
| Attempt to merge or delete branch in this folder | reject | implement session › R5 (open pr stop) |

### UI

**Location / opens from:** Project README and archive summary markdown; GitHub PR description. Cite Design › Experience and states for layout intent.

**Component:** `README.md` — extend existing root README (no new app component)

#### States

| State | Visible when | UI |
| ----- | ------------ | -- |
| Shipped overhaul | After README edit | Plain-language current-shape copy |
| Upcoming roadmap | Same section or adjacent | Rebrand, non-Cursor hosts, generic tracker labeled not done |
| Archive after cleanup | After R2 (archive cleanup) | Only summary file + `.gitkeep` under `spec_docs/archive/` |
| PR open unmerged | After R5 (open pr stop) | Detailed Summary; merge controls unused by this work |
