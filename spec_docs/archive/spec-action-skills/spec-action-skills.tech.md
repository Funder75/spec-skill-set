# Spec action skills — technical

Technical surface for **spec-action-skills**. [spec-action-skills.design.md](./spec-action-skills.design.md) owns scope, non-goals, journeys, and decisions; cite them in full form (`see D1 (thin peers)`). Do not restate those Design-owned facts here.

## Shared

Binding peer inventory and slash-token rules that thin peers and ship docs both use.

> **Agent — Mirror:** `skills/spec/SKILL.md` frontmatter (`name`, `description`, `disable-model-invocation`). Peer files keep the same Cursor skill metadata shape; only `name` and `description` change per peer.

> **Agent — Update callers:**
>
> - `scripts/update-user-spec-skill.sh` — sync peer skill folders when present (see SL1/R4 (user skill sync))
> - `.cursor-plugin/plugin.json` › `skills` — already `./skills/`; do not narrow it to a single folder
> - `skills/spec_promote/SKILL.md` › body — when Stage detection or `/spec next` promote offers change, keep SL1/R2 (promote routes by progress) in sync (pointer, not a second doctrine)
> - `spec_docs/README.md` › Project conventions › Other commands › Update user skill — when peer sync ships, note peers beside the umbrella copy (see SL3/R3 (spec docs readme))

### Rules

#### Shared/R1 (inventory complete)

**Lands in:** `skills/` › peer folders (new) — see inventory table below

- v1 MUST emit exactly the peer tokens in the inventory table, plus keep existing `skills/spec/` (`name: spec`). See G1 (peer discovery) and D3 (full peer set).
- MUST NOT omit a listed peer from the plugin skills tree.
- MUST NOT add brainstorming, planning, or TDD peers outside this inventory. See D1 (thin peers).

| Peer token | Infer / stage entry | Stage file (or home) |
| ---------- | ------------------- | -------------------- |
| `spec_explore` | explore | `stages/explore.md` |
| `spec_create` | create (feature / bugfix) | `stages/create-spec.md` |
| `spec_create_epic` | `create epic` | `stages/create-spec.md` › Write branch by Kind |
| `spec_fill_conventions` | fill conventions | `stages/fill-conventions.md` |
| `spec_update` | `/spec update` | `stages/update.md` |
| `spec_promote` | promote (Progress-routed) | `stages/tech-specs.md` or `stages/plan.md` |
| `spec_next` | next | `SKILL.md` › Stage detection (no stage file until confirm) |
| `spec_auto_continue` | session auto-continue (arm + chain) | `SKILL.md` › Infer › Session auto-continue / Stage detection › Session auto-continue |
| `spec_implement` | implement / continue | `stages/implement.md` |
| `spec_archive` | archive | `stages/implement.md` › Archive |
| `spec_audit` | audit / review spec | `stages/audit.md` |
| `spec_linear_sync` | linear sync | `stages/linear-sync.md` |
| `spec_bootstrap` | Bootstrap home tree | `stages/create-spec.md` › Bootstrap (via `SKILL.md` › Bootstrap) |

> **Agent — Local choice:** Folder for each peer is `skills/<peer token>/` with a single `SKILL.md`. Plugin discovery uses `.cursor-plugin/plugin.json` › `"skills": "./skills/"`, so sibling folders under `skills/` are enough. No plugin.json per-peer list.

#### Shared/R2 (underscore tokens)

**Lands in:** each peer `SKILL.md` › frontmatter `name`

- Frontmatter `name` MUST equal the peer token in Shared/R1 (inventory complete). See D4 (underscore tokens).
- Descriptions MUST name the action in plain words (see G1 (peer discovery) journey copy notes). MUST NOT invent a second slash family or rebrand prefix in this work. See D2 (umbrella kept).

### Data shapes

#### PeerSkillFrontmatter

**Lands in:** `skills/<peer>/SKILL.md` — new; mirror `skills/spec/SKILL.md` frontmatter

Cursor skill metadata for one peer entry.

