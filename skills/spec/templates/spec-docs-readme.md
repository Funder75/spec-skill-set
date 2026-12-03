# Spec docs

Planning documents for this repo. One folder per feature spec. The spec workflow skill reads **Project conventions** below when it needs a project fact. It does not use the rest of this file as its process.

A repo may have more than one `spec_docs` tree (repo root and package trees). Home for a new folder is author-chosen at create — not inferred from gate Code scope. Folder identity is the full repo-relative path under that tree. Slug uniqueness is per tree (active + that tree’s `archive/`); the same slug in another tree is fine.

| Path | Role |
| ---- | ---- |
| `<slug>/` | Active spec or epic. Start at `<slug>.spec.md`, or at `<slug>.epic.md` for an epic |
| `<slug>/<slug>.spec.md` | Quiet stakeholder Design (Proposal / Out of scope / goals / journeys or behaviour). New emits open on title and Proposal — no Kind / Epic / Depends / Source headers, no tracker FK YAML, no Progress / Depth / Present? / Doc index, no Work split or code-path tables |
| `<slug>/<slug>.gate.md` | Folder control plane from `templates/gate.md`. Frontmatter holds `kind` / `epic` / `depends_on` / tracker FKs / `progress` (canonical; drives `/spec next`) and `phase_status` once Phases exist. Body holds Source, `## Code scope`, `## Flow` (including **Tech docs** **n/a** when tech is skipped), and plan-or-later `## Phases` (no Status column). New gates omit **Present?** — sibling state is `.tech.md` presence plus Flow. Every feature/bugfix create (standalone or epic child) writes the gate with Design at `progress: design` (Info + Progress keys + Code scope; no Phases yet). Tech promote refreshes Flow / Progress only. Plan first-writes Phases + `phase_status`. Epics stay gateless. Older gates may still use body Progress / Depth, **Present?**, and omit Code scope until `/spec update`; plan-overview-only folders dual-read until touched |

| `<slug>/<slug>.epic.md` | Epic overview. Kind is epic. No Progress line, no Depth line, and no Present? table. Suggested specs are numbered sections (`S1 (short name)`), each with its own Depends on. Tasks have no folder |
| `<slug>/<slug>.tech.md` | Unified technical sibling (Shared / vertical slices or flat body; optional Cross-cutting; optional per-slice or flat **UI** subsections). Emit on promote when the emit bar is met; omit when skip-tech leaves Flow **Tech docs** **n/a** |
| `<slug>/<slug>.ui.md` | Historical standalone UI sibling — dual-read only; new work keeps UI in `<slug>.tech.md` subsections (no new seed) |
| `<slug>/<slug>.logic.md` | Historical business-rules sibling — dual-read only; no new seed |
| `<slug>/<slug>.contracts.md` | Historical types / API / storage sibling — dual-read only; no new seed |
| `<slug>/<slug>.plan.md` | Implementation packets only (Goal through Close-out). Keep the `.plan.md` name. Deliverables stay the binding path list; Approach is advisory and groups intent by touched file with one-line rule ID reminders. Serial implement uses chat-only briefs (line-range cites + bounded JIT); Linear Tracker Phase bodies stay pointer-only. Progress overview is a structural packet index with no Status column for new work — per-phase Status is gate `phase_status`, and order / Close / Depends live on gate body Phases. Always emitted; for a lean packet, written in the same create session as a thin 1-phase plan |
| `<slug>/<slug>.wire.html` | Optional Chalk wireframe (advisory). Offered once at create for UI-primary features. Styles via pinned chalk-css CDN |
| `<slug>/<slug>.data.md` | Legacy data doc after a hand rename of bare `data.md` — dual-read exception |
| `archive/<slug>/` | Finished specs |

## Folder lifecycle

Coarse stages sit across the top; each labeled arrow is the gate on that transition (human review, or AI or human). Provenance sits in `<slug>.gate.md` › **Source**, before Design. **Tech specs** may be skipped on a lean packet (Design → Impl. plan); per-folder **Flow** checklists carry that.

```mermaid
sequenceDiagram
  participant D as Design spec
  participant T as Tech specs
  participant P as Impl. plan
  participant I as Implementing
  participant A as Archive

  D->>T: Human gate
  T->>P: Human gate
  P->>I: AI or human gate
  I->>A: Human gate
```

## How to use

When this file and the **spec** skill disagree on process, the skill wins.

Paths below are relative to **this** `spec_docs` tree. When only this tree exists, that is the usual root layout. When several trees exist, cite folders by their full repo-relative path.

For new work, tech emit is **`<slug>.tech.md` presence** plus gate `## Flow`: mark **Tech docs** **n/a** when tech is skipped (chore / short / easy); Progress may go Design → plan with no tech promote. Quiet Design omits routing chrome and Progress / Depth / Present? / Doc index / **Technical notes (folded)**. Do not pick lite / standard / full as the sibling contract for new folders. **Present? (historical dual-read only):** older gates may still carry **Present?** (including `folded → …` into Design **Technical notes** or three-row `logic` / `contracts` / `ui`); stages dual-read when that section exists. Older folders may still carry **Depth** when Present? is absent — dual-read only.

`kind` on the gate is `feature` (default) or `bugfix`. Say `create … as bugfix` to set Kind without a recommend ask. Bugfix design uses behaviour lists and a plain-language Cause instead of User journeys. Feature and bugfix Design both omit Work split — plan invents phases. Older folders may still carry Kind on Design (dual-read).

Invoke the **spec** skill with `/spec`. Do not edit the skill to record progress.

## Reading these docs

| Marker | Meaning |
| ------ | ------- |
| `[SUGGESTION: …]` | A draft. It is not accepted until the marker is removed |
| `> **Open:** Q1 (name)` | Points at an open question in that spec's `<slug>.spec.md` |
| `(advisory)` | A hint. The implementer may deviate, and records the deviation in the phase **Close-out** |

Binding: goals, rules, deliverables, acceptance scenarios, Done when, Close, Gates, and field tables. Approach, sketches, diagrams, and optional Chalk wireframe HTML are advisory.

IDs use a short name, for example `G1 (writing style)`: **G** goal, **R** rule (flat or scoped), **SL** slice, **D** decision, **Q** open question, **S** suggested spec, **A2.1** acceptance scenario, **C1 / W1 / O1** audit findings. Scoped tech forms: `SL1 (short name)`, `SL1/R1 (short name)`, `Shared/R1 (short name)`; flat `R1 (short name)` stays valid for collapsed tech and historical logic. Search `G1 (` or `SL1/R1 (` to find citations (a plain `G1` also hits `G10`).

## Project conventions

<!--
The skill reads this section when it needs a project fact. If a subsection is still {{…}}, the skill asks.
Convention lookup (multi-tree): home tree README first → each package-tree README that
covers a gate Code scope path (that package’s facts apply to that package’s paths; no
global winner) → root README only to fill empty {{…}} placeholders. Fill-conventions
writes only the README under interview; it does not rewrite another tree as a side effect.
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

The skill reads this when filling `<slug>.tech.md` UI subsections (and historical `<slug>.contracts.md` or legacy `<slug>.ui.md` dual-read).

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
