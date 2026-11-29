# Epic folder suffix — implementation plan

Phases for [epic-folder-suffix.spec.md](./epic-folder-suffix.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Slug rules and validate ban | Low | automated | — | — |

## Phase 1 — Slug rules and validate ban

**Tracker phase:** n/a

**Goal:** New epic folders end with `-epic`; feature/bugfix cannot steal that ending; legacy epics stay silent in validate.

**Covers:** G1 (epic suffix), G2 (feature ban), G3 (legacy silent), R1 (epic suffix), R2 (word count), R3 (feature ban), R4 (legacy silent), R5 (pointers)

**Read first:**

- [epic-folder-suffix.spec.md › Technical notes › Rules](./epic-folder-suffix.spec.md#rules)
- [epic-folder-suffix.spec.md › D1 (folder only)](./epic-folder-suffix.spec.md#d1-folder-only)
- [epic-folder-suffix.spec.md › D2 (legacy silent)](./epic-folder-suffix.spec.md#d2-legacy-silent)

**Tier:** Low — wording and one validate check against settled rules

**Close:** automated

**Not in this phase:** Renaming existing epic folders; mono-repo path identity; changing `.epic.md` basename rules

**Deliverables:**

- `skills/spec/stages/create-spec.md` — extend: under Slug, require `-epic` for `create epic` (R1 (epic suffix), R2 (word count)); ban `-epic` for feature/bugfix (R3 (feature ban)); note no auto-rename (R4 (legacy silent)); child pointers keep full slug (R5 (pointers))
- `skills/spec/SKILL.md` — extend: short note that new epic folder slugs end with `-epic`
- `skills/spec/templates/epic.md` — extend: author note that the folder slug ends with `-epic`
- `skills/spec/scripts/validate` — extend: emit when a non-epic folder slug ends with `-epic` (R3 (feature ban)); MUST NOT emit for an epic folder that lacks `-epic` (R4 (legacy silent))

**Approach** (advisory):

1. In create-spec › Slug, add Kind branches for epic suffix and feature ban; keep the shared kebab uniqueness rule.
2. Mirror one sentence in SKILL.md and the epic template author comments.
3. In validate, after Kind / epic-folder detection is known, if the folder is not an epic and `$SLUG` matches `*-epic`, emit; never emit for missing suffix on an epic.

### Acceptance scenarios

- [x] **A1.1 — New epic slug ends with `-epic`**
  - Journey: Author creates a new epic, steps 1–3
  - Check: agent
  - Given create-spec Slug rules after this phase
  - When an author runs `create epic` and settles a folder slug
  - Then the slug ends with `-epic`, the file is `spec_docs/<slug>/<slug>.epic.md`, and word count stays two to four including `epic`

- [x] **A1.2 — Feature cannot use `-epic`**
  - Journey: Author creates a new epic, goes wrong when feature reuses ending
  - Check: agent
  - Given create-spec and validate after this phase
  - When a feature or bugfix slug ends with `-epic`
  - Then create rejects or avoids it, and validate emits for that non-epic folder

- [x] **A1.3 — Legacy epic stays silent**
  - Journey: Author opens an older epic folder, steps 1–3
  - Check: agent
  - Given an epic folder whose slug lacks `-epic` (for example `workflow-template-redesign`)
  - When validate runs on that folder
  - Then it does not emit solely for the missing `-epic` suffix, and no stage auto-renames the folder

### Done when

- [x] Deliverables above match R1 (epic suffix)–R5 (pointers)
- [x] `skills/spec/scripts/validate` on `spec_docs/epic-folder-suffix/` and on `spec_docs/workflow-template-redesign/` exits clean for suffix rules (legacy silent)
- [x] No auto-rename of existing epic folders

### Gates

| Check | Owner |
| ----- | ----- |
| A1.1–A1.3 | agent |
| create-spec / SKILL / epic template wording | agent |
| validate ban + legacy silent | agent |

**Ask-before:** —

### Close-out

- Verified:
  - Low verify: pass — `/bin/sh skills/spec/scripts/validate spec_docs/epic-folder-suffix/` (exit 0)
  - A1.1: pass — `skills/spec/stages/create-spec.md` › Slug requires `-epic` on create epic; full slug 2–4 words including `epic`; file stays `<slug>.epic.md` (R1 (epic suffix), R2 (word count), R5 (pointers)); mirrored in `skills/spec/SKILL.md` and `skills/spec/templates/epic.md`
  - A1.2: pass — create-spec › Slug bans `-epic` for feature/bugfix; validate emits `non-epic folder slug must not end with -epic` on a temp `ban-test-epic/` folder (exit 1)
  - A1.3: pass — validate on `spec_docs/workflow-template-redesign/` produces no `end with -epic` emit (legacy silent); no folder rename in this phase (R4 (legacy silent)). Pre-existing bare-citation findings unrelated to suffix remain.
- Deviations: Done when “exits clean” on the legacy epic means clean for suffix rules; that folder still has unrelated bare-citation findings.
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
