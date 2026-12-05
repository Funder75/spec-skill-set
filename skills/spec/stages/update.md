# Update

Apply pending schema hops to active feature/bugfix folders and project-settings stamps only (G3 (update action), Shared/R3 (active targets only), SL3 (update action)). Explicit ask only — open this stage from [SKILL.md](../SKILL.md) › Infer when the author says `/spec update`, `update specs`, or a clear equivalent (SL3/R1 (route update)).

MUST NOT run as a silent side effect of create, promote, implement, or archive. MUST NOT invent hop blocks in [UPDATE_CHANGES.md](../UPDATE_CHANGES.md). MUST NOT put maintainer CI, check scripts, or project-rule process in this consumer stage (D4 (product vs maintainer)).

## When

The author asked to update one active slug, or all active folders in a named tree plus that tree’s settings stamp (SL3/R3 (target selection)). Do not run this as part of `/spec next` unless they confirmed an update offer. Do not bootstrap a missing tree.

## Preconditions

1. Resolve skill-root (directory that contains `SKILL.md` and `stages/`). Read [SCHEMA_VERSION](../SCHEMA_VERSION) (plain integer). If unreadable, reject update — no writes (SL3 Errors).
2. Open [UPDATE_CHANGES.md](../UPDATE_CHANGES.md) for hop blocks. While the catalog has no blocks and every target is already at the current integer, list an empty pending set, then stop after confirm or after a stamp-only restamp when SL1/R3 (missing means one) still needs a stamp.
3. Resolve targets (below). Refuse named archive paths. NEVER walk or rewrite `archive/` (Shared/R3 (active targets only), SL3/R3 (target selection)).

## Target selection

**Scopes (SL3/R3 (target selection)):**

| Scope | What to resolve |
| ----- | --------------- |
| One active slug | That folder’s full path `…/spec_docs/<slug>/` (not under `archive/`) |
| All active in a named tree | Every active feature/bugfix folder under that tree’s `…/spec_docs/` (direct children only; skip `archive/`), plus that tree’s Project conventions settings stamp |

**Path identity (R3 (path identity)).** When only one tree exists, root `spec_docs/<slug>/` is enough. When more than one tree exists and the author gives only a bare slug that collides, ask which full path before continuing. Do not invent a home.

**Refuse.** A path under any tree’s `archive/` → reject; no writes. Epics (`<slug>.epic.md` with no progressive root) are not folder stamp targets (Shared/R2 (stamp read)).

**Pre-model (Shared/R3 (active targets only), D9 (pre-model detect)).** Treat a folder as pre-model when it lacks a progressive root (`<slug>.md`) or quiet-Design markers for current shape. Report it and skip — do not invent a bridge (D2 (post-branch only)). Missing `schema_version` alone on an otherwise current-shaped root is **not** pre-model (Shared/R2 (stamp read), SL1/R3 (missing means one)).

## Effective stamp

For each active folder target:

1. Read frontmatter `schema_version` on `<slug>.md` (Shared/R2 (stamp read)).
2. When the key is missing on a current-shaped root, effective stamp is baseline **1** (SL1/R3 (missing means one)). MAY write `schema_version: 1` when applying the first hop or when restamping after a no-op hop list that still needs a stamp.
3. MUST NOT treat missing stamp alone as a pre-model bridge signal.

For a tree’s settings stamp: read the plain `schema_version: <n>` line under that tree’s README **Project conventions** (D5 (settings stamp)). When the line is missing or still a placeholder and a settings hop (or settings restamp) applies, write the integer line there — not README YAML frontmatter.

## Pending hops

Pending hops for a target are catalog blocks whose start integer is ≥ the target’s effective stamp and whose end integer is ≤ the skill’s `SCHEMA_VERSION` (SL2/R3 (pending hops)).

- Apply pending hops in ascending order, one integer at a time.
- MUST NOT skip a hop in the middle of the chain.
- Mid-chain hop missing in the catalog → reject; stop; no further writes for that chain (SL3 Errors).

## Workflow

**In short:** Resolve targets → list pending → confirm → apply in order → restamp → validate touched active folders (SL3/R2 (confirm then apply)).

1. **List pending (no writes).** For each resolved target, compute effective stamp and pending hops. Present the list in chat (target path, effective stamp, hop headings). Include pre-model skips as report-only. Fixed-choice asks when available; lettered chat otherwise ([SKILL.md](../SKILL.md) › Fixed-choice asks).
2. **Confirm.** Wait for author confirm before any hop write or restamp. Without confirm, stop with no writes (SL3/R2 (confirm then apply)).
3. **Apply hops in order.** For each hop, follow that block’s Detect / Change — specs / Change — settings / Human stops / Done when. When **Human stops** is not `—`, pause, ask, then resume or abort. Abort leaves already-written hops as written; do not invent a rollback.
4. **Restamp.** After the chain for a target finishes (including an empty pending list that still needs a missing stamp), set that target’s stamp to the skill’s current `SCHEMA_VERSION` (folder frontmatter or settings line).
5. **Validate.** For each touched **active folder**, resolve `<skill-root>/scripts/validate` (skill-root is the directory that contains `SKILL.md` and `stages/`) and run it on that folder’s full path. Settings-only hops MAY restamp the README line without validating a folder (SL3/R2 (confirm then apply)). On validate fail: report fail; leave stamps as written; do not invent a fix (SL3 Errors).

## Bounds

- MUST NOT walk or rewrite `archive/`.
- MUST NOT bridge pre-model folders.
- MUST NOT run from create, promote, implement, or archive as a side effect.
- MUST NOT author new hop blocks or bump `SCHEMA_VERSION` in this stage.
- MUST NOT describe maintainer CI / check / project-rule process here.
