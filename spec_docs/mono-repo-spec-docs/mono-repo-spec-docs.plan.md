# Mono repo spec docs — implementation plan

Phases for [mono-repo-spec-docs.spec.md](./mono-repo-spec-docs.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Not started | Doctrine, free home, path identity | Medium | automated | — | — |
| **2** | Not started | Per-tree slugs and conventions by touch | Medium | automated | 1 | 3 |
| **3** | Not started | Same-tree epic and tracker path links | Low | automated | 1 | 2 |

## Phase 1 — Doctrine, free home, path identity

**Tracker phase:** n/a

**Goal:** The skill allows multiple `spec_docs` trees; create records an author-chosen home and bootstraps that tree; folders are identified by full path.

**Covers:** G1 (multi tree), G2 (free home), G3 (path identity), R1 (multi tree), R2 (free home), R3 (path identity), D1 (free home)

**Read first:**

- [mono-repo-spec-docs.logic.md › R1 (multi tree)](./mono-repo-spec-docs.logic.md#r1-multi-tree)
- [mono-repo-spec-docs.logic.md › R2 (free home)](./mono-repo-spec-docs.logic.md#r2-free-home)
- [mono-repo-spec-docs.logic.md › R3 (path identity)](./mono-repo-spec-docs.logic.md#r3-path-identity)
- [mono-repo-spec-docs.logic.md › Choose home at create](./mono-repo-spec-docs.logic.md#choose-home-at-create)

**Tier:** Medium — first multi-tree wording across SKILL and create; soft-default vs ask must stay rejectable

**Close:** automated

**Not in this phase:** Convention lookup across touched trees (phase 2); same-tree epic / tracker link-back (phase 3); auto-home from Touched paths

**Deliverables:**

- `skills/spec/SKILL.md` — extend: multi-tree allowed; path-qualified identity; Bootstrap targets the chosen home tree; single-tree repos keep today’s no-extra-ask behaviour
- `skills/spec/stages/create-spec.md` — extend: Bootstrap / Slug / Write record author-chosen home; bootstrap that tree when missing; do not infer home from Touched paths; resume and citations prefer full repo-relative path when more than one tree exists
- `skills/spec/templates/spec-docs-readme.md` — extend: short multi-tree / free-home note so new trees document the model
- `spec_docs/README.md` — extend: align How to use / path wording with multi-tree and free home (Documenting changes › Other markdown)
- `README.md` — extend: note that a repo may have more than one `spec_docs` tree and that home is author-chosen (Documenting changes › Project docs)

**Approach** (advisory):

1. In SKILL › Spec docs / Bootstrap, state G1 (multi tree) and that folder identity is the repo-relative `…/spec_docs/<slug>/` path (R3 (path identity)). Keep single-root repos on today’s path when only one tree exists (R1 (multi tree)).
2. In create-spec › Bootstrap, replace the hard-coded root-only check with: resolve home per R2 (free home); copy the README seed and `archive/.gitkeep` into that tree; ask once when unclear; soft default only when rejectable.
3. In create-spec › Slug / Write and SKILL › Stage detection, prefer full paths for resume and existence checks when multiple trees are present; do not invent a separate home field that can disagree with the folder path.
4. Mirror a short free-home / multi-tree note into the README seed and this repo’s `spec_docs/README.md` and root `README.md`.

### Acceptance scenarios

- [ ] **A1.1 — Package tree as home**
  - Journey: Author picks a package tree, steps 1 and 3
  - Check: agent
  - Given create-spec after this phase and a named package `spec_docs`
  - When the author names or accepts that package tree as home
  - Then the folder is written under that tree’s path, and later stages treat that full path as durable home

- [ ] **A1.2 — Root as home**
  - Journey: Author picks root, steps 1 and 3
  - Check: agent
  - Given create-spec after this phase
  - When the author names or accepts repo-root `spec_docs` as home
  - Then the folder lands at root and path identity stays the full root path

- [ ] **A1.3 — Single-tree unchanged**
  - Journey: —
  - Check: agent
  - Given a repo with only root `spec_docs`
  - When create runs with no competing tree
  - Then behaviour matches today: no new home ask beyond today’s bootstrap rules (R1 (multi tree))

- [ ] **A1.4 — Home not inferred from Touched paths**
  - Journey: Author picks a package tree, step 2 (scope separate from home)
  - Check: agent
  - Given create after this phase
  - When Touched paths span packages other than the chosen home
  - Then home stays the author-chosen tree; Touched paths do not relocate the folder (D1 (free home))

### Done when

- [ ] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/mono-repo-spec-docs/`)
- [ ] Project docs / other markdown updated per Documenting changes for multi-tree and free home
- [ ] Single-tree create path still documented as no-extra-ask

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium verify command | automated | Close-out command result |
| A1.1–A1.4 | agent | Close-out note + path refs in SKILL / create-spec |

**Ask-before:** —

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —

## Phase 2 — Per-tree slugs and conventions by touch

**Tracker phase:** n/a

**Goal:** Slug uniqueness stays inside one tree; create, plan, and implement read conventions from home plus touched package trees, with root gap-fill and ask-on-conflict.

**Covers:** G4 (per-tree slugs), G5 (conventions by touch), R4 (per tree slugs), R5 (conventions by touch), D4 (conventions by touch)

**Read first:**

- [mono-repo-spec-docs.logic.md › R4 (per tree slugs)](./mono-repo-spec-docs.logic.md#r4-per-tree-slugs)
- [mono-repo-spec-docs.logic.md › R5 (conventions by touch)](./mono-repo-spec-docs.logic.md#r5-conventions-by-touch)
- [mono-repo-spec-docs.logic.md › Convention lookup](./mono-repo-spec-docs.logic.md#convention-lookup)
- [mono-repo-spec-docs.logic.md › Conditions and error cases](./mono-repo-spec-docs.logic.md#conditions-and-error-cases)

**Tier:** Medium — multi-README lookup and conflict ask across several stages; validate scope must stay tree-local

**Close:** automated

**Not in this phase:** Free-home bootstrap (phase 1); epic/child same-tree and tracker link-back (phase 3); silent merge of conflicting conventions

**Deliverables:**

- `skills/spec/stages/create-spec.md` — extend: slug uniqueness scoped to home tree + that tree’s `archive/`; same slug in another tree does not block; convention lookup per R5 (conventions by touch)
- `skills/spec/stages/plan.md` — extend: read Project conventions via R5 (conventions by touch) (home, touched package trees, root placeholders, ask on conflict)
- `skills/spec/stages/implement.md` — extend: same convention lookup; Archive moves only into the same tree’s `archive/<slug>/` and refuses when that destination exists
- `skills/spec/stages/fill-conventions.md` — extend: write only the README under interview; note multi-tree lookup for readers of other stages; do not rewrite another tree as a side effect
- `skills/spec/stages/tech-specs.md` — extend: stack / conventions reads follow R5 (conventions by touch) when Present?
- `skills/spec/SKILL.md` — extend: Read only / Work items point at conventions-by-touch lookup
- `skills/spec/scripts/validate` — extend: keep (and document in comments if needed) slug/sibling checks scoped to `SPEC_DOCS=$(dirname folder)` including archive parent walk; do not add a global cross-tree slug registry
- `skills/spec/templates/spec-docs-readme.md` — extend: conventions-by-touch note under Project conventions guidance
- `spec_docs/README.md` — extend: align conventions wording with home + touched trees (Documenting changes)

**Approach** (advisory):

1. Codify the lookup order from logic › Convention lookup in SKILL and the stages that read Project conventions: home → covering package-tree READMEs → root for empty `{{…}}` only → ask on filled conflict.
2. In create-spec › Slug, replace “unique under `spec_docs/`” with unique under the home tree and that tree’s `archive/`.
3. Confirm validate’s existing `SPEC_DOCS` dirname scope; add only what R4 (per tree slugs) still needs (comment or check) — no Approach B registry.
4. In implement › Archive, require destination `…/spec_docs/archive/<slug>/` under the same tree; refuse overwrite.

### Acceptance scenarios

- [ ] **A2.1 — Same slug in two trees**
  - Journey: —
  - Check: agent
  - Given two trees each with a free slug `foo`
  - When create uses that slug under a second tree
  - Then create is not blocked by the other tree (G4 (per-tree slugs))

- [ ] **A2.2 — Collision inside one tree**
  - Journey: —
  - Check: agent
  - Given `foo` already active or archived in the home tree
  - When create or archive would reuse `foo` in that tree
  - Then the stage refuses (R4 (per tree slugs))

- [ ] **A2.3 — Conventions from touched package**
  - Journey: Author picks root, goes wrong when only root verify is read
  - Check: agent
  - Given root home and a Touched path under a package that has its own README
  - When create or implement needs verify / stack facts
  - Then that package README is read in addition to home (G5 (conventions by touch))

- [ ] **A2.4 — Cross-package convention set**
  - Journey: Cross-package work under one service tree, steps 1–3
  - Check: agent
  - Given home under service A and Touched paths under A and B
  - When conventions are resolved
  - Then A’s README, B’s when present, and root for empty placeholders apply (R5 (conventions by touch))

- [ ] **A2.5 — Conflict ask**
  - Journey: Cross-package work under one service tree, goes wrong when values disagree
  - Check: agent
  - Given filled disagreeing values across home and a touched package README
  - When a stage needs that field
  - Then the agent asks and does not merge silently (D4 (conventions by touch))

### Done when

- [ ] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/mono-repo-spec-docs/`)
- [ ] Validate remains tree-scoped (no global slug registry)
- [ ] Project docs / other markdown updated per Documenting changes for conventions-by-touch

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low/Medium verify command | automated | Close-out command result |
| A2.1–A2.5 | agent | Close-out note + stage / validate path refs |

**Ask-before:** —

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —

## Phase 3 — Same-tree epic and tracker path links

**Tracker phase:** n/a

**Goal:** Epic and children share one tree; archive Status and tracker link-back use path-qualified identity inside that tree.

**Covers:** G3 (path identity), R3 (path identity), R6 (same tree epic), D2 (same-tree epic)

**Read first:**

- [mono-repo-spec-docs.logic.md › R3 (path identity)](./mono-repo-spec-docs.logic.md#r3-path-identity)
- [mono-repo-spec-docs.logic.md › R6 (same tree epic)](./mono-repo-spec-docs.logic.md#r6-same-tree-epic)
- [mono-repo-spec-docs.logic.md › Interactions with existing domain](./mono-repo-spec-docs.logic.md#interactions-with-existing-domain)

**Tier:** Low — extend existing create-spec-for, archive Status, and link-back paths with settled same-tree rules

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

- [ ] **A3.1 — Child stays in epic tree**
  - Journey: —
  - Check: agent
  - Given an epic under a package tree
  - When `/spec create spec for` that epic’s suggested spec runs
  - Then the child folder is created under the same tree only (R6 (same tree epic))

- [ ] **A3.2 — Cross-tree child refused**
  - Journey: —
  - Check: agent
  - Given an author wants the child in a different tree than the epic
  - When create-spec-for would place it elsewhere
  - Then the stage refuses and keeps same-tree (D2 (same-tree epic))

- [ ] **A3.3 — Archive Status same tree**
  - Journey: —
  - Check: agent
  - Given a child archived under a package tree
  - When Epic parent Status updates
  - Then the epic file is resolved in that child’s home tree (active or that tree’s archive), not by searching every tree

- [ ] **A3.4 — Link-back full path**
  - Journey: —
  - Check: agent
  - Given multi-tree and a linked work item
  - When link-back writes the repo-canonical comment
  - Then the comment includes the full folder path under the home tree (R3 (path identity))

### Done when

- [ ] Tier verify passes (`/bin/sh skills/spec/scripts/validate spec_docs/mono-repo-spec-docs/`)
- [ ] No cross-tree epic/child placement remains in create-spec-for
- [ ] Repo-canonical comment shape documents the full path

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify command | automated | Close-out command result |
| A3.1–A3.4 | agent | Close-out note + create-spec / implement / linear-sync path refs |

**Ask-before:** —

### Close-out

- Verified:
- Deviations:
- Follow-ups:
- Blocked:
- Ran while awaiting: —

## Risks

- **Convention conflicts across READMEs.** Mitigation: R5 (conventions by touch) ask-on-conflict; never silent merge — covered in phase 2 scenarios.
- **Stage text still cites bare `spec_docs/<slug>/`.** Mitigation: phase 1 path-identity pass on SKILL and create; phase 3 catches epic/tracker leftovers; residual bare cites in single-tree prose are fine when multi-tree rules say “prefer full path when more than one tree exists.”