| Field | Type | Required | Validation | Source |
| ----- | ---- | -------- | ---------- | ------ |
| `name` | string | yes | Exact peer token from Shared/R1 (inventory complete) | Design inventory |
| `description` | string | yes | Plain-language action; use stubs below | Stubs table |
| `disable-model-invocation` | boolean | yes | MUST be `true` | Mirror umbrella |

```yaml
---
name: spec_promote
description: >-
  Promote a spec folder to technical specs or implementation phases
  (routes by Progress). Thin entry over the shared skills/spec tree.
disable-model-invocation: true
---
```

> **Agent — Local choice:** v1 `description` stubs (edit for tone only; keep the action clear):

| Peer token | description stub |
| ---------- | ---------------- |
| `spec_explore` | Decide whether an ask needs a spec folder (read-only). |
| `spec_create` | Create or resume a feature or bugfix design folder. |
| `spec_create_epic` | Create an epic overview (suggested specs and tasks). |
| `spec_fill_conventions` | Fill or update Project conventions in a spec_docs README. |
| `spec_update` | Apply pending schema hops to active spec folders. |
| `spec_promote` | Promote to tech specs or implementation phases (by Progress). |
| `spec_next` | Name the next spec gate and ask before continuing. |
| `spec_auto_continue` | Arm session auto-continue and chain until ready to implement. |
| `spec_implement` | Implement the next open phase (or continue). |
| `spec_archive` | Archive a finished spec folder after confirmation. |
| `spec_audit` | Read-only audit or review of a spec folder. |
| `spec_linear_sync` | Create or repair Linear tracker links for a folder. |
| `spec_bootstrap` | Bootstrap a missing spec_docs tree README and archive. |

## SL1 (thin peers)

Thin peer `SKILL.md` files that discover and route into the shared workflow tree. Leaves Bounds / Help edits to SL2 (umbrella allow) and author-facing lists to SL3 (ship docs).

Each peer is a discovery shell. It does not own stage behaviour.

### Rules

#### SL1/R1 (redirect only)

**Lands in:** `skills/<peer>/SKILL.md` › body · **new**

- Peer body MUST instruct the agent to read `../spec/SKILL.md` (shared tree) and run the matching Infer / Stage detection path for that peer. See G2 (shared body) and D1 (thin peers).
- Peer body MUST name the stage file or Stage detection home from Shared/R1 (inventory complete).
- MUST NOT copy `stages/`, `templates/`, `scripts/validate`, or checklist files into the peer folder.
- MUST NOT redefine gates, Progress, or validate rules. See Design Out of scope.

> **Agent — Local choice:** Keep peer body under about 40 lines. Prefer: frontmatter; one-line purpose; “read shared skill”; pinned Infer / stage pointer; “folder context from the chat / @ path, same as `/spec`”.

#### SL1/R2 (promote routes by progress)

**Lands in:** `skills/spec_promote/SKILL.md` › body · **new**

- `spec_promote` MUST use the same Stage detection home as `/spec` (Progress / `tech` from the progressive root; epic check first). It MUST NOT invent a third promote path.
- When there is no `spec_docs` tree / tree README yet → stop with Stage detection’s “no spec yet” wording. MUST NOT bootstrap from this peer.
- Common happy path (same as `/spec next` promote offers):
  - When `<slug>.epic.md` is present → refuse with Stage detection epic Refusal (do not open tech-specs or plan). See G3 (umbrella stays) / shared refuse gates.
  - When `<slug>.tech.md` is missing and root `tech` is `pending` or `skipped` (or the `tech` key is absent on an older root) → run promote to tech specs (`stages/tech-specs.md`), including when `progress` is already `plan` or later (shared skill leaves Progress unchanged after that write).
  - Else when `progress: design` → run promote to tech specs (`stages/tech-specs.md`)
  - Else when `progress: tech` → run promote to implementation phases (`stages/plan.md`)
  - Else when `progress: plan` or later and tech is already emitted → refuse with Stage detection next-step wording (implement / archive as appropriate)
