# Spec docs

Planning documents for this repo. One folder per feature spec. The spec workflow skill reads **Project conventions** below when it needs a project fact. It does not use the rest of this file as its process.

| Path | Role |
| ---- | ---- |
| `<slug>/` | Active spec or epic. Start at `<slug>.spec.md`, or at `<slug>.epic.md` for an epic |
| `<slug>/<slug>.spec.md` | Stakeholder Design overview (scope, journeys / behaviour lists, Kind; epic link when a child). Lean new emits omit Progress, Depth, and Doc index. Linear FKs (`work_item`, URLs) live in YAML frontmatter |
| `<slug>/<slug>.gate.md` | Folder gate after the first Progress write: Kind, epic when applicable, `Progress`, and `Depth`. Created at Tech promote (standard/full) or when lite sets `Progress: plan`. No phase status; no Doc index / Present? yet |
| `<slug>/<slug>.epic.md` | Epic overview. Kind is epic. No Progress line and no Depth line. Suggested specs are numbered sections (`S1 (short name)`), each with its own Depends on. Tasks have no folder |
| `<slug>/<slug>.logic.md` | Rules, workflows, state transitions (when needed) |
| `<slug>/<slug>.contracts.md` | Types, API contracts, state ownership, storage (when needed) |
| `<slug>/<slug>.ui.md` | Optional tech-only UI sibling (components, binding interactions/states, i18n, a11y). Fold into Technical notes by default; emit only when the promote emit bar is met |
| `<slug>/<slug>.plan.md` | Phases and the only phase status. Always emitted; for lite, written in the same create session as a thin 1-phase plan |
| `<slug>/<slug>.wire.html` | Optional Chalk wireframe (advisory). Offered once at create for UI-primary features. Styles via pinned chalk-css CDN |
| `<slug>/<slug>.data.md` | Legacy data doc (same as contracts) after a hand rename of bare `data.md` |
| `archive/<slug>/` | Finished specs |

## How to use

`Depth` on `<slug>.gate.md` (after the first Progress write) chooses how many documents and review gates you walk. Older folders may still carry Depth on Design until migrated.

| Depth | Path |
| ----- | ---- |
| **lite** | One approval → lean Design + thin `<slug>.plan.md` + `<slug>.gate.md` (`Progress: plan`). Then implement. Say `create … as lite` to skip the Depth ask. |
| **standard** | Lean Design → fold tech / `not needed` (gate `Progress: tech`) → thin plan → implement. |
| **full** | Lean Design → tech siblings when needed → plan → implement (default when Depth is missing). |

`Kind` in `<slug>.spec.md` is `feature` (default) or `bugfix` (also copied onto the gate after first Progress write). Say `create … as bugfix` (alone or with a Depth) to set Kind without a recommend ask. Lite is recommended for many bugs, not required. Bugfix design uses behaviour lists and Root cause instead of User journeys and Work split. Older folders without Kind are treated as feature.

`create epic` writes `<slug>.epic.md` only. Each suggested spec is a numbered section such as `S1 (short name)`. `/spec create spec for` an epic file adds one child from that section: the child's frontmatter `epic` and **Source** point back at the epic, and that section gets `**Status:** created`. Archiving the child sets that section's Status to `done`. Tasks that are not specs are done by hand or in a chat. They do not get a folder. `/spec next` on an epic (and a refuse of implement or promote on that epic) names each suggested section's Status from the epic (`created`, `done`, or absent). `/spec linear sync` asks whether the epic is a new Linear project or an issue, then pushes that choice. A project is not also created as an issue. Syncing a child whose `epic` is set nests its Tracker Spec as a sub-issue of the epic issue, or under the epic's Linear project. Tracker text is not pulled back.

Full path:

1. **Spec design** — lean `<slug>.spec.md` only (no gate yet; stages infer design). Iterate here.
2. **Technical specs** — `<slug>.logic.md` and `<slug>.contracts.md` when that concern meets the emit bar. `<slug>.ui.md` is optional and tech-only: default is fold into **Technical notes** or `not needed`; emit only when binding tables plus component paths exceed Design screen depth. Older folders may still have bare `data.md` until a person renames; after rename it is `<slug>.data.md` (same doc as contracts). Otherwise the notes stay in `<slug>.spec.md` under **Technical notes**. First Tech promote creates `<slug>.gate.md` with `Progress: tech`.
3. **Implementation plan** — `<slug>.plan.md`: phases, Done when, phase status, and **Close** (`automated` or `human`) (gate `Progress: plan`).
4. **Implement** one phase at a time (gate `Progress: implementing`). When the work is done, move the folder to `archive/` (gate `Progress: archived`).

`Progress` lives on `<slug>.gate.md` after the first Progress write: `design` (inferred while the gate is absent), `tech`, `plan`, `implementing`, or `archived`. Design stays lean. Older folders may still carry Progress on Design with no gate (compatibility until migration). Phase status (`Not started` through `Done`, plus `Awaiting sign-off`, `Deferred`, and `Blocked`) lives only in `<slug>.plan.md`.

Invoke the **spec** skill with `/spec`. Examples: create a spec from a note or a work item (optionally `as lite`, `as bugfix`, or both), `/spec next`, promote to tech specs, promote to an implementation plan, implement the next phase, audit or review a spec, archive, sync with Linear.

Do not edit the skill to record progress.

## Reading these docs

