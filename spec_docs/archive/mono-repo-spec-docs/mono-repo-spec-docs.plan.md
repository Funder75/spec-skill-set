# Mono repo spec docs — implementation plan

Phases for [mono-repo-spec-docs.spec.md](./mono-repo-spec-docs.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Doctrine, free home, path identity | Medium | automated | — | — |
| **2** | Done | Per-tree slugs and conventions by touch | Medium | automated | 1 | 3 |
| **3** | Done | Same-tree epic and tracker path links | Medium | automated | 1 | 2 |

## Phase 1 — Doctrine, free home, path identity

**Tracker phase:** n/a

**Goal:** The skill allows multiple `spec_docs` trees; create records an author-chosen home and bootstraps that tree; folders are identified by full path.

**Covers:** G1 (multi tree), G2 (free home), G3 (path identity), R1 (multi tree), R2 (free home), R3 (path identity), D1 (free home)

**Read first:**

- [mono-repo-spec-docs.logic.md › R1 (multi tree)](./mono-repo-spec-docs.logic.md#r1-multi-tree)
- [mono-repo-spec-docs.logic.md › R2 (free home)](./mono-repo-spec-docs.logic.md#r2-free-home)
- [mono-repo-spec-docs.logic.md › R3 (path identity)](./mono-repo-spec-docs.logic.md#r3-path-identity)
- [mono-repo-spec-docs.logic.md › Choose home at create](./mono-repo-spec-docs.logic.md#choose-home-at-create)

**Tier:** Medium — first multi-tree wording across SKILL and create; root default vs multi-tree confirm must stay distinct

**Close:** automated

**Not in this phase:** Convention lookup across touched trees (phase 2); archive destination / per-tree slug checks (phase 2); same-tree epic placement and tracker link-back comment text (phase 3); auto-home from Touched paths

**Deliverables:**

- `skills/spec/SKILL.md` — extend: multi-tree allowed; path-qualified identity; Bootstrap targets the chosen home tree; root default when home omitted and only root is relevant; confirm when several trees are relevant; Stage detection / resume use full path when more than one tree exists
- `skills/spec/stages/create-spec.md` — extend: Bootstrap / Slug / Write record author-chosen home; bootstrap that tree when missing; do not infer home from Touched paths; resume and citations prefer full repo-relative path when more than one tree exists
- `skills/spec/stages/audit.md` — extend: resolve the folder by full path (or ask when a bare slug matches more than one tree); archive path is under that folder’s tree
- `skills/spec/stages/tech-specs.md` — extend: open / refuse / write under the folder’s full path, not root-only `spec_docs/<slug>/`
- `skills/spec/stages/plan.md` — extend: same full-path open / write / validate target
- `skills/spec/stages/implement.md` — extend: open the folder by full path; leave archive destination rules to phase 2 and epic parent Status to phase 3
- `skills/spec/stages/fill-conventions.md` — extend: which tree’s README is filled / bootstrapped is the author-chosen (or confirmed) tree, not hard-coded root only
- `skills/spec/stages/explore.md` — extend: if a later folder is named, note that home may be any tree (create owns the ask)
- `skills/spec/templates/spec-docs-readme.md` — extend: short multi-tree / free-home note so new trees document the model
- `spec_docs/README.md` — extend: align How to use / path wording with multi-tree and free home (Documenting changes › Other markdown)
- `README.md` — extend: note that a repo may have more than one `spec_docs` tree and that home is author-chosen (Documenting changes › Project docs)

**Approach** (advisory):

1. In SKILL › Spec docs / Bootstrap, state G1 (multi tree) and that folder identity is the repo-relative `…/spec_docs/<slug>/` path (R3 (path identity)). Keep single-root repos on today’s path when only one tree exists (R1 (multi tree)).
2. In create-spec › Bootstrap, replace the hard-coded root-only check with: resolve home per R2 (free home); root default when omitted and only root is relevant; confirm when several trees are relevant; copy the README seed and `archive/.gitkeep` into that tree.
3. Walk the **path-identity file checklist** below. For each file, replace root-only “open `spec_docs/<slug>/`” resume/write wording with: use the full path when known; when the author gives only a bare slug and more than one tree has that folder, ask which path. Do not invent a separate home field that can disagree with the folder path.
4. Mirror a short free-home / multi-tree note into the README seed and this repo’s `spec_docs/README.md` and root `README.md`.
5. Leave tracker `*Repo canonical: …*` comment shape and create-spec-for same-tree placement to phase 3. Leave archive destination uniqueness and convention lookup to phase 2.

#### Path-identity file checklist

Every instruction file that opens, resumes, or cites a folder. Tick in Close-out.

| File | Phase 1 change |
| ---- | -------------- |
| `skills/spec/SKILL.md` | Doctrine + Stage detection / Bootstrap use full path; root default / multi-tree confirm |
| `skills/spec/stages/create-spec.md` | Home resolve + write under chosen tree; resume by full path |
| `skills/spec/stages/audit.md` | Resolve folder by full path; ask if bare slug is ambiguous |
| `skills/spec/stages/tech-specs.md` | Open / write under full path |
| `skills/spec/stages/plan.md` | Open / write / validate under full path |
| `skills/spec/stages/implement.md` | Open folder by full path (archive rules → phase 2; epic Status → phase 3) |
| `skills/spec/stages/fill-conventions.md` | README / bootstrap target is the chosen tree |
| `skills/spec/stages/explore.md` | Folder outcome may live under any tree; create owns home ask |
| `skills/spec/stages/linear-sync.md` | Defer path-qualified link-back to phase 3; if this phase touches folder resolve, use full path only |
| `skills/spec/stages/linear-sync/link-document.md` | Defer to phase 3 |

### Acceptance scenarios

- [x] **A1.1 — Package tree as home**
  - Journey: Author picks a package tree, steps 1 and 3
  - Check: agent
  - Given create-spec after this phase and a named package `spec_docs`
  - When the author names or accepts that package tree as home
  - Then the folder is written under that tree’s path, and later stages treat that full path as durable home

- [x] **A1.2 — Root as home**
  - Journey: Author picks root, steps 1 and 3
  - Check: agent
  - Given create-spec after this phase
  - When the author names or accepts repo-root `spec_docs` as home
  - Then the folder lands at root and path identity stays the full root path

- [x] **A1.3 — Root default when home omitted**
  - Journey: —
  - Check: agent
  - Given a repo with only root `spec_docs`, or only root relevant, and the author omits home
  - When create runs
  - Then home is root with no extra home ask (R1 (multi tree), R2 (free home))

- [x] **A1.4 — Confirm when several trees are relevant**
  - Journey: Author picks a package tree, step 1
  - Check: agent
  - Given more than one tree is a plausible home
  - When create runs before the author confirms home
  - Then the agent asks for confirmation and does not write until home is named or accepted (R2 (free home))

- [x] **A1.5 — Home not inferred from Touched paths**
  - Journey: Author picks a package tree, step 2 (scope separate from home)
  - Check: agent
  - Given create after this phase
  - When Touched paths span packages other than the chosen home
  - Then home stays the author-chosen tree; Touched paths do not relocate the folder (D1 (free home))

- [x] **A1.6 — Same slug in two trees, resume asks**
  - Journey: —
  - Check: agent
  - Given the same slug exists under root and under a package tree
  - When audit, plan, tech-specs, or implement is given only the bare slug
  - Then the agent asks which full path, and does not silently open the root folder (R3 (path identity))

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/mono-repo-spec-docs/`)
- [x] Project docs / other markdown updated per Documenting changes for multi-tree and free home
- [x] Root-default and multi-tree-confirm paths are both documented
- [x] Path-identity file checklist rows for phase 1 are done; Close-out lists each file touched

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium verify command | automated | Close-out command result |
| A1.1–A1.6 | agent | Close-out note: observed create / resume path for each scenario; checklist files named |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/mono-repo-spec-docs/` → exit 0 (clean; no findings printed).
- Deviations: none. Tracker link-back comment shape and create-spec-for same-tree placement left to phase 3; archive destination uniqueness and convention lookup left to phase 2 (per Not in this phase).
- Follow-ups: phase 2 (per-tree slugs + conventions by touch); phase 3 (same-tree epic + path-qualified tracker link-back).
- Blocked: —
- Ran while awaiting: —
- Gate A1.1 — `create-spec.md` › Bootstrap / Write: author-named home; folder under that tree’s `…/spec_docs/<slug>/`; later stages open by full path (`tech-specs.md`, `plan.md`, `implement.md`, `audit.md`).
- Gate A1.2 — Same Bootstrap / Write / Slug: root accepted as home; path identity is full root `spec_docs/<slug>/` (`SKILL.md` › Spec docs trees + path identity; create-spec Slug).
- Gate A1.3 — `create-spec.md` › Bootstrap and `SKILL.md` › Bootstrap: omit home + only root relevant → root, no extra home ask (R1 (multi tree), R2 (free home)).
- Gate A1.4 — `create-spec.md` › Bootstrap: several trees relevant → ask confirmation before write; soft default only if rejectable.
- Gate A1.5 — `create-spec.md` › Investigate Touched paths + Bootstrap: Touched paths MUST NOT decide/relocate home (D1 (free home)).
- Gate A1.6 — `SKILL.md` › Stage detection / resume; `audit.md`, `tech-specs.md`, `plan.md`, `implement.md`, `create-spec.md` › Slug: bare slug + multi match → ask which full path; do not silently open root.
- Path-identity checklist files touched: `skills/spec/SKILL.md`, `skills/spec/stages/create-spec.md`, `skills/spec/stages/audit.md`, `skills/spec/stages/tech-specs.md`, `skills/spec/stages/plan.md`, `skills/spec/stages/implement.md`, `skills/spec/stages/fill-conventions.md`, `skills/spec/stages/explore.md` (linear-sync / link-document deferred to phase 3). Also: `skills/spec/templates/spec-docs-readme.md`, `spec_docs/README.md`, `README.md`.

## Phase 2 — Per-tree slugs and conventions by touch

**Tracker phase:** n/a

**Goal:** Slug uniqueness stays inside one tree; create, plan, and implement read conventions from home plus each touched package tree for that package’s paths, with root gap-fill.

**Covers:** G4 (per-tree slugs), G5 (conventions by touch), R4 (per tree slugs), R5 (conventions by touch), D4 (conventions by touch)

**Read first:**

- [mono-repo-spec-docs.logic.md › R4 (per tree slugs)](./mono-repo-spec-docs.logic.md#r4-per-tree-slugs)
- [mono-repo-spec-docs.logic.md › R5 (conventions by touch)](./mono-repo-spec-docs.logic.md#r5-conventions-by-touch)
- [mono-repo-spec-docs.logic.md › Convention lookup](./mono-repo-spec-docs.logic.md#convention-lookup)
- [mono-repo-spec-docs.logic.md › Conditions and error cases](./mono-repo-spec-docs.logic.md#conditions-and-error-cases)

**Tier:** Medium — multi-README scoped lookup across several stages; validate scope must stay tree-local

**Close:** automated

**Not in this phase:** Free-home bootstrap (phase 1); epic/child same-tree and tracker link-back (phase 3); pick-one-winner across packages

**Deliverables:**

- `skills/spec/stages/create-spec.md` — extend: slug uniqueness scoped to home tree + that tree’s `archive/`; same slug in another tree does not block; convention lookup per R5 (conventions by touch)
- `skills/spec/stages/plan.md` — extend: read Project conventions via R5 (conventions by touch) (home, each touched package tree for its paths, root placeholders)
- `skills/spec/stages/implement.md` — extend: same convention lookup; Archive moves only into the same tree’s `archive/<slug>/` and refuses when that destination exists
- `skills/spec/stages/fill-conventions.md` — extend: write only the README under interview; note multi-tree lookup for readers of other stages; do not rewrite another tree as a side effect
- `skills/spec/stages/tech-specs.md` — extend: stack / conventions reads follow R5 (conventions by touch) when Present?
- `skills/spec/SKILL.md` — extend: Read only / Work items point at conventions-by-touch lookup
- `skills/spec/scripts/validate` — extend: keep (and document in comments if needed) slug/sibling checks scoped to `SPEC_DOCS=$(dirname folder)` including archive parent walk; do not add a global cross-tree slug registry
- `skills/spec/templates/spec-docs-readme.md` — extend: conventions-by-touch note under Project conventions guidance
- `spec_docs/README.md` — extend: align conventions wording with home + touched trees (Documenting changes)

**Approach** (advisory):

1. Codify the lookup from logic › Convention lookup in SKILL and the stages that read Project conventions: home → each covering package-tree README for that package’s paths → root for empty `{{…}}` only.
2. In create-spec › Slug, replace “unique under `spec_docs/`” with unique under the home tree and that tree’s `archive/`.
3. Confirm validate’s existing `SPEC_DOCS` dirname scope; add only what R4 (per tree slugs) still needs (comment or check) — no Approach B registry.
4. In implement › Archive, require destination `…/spec_docs/archive/<slug>/` under the same tree; refuse overwrite.

### Acceptance scenarios

- [x] **A2.1 — Same slug in two trees**
  - Journey: —
  - Check: agent
  - Given two trees each with a free slug `foo`
  - When create uses that slug under a second tree
  - Then create is not blocked by the other tree (G4 (per-tree slugs))

- [x] **A2.2 — Collision inside one tree**
  - Journey: —
  - Check: agent
  - Given `foo` already active or archived in the home tree
  - When create or archive would reuse `foo` in that tree
  - Then the stage refuses (R4 (per tree slugs))

- [x] **A2.3 — Conventions from touched package**
  - Journey: Author picks root, goes wrong when only root verify is read
  - Check: agent
  - Given root home and a Touched path under a package that has its own README
  - When create or implement needs verify / stack facts
  - Then that package README is read in addition to home (G5 (conventions by touch))

- [x] **A2.4 — Cross-package convention set**
  - Journey: Cross-package work under one service tree, steps 1–3
  - Check: agent
  - Given home under service A and Touched paths under A and B
  - When conventions are resolved
  - Then A’s README applies to A paths, B’s when present to B paths, and root fills empty placeholders (R5 (conventions by touch))

- [x] **A2.5 — Different package verify rows both apply**
  - Journey: Cross-package work under one service tree, goes wrong when only one package is read
  - Check: agent
  - Given A and B each have filled verify rows that differ, and Touched paths under both
  - When implement needs verify for that work
  - Then both package rows are used for their own packages; the agent does not pick one global winner (D4 (conventions by touch))

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/mono-repo-spec-docs/`)
- [x] Validate remains tree-scoped (no global slug registry)
- [x] Project docs / other markdown updated per Documenting changes for conventions-by-touch

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium verify command | automated | Close-out command result |
| A2.1–A2.5 | agent | Close-out note: observed lookup / refuse behaviour |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/mono-repo-spec-docs/` → exit 0 (clean; no findings printed). Validate remains tree-scoped via `SPEC_DOCS=$(dirname folder)` + archive parent walk; header comments document R4 (per tree slugs) and forbid a global cross-tree slug registry.
- Deviations: none. Same-tree epic / tracker link-back left to phase 3 (per Not in this phase).
- Follow-ups: phase 3 (same-tree epic + path-qualified tracker link-back).
- Blocked: —
- Ran while awaiting: —
- Gate A2.1 — `create-spec.md` › Slug: uniqueness scoped to home tree + that tree’s `archive/` only; same slug in another tree MUST NOT block create (G4 (per-tree slugs), R4 (per tree slugs)).
- Gate A2.2 — `create-spec.md` › Slug refuse when slug active/archived in home tree; `implement.md` › Archive step 3 refuses overwrite of same-tree `…/spec_docs/archive/<slug>/` (R4 (per tree slugs)).
- Gate A2.3 — `create-spec.md` › Convention lookup + `implement.md` / `plan.md` / `tech-specs.md` / `SKILL.md` › Read only: package-tree README covering a Touched path is read in addition to home (G5 (conventions by touch), R5 (conventions by touch)).
- Gate A2.4 — Convention lookup: A’s README for A paths, B’s for B, root fills empty `{{…}}` only (R5 (conventions by touch)); mirrored in `spec_docs/README.md` and template Project conventions note.
- Gate A2.5 — plan / implement verify wording: each package’s verify row applies to that package; MUST NOT pick one global winner (D4 (conventions by touch)).
- Files touched: `skills/spec/SKILL.md`, `skills/spec/stages/create-spec.md`, `skills/spec/stages/plan.md`, `skills/spec/stages/implement.md`, `skills/spec/stages/fill-conventions.md`, `skills/spec/stages/tech-specs.md`, `skills/spec/scripts/validate`, `skills/spec/templates/spec-docs-readme.md`, `spec_docs/README.md`.

## Phase 3 — Same-tree epic and tracker path links

**Tracker phase:** n/a

**Goal:** Epic and children share one tree; archive Status and tracker link-back use path-qualified identity inside that tree.

**Covers:** G3 (path identity), R3 (path identity), R6 (same tree epic), D2 (same-tree epic)

**Read first:**

- [mono-repo-spec-docs.logic.md › R3 (path identity)](./mono-repo-spec-docs.logic.md#r3-path-identity)
- [mono-repo-spec-docs.logic.md › R6 (same tree epic)](./mono-repo-spec-docs.logic.md#r6-same-tree-epic)
- [mono-repo-spec-docs.logic.md › Interactions with existing domain](./mono-repo-spec-docs.logic.md#interactions-with-existing-domain)

**Tier:** Medium — archive Status and tracker link-back mutate paths across create, implement, and Linear; wrong path is easy to miss in lint

**Close:** automated

**Not in this phase:** Cross-tree epic/child in v1; free-home bootstrap (phase 1); convention lookup (phase 2)

**Deliverables:**

- `skills/spec/stages/create-spec.md` — extend: Create spec for an epic places the child only under the epic’s home tree; refuse a different tree; body `**Epic:**` / Source use full path when multi-tree; frontmatter `epic` may stay bare slug within one tree
- `skills/spec/stages/implement.md` — extend: Archive › Epic parent Status resolves the epic inside the child’s home tree (active, then that tree’s `archive/`), not every tree
- `skills/spec/stages/linear-sync.md` — extend: link-back / repo-canonical comments use the full folder path (extend today’s `*Repo canonical: spec_docs/<slug>/*` shape)
- `skills/spec/stages/linear-sync/link-document.md` — extend: same path-qualified repo-canonical line when that file owns the comment text
- `skills/spec/SKILL.md` — extend: short same-tree epic note if Stage detection / Spec docs still imply root-only epic/child paths

**Approach** (advisory):

1. In create-spec › Create spec for an epic, bind child write path to the epic folder’s tree; on cross-tree ask, refuse with the R6 (same tree epic) message.
2. Keep frontmatter `epic: <epic-slug>` bare within one tree; path-qualify body links and Source when more than one tree exists.
3. In implement archive step 7, resolve parent epic only under the child’s `SPEC_DOCS` (and that tree’s archive), matching validate’s dirname walk.
4. Extend the italic repo-canonical link-back line to the real tree prefix + slug path.

### Acceptance scenarios

- [x] **A3.1 — Child stays in epic tree**
  - Journey: —
  - Check: agent
  - Given an epic under a package tree
  - When `/spec create spec for` that epic’s suggested spec runs
  - Then the child folder is created under the same tree only (R6 (same tree epic))

- [x] **A3.2 — Cross-tree child refused**
  - Journey: —
  - Check: agent
  - Given an author wants the child in a different tree than the epic
  - When create-spec-for would place it elsewhere
  - Then the stage refuses and keeps same-tree (D2 (same-tree epic))

- [x] **A3.3 — Archive Status same tree**
  - Journey: —
  - Check: agent
  - Given a child archived under a package tree
  - When Epic parent Status updates
  - Then the epic file is resolved in that child’s home tree (active or that tree’s archive), not by searching every tree

- [x] **A3.4 — Link-back full path**
  - Journey: —
  - Check: agent
  - Given multi-tree and a linked work item
  - When link-back writes the repo-canonical comment
  - Then the comment includes the full folder path under the home tree (R3 (path identity))

### Done when

- [x] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/mono-repo-spec-docs/`)
- [x] No cross-tree epic/child placement remains in create-spec-for
- [x] Repo-canonical comment shape documents the full path

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium verify command | automated | Close-out command result |
| A3.1–A3.4 | agent | Close-out note: observed child path, archive Status, and link-back text |

**Ask-before:** —

### Close-out

- Verified: `/bin/sh skills/spec/scripts/validate spec_docs/mono-repo-spec-docs/` → exit 0 (clean; no findings printed).
- Deviations: none. Also path-qualified Epic child parent read and epic-sync pending lookup under child’s / folder’s home tree in `linear-sync.md` (same R3 (path identity) / R6 (same tree epic); not a separate deliverable row).
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
- Gate A3.1 — `create-spec.md` › Create spec for an epic › Same tree gate + One child: child write path bound to epic’s home tree only (R6 (same tree epic)).
- Gate A3.2 — Same section gate 5: cross-tree ask refuses with “Child must share the epic’s tree” (D2 (same-tree epic)); no separate home ask for the child.
- Gate A3.3 — `implement.md` › Archive step 7: epic resolved only under child’s `SPEC_DOCS` (active, then that tree’s `archive/`); does not search every tree (R6 (same tree epic)).
- Gate A3.4 — `linear-sync/link-document.md` › Link-back + `linear-sync.md` epic project comment + `create-spec.md` › Link-back after Work item: italic `*Repo canonical: …/spec_docs/<slug>/*` is the full home-tree path (R3 (path identity)).
- Files touched: `skills/spec/stages/create-spec.md`, `skills/spec/stages/implement.md`, `skills/spec/stages/linear-sync.md`, `skills/spec/stages/linear-sync/link-document.md`, `skills/spec/SKILL.md`.

## Risks

- **Skipped package conventions.** Mitigation: R5 (conventions by touch) scoped reads; A2.4–A2.5 cover both packages applying.
- **Instruction files still say root-only `spec_docs/<slug>/`.** Mitigation: phase 1 path-identity file checklist + A1.6; phase 3 owns tracker link-back leftovers; residual bare cites in single-tree prose are fine when multi-tree rules say “prefer full path when more than one tree exists.”