- Any other Progress / `tech` / file combo → follow shared Stage detection / Infer for that folder (same refuse or resume as `/spec`); do not invent peer-only branches.
- “Tech file missing” means no `<slug>.tech.md` on disk. It does not mean a missing progressive root alone — if the root is missing, follow shared create/resume rules before promote.
- MUST NOT run both promote stages in one invoke unless session auto-continue is already armed by the author and open-questions rules allow chaining (shared skill owns that mode).

> **Agent — Local choice:** Design lists one `spec_promote` peer for the Infer promote family. The peer body is a thin pointer into Stage detection — keep the happy-path bullets short; defer fall-throughs to the shared skill.

#### SL1/R3 (bootstrap peer)

**Lands in:** `skills/spec_bootstrap/SKILL.md` › body · **new**

- `spec_bootstrap` MUST run `SKILL.md` › Bootstrap for the chosen (or default) home tree — copy tree README template, archive keep, conventions Fixed-choice — without inventing a second bootstrap doctrine.
- When that tree’s `README.md` already exists → stop after saying the tree is already bootstrapped. MUST NOT re-copy the README template over an existing file.
- When the author already has a tree README and only wants conventions, prefer pointing them at `spec_fill_conventions` rather than duplicating fill-conventions inside bootstrap.

> **Agent — Local choice:** When the tree README already exists, always name `spec_fill_conventions` as the next step for conventions — do not invent a placeholder-scan gate in the peer.

#### SL1/R4 (user skill sync)

**Lands in:** `scripts/update-user-spec-skill.sh` › peer discovery + sync (extend)

- After syncing the umbrella `skills/spec` tree as today, the script MUST discover sibling directories `skills/spec_*/` next to `skills/spec` in the checkout (folder name equals peer token; each must contain `SKILL.md`).
- For each discovered peer, sync that folder’s files into `$HOME/.cursor/skills/<peer>/` (create the peer folder if missing), using the same copy / orphan-ask behaviour as the umbrella sync.
- On the default destination path (destination omitted), for each Agent Store root that already has `…/files/skills/spec`, also sync each peer into sibling `…/files/skills/<peer>/` (create that peer folder if missing). Skip Agent Store roots that have no `skills/spec`.
- Identity check per peer: warn when destination frontmatter `name` is not the folder’s peer token. MUST NOT rewrite skill content.
- Peer discovery runs when destination is omitted — including when only a custom `[source]` is passed (discover peers next to that source’s parent `skills/` tree). When both `[source]` and `[destination]` are explicit, keep today’s single-tree umbrella behaviour only (source must remain a `skills/spec` tree with `stages/` and `templates/`); do not peer-discover.
- Plugin-local installs under `~/.cursor/plugins/local/…` already load `./skills/` as a whole; that path needs no script change.

> **Agent — Preserve:** Default umbrella source remains `skills/spec`. Peer sync is additive sibling copies, not a merge into `skills/spec`.

> **Agent — Local choice:** First-run Agent Store peer folders are created beside an existing `skills/spec` in that store — same usefulness as creating `~/.cursor/skills/<peer>/`.

#### SL1/R5 (auto_continue peer)

**Lands in:** `skills/spec_auto_continue/SKILL.md` › body · **new**

- `spec_auto_continue` MUST arm session auto-continue for this run (same mode as clear “auto-continue” / “keep going until ready to implement” wording on `/spec next`, promote, or resume) and then chain from the named folder’s current Progress under shared Stage detection › Session auto-continue. See D5 (auto_continue peer).
- MUST follow the shared open-questions halt, cold-reader ask-person halt, and stop-before-implement rules. MUST NOT implement or archive under this peer.
- When the folder is already ready to implement → report that next step and MUST NOT chain, implement, or archive (same as shared mode).
- When any open question remains → stop, list each item, and MUST NOT soft-promote-confirm past them.
- When `<slug>.epic.md` is present → refuse with Stage detection epic Refusal (epics have no pre-implement runway).
- MUST NOT invent a second chaining doctrine, durable frontmatter flag, or stage file for this peer. Shared skill owns the mode.
- On ordinary create / create-spec-for in the same run: if this peer already armed the mode, MUST NOT ask the create Fixed-choice again (shared Infer rule).