| Marker | Meaning |
| ------ | ------- |
| `[SUGGESTION: …]` | A draft. It is not accepted until the marker is removed |
| `> **Open:** Q1 (name)` | Points at an open question in that spec's `<slug>.spec.md` |
| `(advisory)` | A hint. The implementer may deviate, and records the deviation in the phase **Close-out** |

Binding, and what a review checks against: goals, rules, deliverables, acceptance scenarios, Done when, Close, Gates, and field tables. Approach, sketches, diagrams, and optional Chalk wireframe HTML are advisory.

IDs carry a short name, for example `G1 (writing style)`:

- **G** — goal and its acceptance criteria, in `<slug>.spec.md`.
- **R** — rule, in `<slug>.logic.md` or in **Technical notes**.
- **D** — decision, in `<slug>.spec.md`.
- **Q** — open question, in `<slug>.spec.md`. **Blocks** names what cannot proceed.
- **S** — suggested spec, in `<slug>.epic.md`. Cite as `S1 (short name)`.
- **A2.1** — acceptance scenario 1 of phase 2. No name.
- **C1 / W1 / O1** — critical, warning, and optimization findings in an audit report. No name.

To find every citation of an ID, search for the ID and the opening parenthesis, for example `G1 (`. A plain `G1` search also hits `G10`.

Phase status: `Not started`, `Started`, `Reviewing`, `Awaiting sign-off`, `Done`, `Deferred`, `Blocked`.

**Tier** rates how hard a phase is to implement (Low / Medium / High) so the implementer can choose effort. It also selects the default verify row under **Project conventions**.

**Close** on each plan phase is `automated` or `human`. The same word is in the progress overview. `automated` means verify and the agent review can mark the phase Done. `human` means after that review the phase moves to `Awaiting sign-off` until a person accepts (batched when the ready queue is empty). **Gates** names who runs each check. Owner may be `automated`, `agent` (in-session observation with Close-out evidence; counts as automated for Close), or `human` (required for auth, secrets, stored data, and migrations).

## Project conventions

<!--
The skill reads this section when it needs a project fact. If a subsection is still {{…}}, the skill asks.
-->

### Work items

<!--
Bootstrap asks None vs Linear. To fill or update this section later, run `/spec fill conventions`.
None → replace this subsection with short prose: no work-item system; specs from chat / free text.
Linear → keep the fields below (names are stable for linear-sync). On fetch, keep title,
description, and acceptance criteria; map each criterion to a goal Source line (e.g. WI AC2).
Hand-fill either shape the same way.
-->

{{None: no work-item system prose | Linear: fill the fields below}}

- **Linear project:** {{id | n/a}}
- **Team:** {{name or id}}
- **Fetch:** {{use Linear MCP `get_issue` by id or URL}}
- **Tracker Spec Progress → state/label map:** {{design → …; tech → …; plan → …; implementing → …; archived → …}}
- **Tracker Phase status → state map:** {{Not started → …; Started → …; Reviewing → …; Awaiting sign-off → …; Done → …; Deferred → …; Blocked → …; Removed → …}}
- **Close → label map:** {{human → …; automated → …}}
- **Optional design-stage label:** {{label name/id, or omit}}
- **Optional default `[repo=…]`:** {{owner/name the cloud agent should use, or omit}}

### Verify tiers

<!--
A row is a real command, the placeholder {{command}}, or the explicit value `none`.
`none` is not the same as a placeholder: it means this repo has no command for that tier
(for example a docs-only or config-only tier). A phase whose tier row is `none` must either
set Close to human, or its Gates row must name review-observable evidence instead of a
command (see plan.md's Gates owner rule). Leaving the placeholder unresolved still means
"ask" — only `none` means "no command by design."
-->

| Tier | Verify |
| ---- | ------ |
| Low | {{command \| none}} |
| Medium | {{command \| none}} |
| High | {{command \| none}} |

{{Where to run the commands, and any setup they assume.}}

### Complexity hotspots

<!--
Areas the generic tier rubric cannot rate. Always keep this subsection. Empty list = none yet
(easy to extend later). The planner reads filled bullets when setting a phase tier; an empty
or still-placeholder list is not a question — use the generic rubric.
-->

- {{area — why a phase that touches it is harder}}

### Stack notes for spec docs

The skill reads this when filling `<slug>.contracts.md` and `<slug>.ui.md`.

- **UI library:** {{component library, and where to look up props}}
- **Data access:** {{how this repo calls APIs or storage}}
- **Validation:** {{how untrusted data is checked at the boundary}}
- **Errors:** {{the type used for expected failures}}
- **i18n:** {{where user-facing copy lives, or "none"}}

### Documenting changes

<!--
Where and how (or if) code and product changes are documented outside the spec folder.
The planner reads this and adds matching Deliverables / Done when items on the phase that
touches those surfaces. It does not put docs prose into the spec. A bullet may be the
explicit value `none` (no docs work for that surface by design) or still `{{…}}` (ask).
Policy `none` means skip docs todos for the whole subsection.
-->

- **Policy:** {{required on public/API surface changes | always when behaviour changes | none}}
- **Project docs:** {{README.md and related paths, or none}}
- **Code docs:** {{JSDoc / TSDoc / rustdoc / … — which surfaces, or none}}
- **Other markdown:** {{docs/…, CONTRIBUTING, changelog, or none}}

{{Any project-specific rule, for example "public exports only" or "no changelog".}}

### Other commands

| Task | Command | Notes |
| ---- | ------- | ----- |
| {{dev server}} | {{…}} | {{…}} |
