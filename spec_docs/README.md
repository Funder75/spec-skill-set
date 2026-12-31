# Spec docs

Planning documents for this repo. One folder per feature spec. The spec workflow skill reads **Project conventions** below when it needs a project fact. It does not use the rest of this file as its process.

A repo may have more than one `spec_docs` tree (repo root and package trees). Home for a new folder is author-chosen at create. A path list does not decide home. Folder identity is the full repo-relative path under that tree. Slug uniqueness is per tree (active + that tree’s `archive/`); the same slug in another tree is fine.

For a short first-read overview (folder role, write loop, tips), see the [project README](../README.md).

| Path | Role |
| ---- | ---- |
| `<slug>/` | Active spec or epic. Start at `<slug>.design.md` + `<slug>.md`, or at `<slug>.epic.md` for an epic |
| `<slug>/<slug>.md` | Progressive root from `templates/root.md`. Frontmatter holds `kind` / `epic` / `depends_on` / tracker FKs / `progress` / `tech` / `schema_version` (no `phase_status`). Body holds Design and Tech sibling links, and Source. A new root has no `## Code scope`. Plan-or-later extends in place with exactly one `## Phases` table and phase packets. Every feature or bugfix create writes it at `progress: design` and `tech: pending`, with `schema_version` from the skill’s `SCHEMA_VERSION`. Tech promote sets `tech: emitted`. Phases come after that. Epics have no progressive root and no folder schema stamp |
| `<slug>/<slug>.design.md` | Quiet stakeholder Design (Proposal / Out of scope / goals / journeys or behaviour). New emits open on title and Proposal — no Kind / Epic / Depends / Source headers, no tracker FK YAML, no Progress / tech / Depth / Present? / Doc index, no Work split or code-path tables. Locked once Progress is past design |
| `<slug>/<slug>.epic.md` | Epic overview. Kind is epic. No Progress line, no Depth line, and no Present? table. Suggested specs are numbered sections (`S1 (short name)`), each with its own Depends on. Tasks have no folder |
| `<slug>/<slug>.tech.md` | Unified technical sibling (**Shared**, then vertical slices or a flat body; optional Cross-cutting; optional per-slice or flat **UI** subsections). Promote always writes it and sets `tech: emitted`. `pending` means the file is not written yet. A stored `skipped` still has no file until that write. New work does not choose skip |
| `<slug>/<slug>.ui.md` | Historical standalone UI sibling — dual-read only; new work keeps UI in `<slug>.tech.md` subsections (no new seed) |
| `<slug>/<slug>.logic.md` | Historical business-rules sibling — dual-read only; no new seed |
| `<slug>/<slug>.contracts.md` | Historical types / API / storage sibling — dual-read only; no new seed |
| `<slug>/<slug>.wire.html` | Optional Chalk wireframe (advisory). Offered once at create for UI-primary features (skipped under session auto-continue). Styles via pinned chalk-css CDN |
| `<slug>/<slug>.data.md` | Legacy data doc after a hand rename of bare `data.md` — dual-read exception |
| `archive/<slug>/` | Finished specs. Not auto-migrated to the root/design model |

## Folder lifecycle

Coarse stages sit across the top; each labeled arrow is the gate on that transition. Tech promote and phase promote both use the same propose → wait → write shape (soft-promote confirm when open questions remain). Session auto-continue may skip soft continue and propose-approve waits when no open questions remain; it hard-stops on open questions, cold-reader ask-person findings, and hard human needs (including blank Pre-flight Answers), and ends the runway when Phases exist without starting implement or archive. Provenance sits in `<slug>.md` › **Source**, before Design. Create is Design plus a starter root, then a required technical spec, then phases on the root. A stored `tech: skipped` is not a finished skip.

```mermaid
sequenceDiagram
  participant D as Design
  participant T as Tech specs
  participant P as Impl. phases
  participant I as Implementing
  participant A as Archive

  D->>T: Wait — approve tech promote
  T->>P: Wait — approve phase promote
  P->>I: AI or human gate
  I->>A: Wait — approve archive
```

## How to use

When this file and the **spec** skill disagree on process, the skill wins.

Paths in the table above are relative to **this** `spec_docs` tree. When only root exists, that is the usual layout. When several trees exist, cite folders by their full repo-relative path (`…/spec_docs/<slug>/`). At create, home defaults to root when omitted and only root is relevant; confirm when several trees are relevant.

For new work, `tech: pending` means no tech file yet, and `tech: emitted` means `<slug>.tech.md` is present. Promote always writes that file after propose → wait for approve or edit (same wait on phase promote). Session auto-continue (when opted in) skips those waits only when no open questions remain; open questions, ask-person leftovers after cold-reader triage, and hard human needs (including blank Pre-flight Answers) still stop the run before implement. A full `/spec audit` on a pre-implement folder may offer the same runway after the report when no open questions remain; it withholds when questions remain or the folder is already ready to implement, and pairs Critical findings with an explicit continue-anyway. Tech promote and phase promote each run a cold-reader pass on the written artifacts immediately before Stop (checklist in the skill’s `design-quality.md`). Do not move from Design to phases by skipping tech. A stored `skipped` means write the file before implement. Quiet Design omits routing chrome and Progress / tech / Depth / Present? / Doc index. Do not pick lite / standard / full as the sibling contract for new folders. Active stages do not dual-read retired `.gate.md` / `.spec.md` / `.plan.md`. Archive folders are not claimed migrated.

