# Product naming (open working note)

**Status:** Open. This is a working document for exploring product name, slash prefix, and positioning — not a decision and not a spec.

**Use:** Capture criteria, rejected lanes, collision findings, and active candidates. Update in place as we learn. When a name is chosen, promote a real rebrand spec/todo and retire or archive this note.

**Related:** `todos.md` › Rebrand (pointer only). Provisional Specmill promotion-scope notes live below under candidates, not as accepted scope.

---

## What we are naming

Repo-canonical, stage-gated **spec-to-code workflow and execution harness** for AI coding agents (design → tech → plan → implement → archive), with human review/Close and agent-aligned execution.

Working repo / skill today: `spec-skill-set`, `/spec`.

Rough positioning (name-agnostic):

- Stage-gated specification workflow and execution harness for AI coding agents.
- Move from rough concept to verified implementation without losing control of the codebase.
- Explicit, reviewable stages; catch design flaws upstream; keep autonomous coding aligned with decisions.

---

## Criteria (draft)

A good name should:

- Be **ownable** (search/GitHub/npm/domain not dominated by a near-neighbor in agent/SDD tooling)
- Support a **short slash prefix** (roughly 3–6 chars, autocomplete-friendly) that is **always recognisable as this skill family**
- Evoke **control / shaping / precision / steered process**, not “AI writes while you disappear”
- Be sayable in: *“run this through ___ before implement”*
- Stay distinct from OpenSpec, Spec Kit, SpecForge, SpecRail, Jig, AgentRail, Rudder, ReSpec (W3C), etc.
- Stay **host-agnostic** in name and positioning (“AI coding agents,” not Cursor-locked)

Prefer **clear and ours** over **clever and contested**.

### Settled (from open questions)

| # | Settled |
| - | ------- |
| 1 | **No Spec signal required.** Leaving Spec* is fine if the metaphor/name is stronger. Specmill is not privileged for containing “Spec.” |
| 3 | **Short prefix matters a lot.** Invented or shortened forms are OK when memorable and clear; every command should read as belonging to the same skill (`/<prefix>-create`, `/<prefix>-implement`, …). Opaque-short beats long-readable when those conflict. |
| 4 | **Agent-agnostic.** Name and positioning must not lock to Cursor (see `todos.md` › Agent-agnostic). |

---

## Crowded neighborhoods (avoid as primary hunt lanes)

These semantic areas are heavily claimed by adjacent tools. Hunting only here produces frustration and collisions:

| Lane | Why it’s burned |
| ---- | ---------------- |
| Spec* compounds | OpenSpec, Spec Kit, SpecForge, SpecRail, ReSpec (W3C), cospec (multiple), … — and we do **not** need a Spec signal anyway |
| Rail / Jig / Forge | SpecRail, CodeRail, AgentRail, Jig (agent harnesses), SpecForge |
| Ghost / stealth coder | Interview-cheating / invisible assistants |
| Hold / stop / gate-as-pain | Reads as friction to the coder; wrong emotional sell |
| Rudder / Helm | Rudder = major agent harness; Helm already skipped earlier |

Leaving Spec* is the default freedom now. A Spec* name only wins if it still clears collisions and beats non-Spec options on the other criteria.

---

## Feeling directions

### Wanted associations

- Ritual / canon (stages as a known sequence; repo artifacts as authority)
- Precision
- Coordinator, harness, refinement, controlled, driven, steering
- Accessible metaphors (everyday English > exotic shop jargon)

### Rejected associations (so far)

| Feeling / name class | Why rejected |
| -------------------- | ------------ |
| Hold / stop / holdpoint | Coder pain; wrong product emotion |
| Promptbook | Sounds like “how to write prompts,” not stage ritual |
| Collet / Datum (and similar exotic machining) | Too far from source; too explain-y |
| Ghostwriter / Ghost Coder | Autonomy/invisibility metaphor fights human control story; also taken/toxic |
| Gate / gated as the brand | Still friction-coded next to hold/stop |
| Harness / Driven alone as the product name | Category words; hard to own |

---

## Collision log (checked)

Update this table when re-checking. “Taken” means hard collision in our category or toxic overlap — not a legal trademark opinion.

