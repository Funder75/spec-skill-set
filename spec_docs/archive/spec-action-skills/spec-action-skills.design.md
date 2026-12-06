# Spec action skills

## Proposal

- **What:** Give each major Spec action its own thin slash skill so authors can see and autocomplete the real verbs.
- **Why:** One catch-all skill hides the workflow and forces more typing than needed.

Today every stage hides behind `/spec` plus freeform words. Authors get thin peers such as `/spec_promote` and `/spec_implement` that still run the same shared workflow tree. Bare `/spec` stays for help and freeform asks.

## Out of scope

- Product rename or a new slash prefix (later; see `spec_docs/rebrand-naming.md`)
- Changing stage behaviour, gates, or validate rules
- Retiring or demoting bare `/spec` as the umbrella entry
- Host-agnostic install work beyond naming and documenting these peers
- Separate skill trees or duplicated stage files per action

## Goals and acceptance criteria

### G1 (peer discovery) — Each major action is a discoverable peer skill

- The skill list and slash autocomplete expose one peer per Infer action in the v1 set.
- An author can start that action by invoking the peer without inventing freeform wording.

### G2 (shared body) — Peers stay thin and share one workflow tree

- Peer skill files do not copy stages, templates, or validate.
- Invoking a peer runs the matching path in the shared `skills/spec/` tree.
- Bounds no longer forbid these peers as “one skill only.”

### G3 (umbrella stays) — Bare `/spec` still works for help and freeform

- `/spec` and `/spec help` keep today’s help behaviour.
- Freeform `/spec …` verbs still route when the author does not use a peer.

### G4 (docs align) — Ship docs list the peers next to `/spec`

- Project README, CONTRIBUTING, and `spec_docs` README name the peer slash skills.
- Docs still say peers share one workflow body.

## Users and context

- **Primary user:** Spec authors in Cursor who already use `/spec`
- **When:** Starting a stage from the skill list or slash autocomplete
- **Who may do this:** Anyone who can invoke project or user skills

## User journeys

### Experience and states

- **Surfaces:** Cursor skill list and slash autocomplete; chat after invoke
- **Layout regions:** n/a — discovery is the skill name and short description, not a layout change
- **Default / empty / error / permission:** Default is the peer list plus `/spec`. A mistyped peer fails the same way as any unknown slash skill. Missing plugin install is unchanged.
- **Copy notes:** Peer `name` values use underscore tokens (`spec_promote`, …). Descriptions name the action in plain words.

### Discover and run a stage peer

Starting point: An author wants a known stage without composing freeform `/spec` text.

1. They open slash autocomplete or the skill list.
2. They see peers for the major actions next to `/spec`.
3. They pick one peer (for example promote or implement).
4. The agent runs that shared-tree stage for the folder in context.

End state: The chosen stage is underway. The author did not need a freeform verb sentence.

Goes wrong when:

- A peer is missing from the list — G1 (peer discovery) fails.
- A peer runs different logic than `/spec` for the same verb — G2 (shared body) fails.

Covers: G1 (peer discovery), G2 (shared body)

### Keep using the umbrella

Starting point: An author wants help or a freeform ask.

1. They invoke `/spec` or `/spec help`.
2. They get today’s help or Infer routing for freeform text.

End state: Umbrella behaviour matches today’s skill.

Goes wrong when:

- Help or freeform routing breaks after peers ship — G3 (umbrella stays) fails.

Covers: G3 (umbrella stays)

## Constraints

- **Preserve:** Existing `/spec` help and freeform Infer routing must keep working.
- **Preserve:** Stage files under `skills/spec/stages/` stay the single source of stage behaviour.

## Decisions

### D1 (thin peers) — Peers are thin entry skills over one shared tree

- **Date:** 2026-12-06 · **Area:** packaging
- **Why:** Autocomplete and a clear action list without duplicating stages.
- **Rejected:** Separate skill trees per action

### D2 (umbrella kept) — Keep `/spec`; do not rebrand in this spec

- **Date:** 2026-12-06 · **Area:** scope
- **Why:** Discovery can ship without renaming the product or retiring the umbrella.
- **Rejected:** Retire bare `/spec`; fold rebrand prefix into this work

### D3 (full peer set) — Ship peers for the full Infer action map in v1

- **Date:** 2026-12-06 · **Area:** scope
- **Why:** Partial coverage would still hide many actions behind freeform text.
- **Rejected:** Smaller first cuts (todo-only or promote/implement/next only)

### D4 (underscore tokens) — Peer slash names use `spec_*` underscores

- **Date:** 2026-12-06 · **Area:** naming
- **Why:** Matches the todo examples and keeps a clear Spec family prefix.
- **Rejected:** Waiting on rebrand prefix; hyphen-only tokens as the v1 default

### D5 (auto_continue peer) — One peer arms session auto-continue

- **Date:** 2026-12-06 · **Area:** naming
- **Why:** Authors need a discoverable entry for the existing session auto-continue mode (chain soft stops until ready to implement). The product already says “auto-continue”; bare `auto` reads like a full autopilot and fights Bounds.
- **Rejected:** `spec_next_auto` + `spec_promote_auto` twins; bare `spec_auto`; collapsing `spec_next` into `spec_promote` (`next` names the gate and asks; `promote` runs the advance)

## Notes

- **Peer inventory.** v1 peers: `spec_explore`, `spec_create`, `spec_create_epic`, `spec_fill_conventions`, `spec_update`, `spec_promote`, `spec_next`, `spec_auto_continue`, `spec_implement`, `spec_archive`, `spec_audit`, `spec_linear_sync`, `spec_bootstrap`, plus existing `spec`.
- **Source todo.** Taken from `spec_docs/todos.md` (stage-named skills / autocomplete).