`kind` on the root is `feature` (default) or `bugfix`. Say `create … as bugfix` to set Kind without a recommend ask. Bugfix design uses behaviour lists and a plain-language Cause instead of User journeys. Feature and bugfix Design both omit Work split — implementation phases invent packets.

Invoke the **spec** skill with `/spec`, or a thin peer slash skill beside it (`/spec-promote`, `/spec-implement`, and the other Shared/R1 (inventory complete) tokens). Peers share one workflow body under `skills/spec/`. Do not edit the skill to record progress. If your coding agent does not use slash commands, name the skill and the action in its own form, for example "use the spec skill: next".

Implement gives each phase fresh context when several are left. An agent with subagents uses one per phase. Without subagents, the skill offers a phase brief to paste into a new session, or stays in the current one. A pasted-brief session stops at `Reviewing`; say continue in another session to review it. The review always runs.

## Reading these docs

| Marker | Meaning |
| ------ | ------- |
| `[SUGGESTION: …]` | A draft. It is not accepted until the marker is removed |
| `> **Open:** QD1 (name)` / `QT1` / `Q1` | Points at an open question by home — `QDn` → `<slug>.design.md`, `QTn` → `<slug>.tech.md`, `Qn` → root `## Open questions` |
| `(advisory)` | A hint. The implementer may deviate, and records the deviation in the phase **Close-out** |

Binding: goals, rules, acceptance scenarios, Done when, Close, Gates, and field tables. Each **Lands in** line is the file contract. Medium and High implement sessions hard-stop on stale non-`new` Lands in paths or symbols before code. Review scores Diff vs Lands in, Rule-by-rule, Out of scope, Test assertion quality, and Close-out integrity; empty or tautological tests fail that point. A sketch next to the type it clarifies binds. **Approach** stays advisory when present. **Test plan** names new tests for executable phases; Done when stays verify-only. Executable behaviour under a Lands in line uses Gates owner `automated` with named committed tests — owner `agent` is for prose or observable layout/copy with Close-out evidence. Diagrams and optional Chalk wireframe HTML stay advisory.

IDs use a short name, for example `G1 (writing style)`: **G** goal, **R** rule (flat or scoped), **SL** slice, **D** decision, **QD** / **QT** / **Q** open question (Design / Tech / root), **S** suggested spec, **A2.1** acceptance scenario, **C1 / W1 / O1** audit findings. Scoped tech forms: `SL1 (short name)`, `SL1/R1 (short name)`, `Shared/R1 (short name)`; flat `R1 (short name)` stays valid for collapsed tech and historical logic. Search `G1 (` or `SL1/R1 (` to find citations (a plain `G1` also hits `G10`).

## Project conventions

Create, plan, and implement read **Project conventions** from the home tree README first. Before the technical spec exists, the agent may read the repo, and lookup then uses the root README only for empty `{{…}}` placeholders. After the technical spec exists, a package-tree README applies to **Lands in** paths under that package. Home stays author-chosen. Fill-conventions writes only the README under interview.

schema_version: 3

### Work items

This repo has no work-item system. Specs come from chat or free text. If a future id scheme appears, keep title, description, and acceptance criteria, and map each criterion to a goal **Source** line (for example `WI AC2`).

### Verify tiers

| Tier | Verify |
| ---- | ------ |
| Low | `/bin/sh skills/spec/scripts/validate spec_docs/<slug>/` |
| Medium | `/bin/sh skills/spec/scripts/validate spec_docs/<slug>/` |
| High | `/bin/sh skills/spec/scripts/validate spec_docs/<slug>/` |

Run from the repo root. Replace `<slug>` with the folder name under `spec_docs/`. No extra setup.

### Complexity hotspots

### Stack notes for spec docs

The skill reads this when filling `<slug>.tech.md` UI subsections (and historical tech siblings when present).

- **UI library:** none
- **Data access:** none
- **Validation:** none
- **Errors:** none
- **i18n:** none

### Documenting changes

- **Policy:** always when behaviour changes
- **Project docs:** `README.md` and related paths
- **Code docs:** none
- **Other markdown:** `spec_docs/README.md`, `skills/spec/templates/spec-docs-readme.md` when status lists, implement behaviour, multi-tree / free-home path wording, or conventions-by-touch wording change

### Other commands

| Task | Command | Notes |
| ---- | ------- | ----- |
| Update user skill | `./scripts/update-user-spec-skill.sh` | Copies `skills/spec` and the `skills/spec-*/` peers into an agent's skills directory. `--host cursor\|claude\|antigravity\|agents` or `--skills-dir`; default `cursor`. See `docs/hosts/` |
| Test the install script | `bash tests/update-user-spec-skill/run.sh` | Run when `scripts/update-user-spec-skill.sh` changes. Not in CI |
| Check schema version (maintainers) | `./scripts/check-schema-version.sh` | Equal-ok / `main + 1` and hop-or-ack on contract paths; this-repo CI only |