| Candidate | Result | Notes |
| --------- | ------ | ----- |
| Ghost Coder | **Dead** | ghostcoder.app = stealth AI interview assistant; toxic + same AI+coding lane |
| reSpec / ReSpec | **Dead** | W3C ReSpec (`respec.org`, npm `respec`) owns “write technical specs”; also other ReSpec/Re:Spec products |
| cospec / CoSpec | **Dead** | cospec.io (agent sandbox infra); npm `cospec` (spec create/execute/archive skills); `@aligned-team/cospec` (OpenSpec wrapper); “co-spec” as SDD jargon |
| Rudder | **Dead** | rudderhq.dev — local agent harness / coordination product |
| Signoff | Burned nearby | frankekn/Signoff — signoff layer for coding agents |
| Jig | Burned nearby | Multiple agent “jig” harness/skill products |
| SpecForge / SpecRail / AgentRail / CodeRail | Burned nearby | Direct SDD/agent-workflow neighbors |
| Hone / Steward / Marshal | Burned nearby | Existing agent skills / tools |
| Coldread as brand | Avoid | Keep cold-reader as a *feature*; cold-read-spec skill already exists |
| Kerf / Datum-as-CAD | Avoid | CAD products; wrong collision class if we stay metaphor-only |

---

## Candidate scratchpad

Not a shortlist vote. Capture reactions and open questions.

### Specmill (working title only)

- **Idea:** Spec + mill (precision shaping / CAD-to-code machining).
- **Slash sketch:** `/smill-*` (5 chars).
- **Pros:** Precision metaphor; `/smill-*` is short and family-clear; likely freer than Ghost/reSpec/cospec.
- **Cons:** Spec* neighborhood (and Spec signal is no longer a requirement); “mill” may feel colder than ritual/steer metaphors; easy to over-weight because it’s familiar.
- **Status:** Provisional working title for docs that already say Specmill — **not accepted as final.** Compete on equal footing with non-Spec names.

Draft promotion thoughts *if* Specmill won (do not treat as decided scope):

- Plugin display name Specmill; skills split under `/smill-*` (explore, create, promote, plan, implement, next, archive, …).
- Artifact naming sketch: `<slug>.smill.md` vs keep current extensions — open.
- Alias one release (`/spec`) vs hard cut — open.
- Repo rename vs brand-only — open.
- Provisional copy:
  - Logline: Specmill — Stage-gated specification workflow and execution harness for AI coding agents.
  - Hook: Move from rough concept to verified implementation without losing control of your codebase. …
  - Oneliner: Specmill — repo-canonical, stage-gated spec-to-code workflow and execution harness for AI coding agents.

### Active metaphor shortlist (post-filter)

Aligned with ritual/canon + precision + steer/harness/refine; pain-words and exotic jargon removed.

| Name | Feeling | Notes / open questions |
| ---- | ------- | ---------------------- |
| Course | Steered path through stages | Common word — may need compound or strong prefix |
| Bearing | Steering + precision | Direction you hold; slightly abstract? |
| Rein | Steering / control | Soft; reign/rein confusion |
| Rig | Harness | Short `/rig-*`; generic echoes (sailing, oil rig) |
| Temper | Refinement | “Temper the spec” — verb clarity? |
| Gauge | Precision / readiness measure | Many non-agent “gauge” tools |
| Charter | Canon / binding authority | Legal/corporate tone? |
| Score | Ritual canon + graded stages | Music vs grading double meaning |
| Caliber | Precision quality | caliber/calibre; brand-y |
| Conductor | Coordinator of stages | Longer; orchestra metaphor |

**Deep-check next:** pick 2–3 that survive the spoken test *“run this through ___ before implement,”* then re-check domains / npm / GitHub / slash collisions.

### Earlier ideas (parked or rejected)

| Name | Status |
| ---- | ------ |
| Ghost Coder | Rejected — taken + wrong metaphor |
| reSpec | Rejected — W3C collision |
| cospec | Rejected — multiply taken in our lane |
| Holdpoint | Rejected — pain association |
| Promptbook | Rejected — prompt-guide reading |
| Collet / Datum | Rejected — too exotic / far from source |

---

## Open questions

1. ~~Must the name keep a Spec signal?~~ → Settled: no. See Criteria.
2. Which 2–3 active shortlist names (or new non-Spec metaphors) survive saying them out loud — and yield a short, memorable, family-clear prefix?
3. ~~Opaque-short vs long-readable prefix?~~ → Settled: short + family-recognisable; invent/shorten OK. See Criteria.
4. ~~Agent-agnostic?~~ → Settled: yes. See Criteria.
5. When chosen: plugin id, repo name, artifact extension (`.spec.md` vs new), and `/spec` alias policy.

---

## How to continue

1. Bias the hunt **away from Spec***; score candidates on metaphor + short brandable prefix.
2. React to the active shortlist (keep / kill / add); invent prefixes early (`/<x>-implement` test).
3. Deep-check survivors; append to Collision log.
4. Draft logline + slash map only for names still standing (host-agnostic copy).
5. Choose → write rebrand promotion scope → promote implementation work from `todos.md`.