> **Agent — Local choice:** Peer body pins Infer › Session auto-continue (clear wording) and Stage detection › Session auto-continue. Folder context same as `/spec`. Keep under ~40 lines like other peers.

### Interfaces

#### Peer skill invoke

- **Kind:** command · **Lands in:** `skills/<peer>/SKILL.md` › frontmatter `name`
- **Command or route:** `/<peer token>` (Cursor slash skill)
- **Flags:** n/a
- **Environment:** n/a
- **Parameters:** folder / slug from chat context (same as `/spec`)
- **Exit or status:** n/a
- **Format markers:** n/a
- **Payload:** Author message after the slash skill; optional `@…/<slug>.design.md` or folder path
- **Side effects:** Same as the shared stage for that peer (writes only when that stage writes)

## SL2 (umbrella allow)

Shared-tree Bounds and Help so peers are allowed and the umbrella stays. Leaves peer file bodies to SL1 (thin peers).

### Rules

#### SL2/R1 (bounds peers allowed)

**Lands in:** `skills/spec/SKILL.md` › Bounds · **One skill** (replace)

- Replace the Bounds bullet that forbids peer skills with wording that:
  - MUST keep adaptations inside the shared `skills/spec/` tree (stages, templates, validate, checklists)
  - MUST allow the thin peer entry skills listed in Shared/R1 (inventory complete)
  - MUST NOT allow separate skill trees or duplicated stage files per action. See G2 (shared body) and Design Out of scope
- Keep **No surprise SCM** and **No auto pipeline** unchanged unless a later spec owns them.

#### SL2/R2 (help names peers)

**Lands in:** `skills/spec/SKILL.md` › Help (extend)

- Help (tree README missing path and any peer-aware blurb) MUST mention that slash peers exist beside `/spec` and that they share one workflow body. See G3 (umbrella stays) and G4 (docs align).
- MUST NOT paste the full inventory table into Help. Cite Shared/R1 (inventory complete) / Design Notes, or point at project README after SL3 (ship docs) ships.
- Bare `/spec` and `/spec help` behaviour MUST stay. Freeform `/spec …` Infer routing MUST stay. See G3 (umbrella stays) and D2 (umbrella kept).

> **Agent — Preserve:** Infer table rows and Stage detection stay the routing canon. Peers do not get a second Infer table.

## SL3 (ship docs)

Author-facing lists of peer slash skills next to `/spec`. Leaves skill file contents to SL1 (thin peers) and Bounds to SL2 (umbrella allow).

### Rules

#### SL3/R1 (readme lists peers)

**Lands in:** `README.md` › invoke / Main actions (extend)

- Project README MUST list the peer slash skills (tokens from Shared/R1 (inventory complete)) next to `/spec`. See G4 (docs align).
- MUST say peers are thin entries over the shared `skills/spec/` workflow body.
- MUST NOT claim a product rename or a new slash prefix. See D2 (umbrella kept) and Design Out of scope.

#### SL3/R2 (contributing peers)

**Lands in:** `CONTRIBUTING.md` › Try skill changes live (extend)

- CONTRIBUTING MUST mention peer skills under `skills/spec_*/` and that local plugin reload exposes them with the umbrella.
- User-skill path notes MUST mention `scripts/update-user-spec-skill.sh` syncs peers after SL1/R4 (user skill sync).

#### SL3/R3 (spec docs readme)

**Lands in:** `spec_docs/README.md` › How to use (extend); `spec_docs/README.md` › Other commands › Update user skill (extend)

- `spec_docs` README MUST name the peer slash skills beside `/spec` and repeat that peers share one workflow body. See G4 (docs align).
- The Other commands › Update user skill row MUST note that the script also syncs discovered `skills/spec_*/` peers after SL1/R4 (user skill sync) — not umbrella-only.
- When `skills/spec/templates/spec-docs-readme.md` carries the same How-to-use invoke line, update that seed in the same change so new trees stay aligned (Documenting changes).
