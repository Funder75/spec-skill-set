# Diff-only Tech updates — implementation plan

Phases for [diff-only-tech-updates.spec.md](./diff-only-tech-updates.spec.md).

**Status values:** `Not started` · `Started` · `Reviewing` · `Awaiting sign-off` · `Done` · `Deferred` · `Blocked`

## Progress overview

| Phase | Status | Name | Tier | Close | Depends on | Combinable with |
| ----- | ---- | ------ | ---- | ----- | ---------- | --------------- |
| **1** | Done | Diff-default Tech guidance | Low | automated | — | — |

## Phase 1 — Diff-default Tech guidance

**Tracker phase:** n/a

**Goal:** tech-specs and writing-style state that the diff is the default Tech change awareness, and forbid a mandatory changelog or second “what changed” pointer.

**Covers:** G1 (diff awareness), G2 (no changelog), R1 (diff default), R2 (no changelog section), R3 (no second pointer), R4 (scope), D1 (diff only)

**Read first:**

- [diff-only-tech-updates.spec.md › Technical notes › Rules](./diff-only-tech-updates.spec.md#rules)
- [diff-only-tech-updates.spec.md › D1 (diff only)](./diff-only-tech-updates.spec.md#d1-diff-only--diff-is-the-only-default-what-changed-surface)

**Tier:** Low — settled MUST / MUST NOT prose in two known files; D1 (diff only) already chose the surface

**Close:** automated

**Not in this phase:** Agent-note markup (S7 (agent notes)); plan closeness (S8 (code-close plan)); lean handoff (S9 (lean handoff)); Present? / Progress / Flow contracts (S4 (promotion contract), S5 (tech flow)); rewriting historical folders that already keep a changelog; project Documenting changes outside Tech habit

**Deliverables:**

- `skills/spec/stages/tech-specs.md` — extend: diff is default change awareness for Tech sibling / folded Technical notes edits; MUST NOT require or invent Changelog / History on emit or update
- `skills/spec/writing-style.md` — extend: Tech change-awareness note forbids a second “what changed” surface by default; point authors at the diff

**Approach** (advisory):

1. In `tech-specs.md`, add a short Change awareness (or equal) note near Writing / Update. State R1 (diff default). Forbid mandatory Changelog / History on emit or update (R2 (no changelog section)).
2. In `writing-style.md`, under Tech (or a short Change awareness note), forbid inventing another lean “what changed” pointer beyond the diff by default (R3 (no second pointer)). Cite D1 (diff only).
3. Do not add Changelog / History sections to logic, contracts, or UI template seeds.

**Do:**

```text
Tech edits → read the diff by default
Emit / update → no mandatory Changelog / History
writing-style → no second lean “what changed” pointer
```

**Do not:** Add a History section to tech templates; invent a lean pointer that duplicates the diff; rewrite project Documenting changes outside this skill.

### Acceptance scenarios

- [x] **A1.1 — Diff is default Tech change awareness**
  - Journey: —
  - Check: agent
  - Given `skills/spec/stages/tech-specs.md` after this phase
  - When a maintainer looks up how to see what changed in Tech
  - Then the stage says reading the diff is the default change awareness for Tech siblings and folded Technical notes

- [x] **A1.2 — No mandatory Tech changelog**
  - Journey: —
  - Check: agent
  - Given `skills/spec/stages/tech-specs.md` after this phase
  - When promote or update guidance is read
  - Then it MUST NOT require or invent a Changelog, History, or “what changed” section on Tech emit or update

- [x] **A1.3 — Writing style forbids a second pointer**
  - Journey: —
  - Check: agent
  - Given `skills/spec/writing-style.md` after this phase
  - When an author would add a lean “what changed” surface besides the diff
  - Then writing style forbids that by default and points at the diff (D1 (diff only))

### Done when

- [x] Tier verify passes (Project conventions in `spec_docs/README.md`)
- [x] A1.1–A1.3 pass with Close-out evidence paths

### Gates

| Check | Owner | Evidence |
| ----- | ----- | -------- |
| Low verify (`validate` on this folder) | automated | Close-out command result |
| A1.1–A1.3 | agent | Close-out note + tech-specs / writing-style paths |

**Ask-before:** —

### Close-out

- Verified:
  - Low verify: pass — `/bin/sh skills/spec/scripts/validate spec_docs/diff-only-tech-updates/` (exit 0)
  - A1.1: pass — `skills/spec/stages/tech-specs.md` › Writing › Change awareness states diff is default for Tech siblings and folded Technical notes (R1 (diff default))
  - A1.2: pass — same section MUST NOT require or invent Changelog / History / “what changed” on emit or update (R2 (no changelog section)); no History added to logic/contracts/ui seeds
  - A1.3: pass — `skills/spec/writing-style.md` › Tech change awareness forbids a second lean pointer and cites D1 (diff only) / R3 (no second pointer)
- Deviations: —
- Follow-ups: —
- Blocked: —
- Ran while awaiting: —
