# Spec

A gated spec workflow for AI coding agents: design → technical specs → implementation plan → one phase at a time, then archive. You run it with the `/spec` skill, and the specs live as markdown in your repo.

It is built for any agent that can load a skill. Cursor is the original host, and Claude Code is supported. Antigravity and other agents have install guides but are not tested yet. The workflow is the same everywhere.

**Current shape:** This branch’s skill and docs overhaul is the shipped workflow above (quiet Design, required tech, phases on the root, serial implement, archive). A durable in-repo record lives at [`spec_docs/archive/flow-redux-overhaul.md`](spec_docs/archive/flow-redux-overhaul.md).

**Upcoming (not done):** Product rebrand, marketplace listings beyond a GitHub install, and generic tracker support remain roadmap only.

## Getting started

| Agent | Install | Guide |
| ----- | ------- | ----- |
| Cursor (2.5+) | `/add-plugin spec-skill-set@https://github.com/Funder75/spec-skill-set` | [Cursor](docs/hosts/cursor.md) |
| Claude Code | `./scripts/update-user-spec-skill.sh --host claude` | [Claude Code](docs/hosts/claude-code.md) |
| Google Antigravity (untested) | `./scripts/update-user-spec-skill.sh --host antigravity` | [Antigravity](docs/hosts/antigravity.md) |
| Other agents (untested) | `./scripts/update-user-spec-skill.sh --host agents` | [Other agents](docs/hosts/other.md) |

Script installs run from a clone of this repo:

```bash
git clone https://github.com/Funder75/spec-skill-set
cd spec-skill-set
```

To share the skill with a team, or to use it in a cloud session, install it into a project instead. `--skills-dir` takes any skills directory:

```bash
./scripts/update-user-spec-skill.sh --skills-dir /path/to/project/.claude/skills
```

Then start a new session and run `/spec help`.

### What your agent needs

The agent must be able to read files, edit files, and run a shell. Other tools are optional, and the gates and checks stay the same without them:

| Tool | With it | Without it |
| ---- | ------- | ---------- |
| Question tool | Closed questions appear as choices to pick | A lettered list; reply with the letter |
| Subagents | A fresh subagent per phase, and one for the review | You paste a phase brief into a new session, or stay in one session |
| Cloud runner | A phase can run remotely when you ask | Phases run in your local checkout |

See [`docs/hosts/`](docs/hosts/README.md) for what each agent has, a smoke test, and how to add an agent.

### Updates

- **Script installs:** pull this repo and run the same command again.
- **Cursor plugin:** GitHub installs can stay pinned to the first commit. See [Cursor](docs/hosts/cursor.md#update-the-plugin) for the workaround.

## How to use

In a project that has (or will have) `spec_docs/`, invoke the skill with `/spec`. Saying “spec” is not meant to load it. If your agent does not use slash commands, see [Other agents](docs/hosts/other.md#invoke) for the equivalent.

Slash peers are thin entries over the same shared `skills/spec/` workflow. Bare `/spec` (and freeform `/spec …`) still works for help and asks that do not use a peer.

Main actions:

- `/spec` — help and freeform asks (`/spec help` points at the project’s `spec_docs/README.md` when that file exists)
- `/spec-explore` — read-only: decide whether an ask needs a spec folder (no folder / folder / spike); writes nothing under `spec_docs/`
- `/spec-create` — create or resume a feature or bugfix design folder
- `/spec-create-epic` — create an epic overview (suggested specs and tasks). See [Epic](#epic)
- `/spec-fill-conventions` — fill or update Project conventions in a `spec_docs` README
- `/spec-update` — apply pending schema hops to active folders and project settings only (list, confirm, restamp, validate); not a side effect of create / promote / implement / archive
- `/spec-promote` — promote to tech specs or implementation phases (routes by Progress)
- `/spec-next` — name the next gate and ask before continuing (on an epic, name the suggested specs instead)
- `/spec-auto-continue` — arm session auto-continue and chain soft stops until the folder is ready to implement (never starts implement or archive)
- `/spec-implement` — implement the next open phase (or continue)
- `/spec-archive` — archive a finished spec folder after confirmation
- `/spec-audit` — read-only audit or review of a spec folder
- `/spec-linear-sync` — create or repair Linear tracker links for a folder
- `/spec-bootstrap` — bootstrap a missing `spec_docs` tree README and archive

### Create

Create-spec runs dialogue and chat approval before writing the design file. Say `as bugfix` or `as feature` to set Kind without the recommend ask. Do **not** treat `as lite` / `as standard` / `as full` as Depth persistence. New work does not persist Depth. Create writes Design plus a starter root at `progress: design` and `tech: pending`, then stops.

### Promote and implement

Promote always writes `<slug>.tech.md` and sets `tech: emitted`. Tech promote and phase promote each run a cold-reader pass on the written artifacts immediately before Stop (optional read-only subagent, or same-session checklist). With several phases left, implement uses a fresh subagent per unit. An agent without subagents offers a new session with a phase brief, or stays in one session, and the review still runs. Serial implement briefs cite **Goal** and **Done when**, and **Approach** / **Test plan** only when those headings exist. Linear Tracker Phase bodies stay pointer-only. The skill does not create branches, worktrees, or commits unless you ask.

### Binding contracts

Each **Lands in** line is the file contract. Medium and High implement sessions hard-stop on stale non-`new` Lands in paths or symbols before code. Review scores Diff vs Lands in, Rule-by-rule, Out of scope, Test assertion quality, and Close-out integrity; empty or tautological tests fail that point. A sketch next to the type it clarifies binds. **Approach** stays advisory when the packet has it. Executable phases name new tests under **Test plan**; Done when stays verify-only. Executable behaviour under a Lands in line uses Gates owner `automated` with named committed tests — owner `agent` is for prose or observable layout/copy with Close-out evidence. Chalk wireframes stay advisory.

### What `spec_docs/` is for

`spec_docs/` holds one folder per unit of work. A feature or bugfix folder is one implementable spec. An epic folder groups child specs and tasks; implementation stays on the children. Filenames, Kind, markers, and **Project conventions** live in that tree’s README (this repo: [`spec_docs/README.md`](spec_docs/README.md)).

### Trees and homes

A repo may have more than one `spec_docs` tree (repo root and package trees). Home for a new folder is author-chosen at create. A path list does not decide home. Active work lives under that tree’s `…/spec_docs/<slug>/`. Finished work moves to that tree’s `archive/<slug>/`. When only root exists, today’s `spec_docs/<slug>/` path is unchanged.

### What a folder contains

A feature or bugfix folder starts at quiet `<slug>.design.md` (stakeholder Design) plus progressive `<slug>.md` (control plane: Kind, tracker ids, `progress`, `tech`, and Source). Design opens on title and **Proposal** (plain-language What / Why, then short prose), with **Out of scope** next, and without Kind / Source / tracker chrome, Work split, or code-path tables. Every create — including create-spec-for children — writes that design-stage root and stops. That turn writes no phases and no technical spec.

An epic folder starts at `<slug>.epic.md` and stays without a progressive root. New work does not create `<slug>.gate.md` or `<slug>.spec.md`. `spec_docs/archive/` is not migrated by this model.

### Tech, phases, and wireframes

The next promote writes unified `<slug>.tech.md` (optional **UI** subsections inside — no separate `.ui.md`) and sets `tech: emitted`, then cold-reads that sibling before Stop. Implementation phases then extend the same root in place with a single `## Phases` table (Status column) and packets — no separate `<slug>.plan.md` — and cold-read those packets before Stop. New packets do not list files. For UI-primary features, create may also offer an optional Chalk wireframe (`<slug>.wire.html`, styles from pinned chalk-css CDN). Wireframes stay advisory.

### Kind

New work stores `kind: feature | bugfix` on the root frontmatter. Quiet Design does not carry a Kind body line. Missing Kind on an older folder means `feature`. A third kind, epic, lives in `<slug>.epic.md`. See [Epic](#epic).

| Kind | Design shape | When to use |
| ---- | ------------ | ----------- |
| **feature** (default) | **Proposal**, **Out of scope**, and **User journeys** (no Design Work split) | New behaviour, product change, or anything that is not a defect fix |
| **bugfix** | **Proposal**, **Out of scope**, and **Current / Expected / Unchanged behaviour** plus plain-language **Cause** (no journeys or Work split) | A defect, regression, or “broken when …” fix |

Say `create … as bugfix` to set Kind without a recommend ask. When Kind is unset and the input looks like a bug, create recommends bugfix once. Kind does not skip the technical spec. Bugfix plans map acceptance scenarios 1:1 onto the behaviour lists; at least one regression scenario records red-before-green evidence in Close-out.

### Epic

Use an epic when one implementable spec would be too large, or when some of the work should stay outside a spec. Say `create epic`, with a name or a note. The skill writes `spec_docs/<slug>/<slug>.epic.md` only: no `<slug>.design.md`, no progressive root, no tech siblings, and no plan. That file carries `Kind: epic` and omits Depth and Progress. Explore does not offer an epic, so say `create epic` yourself.

The epic lists suggested specs. Each one is its own section, with a number and a name such as `S3 (invoice export)`, a slug, and enough description to promote into a real spec. `Depends on` sits in that section. It names other suggested specs in full form, or a task, or `—` when the spec can start alone. There is no dependency table. Optional `**Status:**` on a section is `created` after `/spec create spec for`, then `done` when that child is archived. New seeds omit Status. Child Progress (`design` through `archived`) lives on the child's `<slug>.md` written at create. The epic itself still has no Progress line and no progressive root.

| Piece | What it is | How you do it |
| ----- | ---------- | ------------- |
| **Suggested spec** | A child slug, different from the epic slug. The folder may not exist yet. The section is the seed: what, why, Includes / Excludes, and the outcomes that become goals. | Select the epic file and say `/spec create spec for` that file, naming `S3 (invoice export)` or its slug. The skill writes one quiet Design plus a design-stage root (`progress: design`, `tech: pending`, epic / depends_on), and sets that section's Status to `created`. Promote and implement the child on its own. A later `/spec linear sync` on that child nests its Tracker Spec under the epic (sub-issue or project). |
| **Task** | A short name under Tasks. No folder. The work may be analysis, an open question, research, elaboration, or similar. | Do it yourself, or open a chat and refer to the task by name. The skill does not open a stage, does not create a folder, and does not record that the task is done. The task stays after the work is done; you may edit the text. |

`/spec next` on an epic names the suggested specs and each section's Status from the epic (`created`, `done`, or absent). It does not look up child Progress folders for that list. When a spec depends on a task, it names each such task first, then tells you to create or open a child spec, or to do a task. It does not start the task, and it does not offer tech, implementation phases, implement, or archive.

`/spec create spec for` writes one child from that section, sets Status `created` on that section, and stops at `progress: design`. Phases wait for a later turn. When the spec depends on a task, the skill names each such task and waits until you say those tasks are done. It does not mark the task done. Naming a task does not create a spec.

`implement`, `promote to tech specs`, and `promote to implementation phases` on the epic are refused. The reply names the suggested specs the same way as `/spec next` (including each section's Status), plus the tasks. When a child is finished, archive that child the usual way; archive sets that section's Status to `done` on the parent epic. The epic itself has no Progress archive rule.

Epic sync is one way, repo to Linear. `/spec linear sync` on an epic asks whether to open a new Linear project or a Linear issue. A project is not also filed as an issue. When the target is an issue or project, the same sync asks how to set the Linear description: full overview, abstract (Proposal for specs, TL;DR for epics), custom text, or skip. Feature and bugfix sync asks that description question too. Syncing a child whose frontmatter `epic` is set creates or repairs its Tracker Spec as a sub-issue of the epic issue, or under the epic's Linear project. Linear prose is not copied back into the file, and an epic does not get Tracker Phases. If create epic is given a work-item id, that id is stored as an issue and the project question is skipped. The issue body is not copied into the epic.

### Packet path (new work)

New work does **not** pick lite / standard / full as the sibling contract.

Create writes Design plus a starter root at `progress: design` and `tech: pending`, then stops. That turn writes no phases and no technical spec. Promote to technical specs always writes `<slug>.tech.md` and sets `tech: emitted`. Promote to implementation phases then extends the root with `## Phases`. A stored `tech: skipped` on an older folder means write the technical spec before the next phase. It is not a create outcome.

Unsure whether you need a folder at all? Start with `/spec explore`. Explore may still end with no folder.

An epic has no Depth line and no progressive root. Older archived folders may still carry retired `.gate.md` / `.spec.md` / `.plan.md` names — this skill does not rewrite `spec_docs/archive/`.

A child written with `/spec create spec for` an epic file stops at `progress: design` with Design plus a starter root. Implementation phases wait for a later turn. See [Epic](#epic).

### Write and iterate

Feature and bugfix folders walk the same loop the skill enforces. An epic stays on its suggested specs. Each child walks the loop on its own:

1. **Design** — Create and iterate quiet `<slug>.design.md` plus a design-stage `<slug>.md` (`progress: design`, `tech: pending`) until the shape is accepted (Proposal / Out of scope / journeys for feature; behaviour lists + Cause for bugfix; no Design Work split). That turn stops. It writes no phases and no technical spec. On UI-primary features, create offers once a Chalk HTML wireframe for layout / empty / error. Wireframes stay advisory. Once Progress moves past design, Design is locked — record deviations on the root instead of silent edits.
2. **Tech** — Promote always writes `<slug>.tech.md` (UI detail in optional subsections) and sets `tech: emitted` and `progress: tech`. One concern stays a short flat document. A body that only restates Design is rewritten. There is no skip.
3. **Implementation phases** — Extend `<slug>.md` in place with a single `## Phases` table (Status column) and packets (Goal through Close-out). Set `progress: plan`. Packets cite the technical spec and do not list files. **Approach** appears only when slice flows do not already order the work. Executable phases add a **Test plan**; doc-only phases omit it or mark n/a. Do not write a separate `<slug>.plan.md` or `phase_status`.
4. **Implement** — One phase (or one combinable group) at a time; patch Status on the root Phases table (`progress: implementing`).
5. **Archive** — After Status/Deferred gates, run a read-only Converge (writes `## As built` on the root; gaps also go to Follow-ups), then Fixed-choice confirm that names every gap, then move under `archive/` (`progress: archived`).

More detail is in [`spec_docs/README.md`](spec_docs/README.md).

### Validate a folder

Create-spec, plan, and audit run a mechanical check first when the skill can launch it. You can run the same script by hand on any `spec_docs/<slug>/` folder — inside this checkout it lives at `skills/spec/scripts/validate`; in a consumer project use `<installed-skill-path>/scripts/validate` (for example `~/.claude/skills/spec/scripts/validate` or `~/.cursor/skills/spec/scripts/validate`):

```bash
/bin/sh <skill-root>/scripts/validate spec_docs/<slug>/
/bin/sh <skill-root>/scripts/validate --check-paths spec_docs/<slug>/
```

Exit `0` means no mechanical findings. Non-zero prints one finding per line (placeholders, bare ID citations, Close/Gates mismatches, legacy bare basenames, semantic coverage / Done-completion gaps when Phases exist, and related checks). Optional `--check-paths` (before or after the folder) also probes `extend` Lands in paths in `<slug>.tech.md`; omit it for the default folder-only invoke. The script does not judge design quality. If it is missing or fails to launch, those stages fall back to their manual checklists; a findings exit is not a fallback.

### Tips

- **Explore first when unsure.** `/spec explore` restates the ask and exits with no folder, a named folder, or a spike — without writing `spec_docs/`.
- **Pick Kind on purpose.** Use `as bugfix` for defect fixes so create skips journeys. Leave feature (or omit Kind) for new behaviour. Neither Kind emits a Design Work split — plan invents phases.
- **Group a large effort as an epic.** Say `create epic` when the work should become several specs, or when some of it should stay a task. Add each child with `/spec create spec for` the epic file, then implement that child on its own. See [Epic](#epic).
- **Keep tabs readable.** New folders use slug-prefixed names (`<slug>.md`, `<slug>.design.md`, optional `<slug>.tech.md`, or `<slug>.epic.md` for an epic). Older archived folders may still use retired or bare basenames until someone renames them by hand — archive is not auto-migrated.
- **Wireframes are optional.** A Chalk `<slug>.wire.html` is a sketch for humans and implementers. It is never Done when or Gates material; decline the create offer when layout is already clear.
- **Validate before you ask.** Run `<skill-root>/scripts/validate` on a slug folder when you want a fast mechanical pass without starting an audit.
- **Fill conventions early.** On first bootstrap, opt in to fill **Project conventions** while context is fresh. Later stages otherwise hit placeholders when they need a project fact. Say `/spec fill conventions` any time afterward to fill or update them — it is not limited to first bootstrap, and a stage that hits a placeholder will offer the same flow.
- **Repo stays canonical.** Edit the markdown in `spec_docs/`. Linear (when used) mirrors links and status; do not treat tracker text as binding acceptance criteria.
- **One open unit.** Implement one phase or combinable group at a time. Multi-phase plans dispatch fresh context per unit, as a subagent or a new session; do not parallelize implementers. A phase waiting on a person is `Awaiting sign-off` and does not hold the active slot — independent work may continue; when nothing else is ready, sign-off is batched.
- **No surprise SCM.** The skill does not create branches, worktrees, or commits unless you ask in that conversation.
- **Ask before inventing process.** Tips and README prose are advisory for humans. New agent behaviour belongs in a skill change, not a tip bullet.

## Linear

Optional tracker integration for linked `spec_docs/` folders. The repo stays canonical; Linear holds links, status, Tracker Phases, and a description mirror of the spec or epic.

- **Connect Linear MCP in your agent.** Tracker write-back (create-from fetch, link-back, Tracker Phases, status, description, `/spec linear sync`) runs only when Linear MCP works in the current agent session. Assigning an issue to a coding agent in Linear (for example `@Cursor`) is kickoff, not MCP auth.
- **Phase blockers.** Tracker Phase `blockedBy` mirrors readiness from root body Phases **Depends on**. Open upstream phases block. `Done` / `Deferred` phases do not. `Awaiting sign-off` blocks only a dependency marked `needs sign-off`; an unmarked awaiting dependency is removed so Linear agrees that independent work may run, and it is re-added if the upstream reopens. Combinable phases share one issue. A dependency with no Tracker Phase yet is filled on the next sync, and blockers a person added to unrelated issues are left in place.
- **Fill Project conventions.** Under `spec_docs/README.md` › Work items, set Linear project, team, fetch blurb, Progress / phase-status maps, and the Close → label map (plus optional design label and default `[repo=…]`). Until those are filled, the skill warns once and skips write-back rather than inventing a team. Tracker Phase create/update sync applies the mapped Close label and removes the other; a missing or placeholder Close map skips that label write and still writes body Close.
- **Create-from and sync locally.** Prefer a local session with Linear MCP for `/spec create from …` and `/spec linear sync`. Do not expect a Linear-started cloud run alone to sync tracker fields back to Linear.
- **Epic sync is one way.** `/spec linear sync` asks whether the epic is a new Linear project or a Linear issue, then pushes that choice (link and description, including suggested specs). A project is not also created as an issue. Linear prose is not copied back into `<slug>.epic.md`. An epic has no Progress line and no Tracker Phases. Feature and bugfix sync still creates or updates an issue; a child of an epic is nested under that epic's issue or project from the child's stored `epic` frontmatter.
- **Cloud kickoff.** Use the tracker's own assign to a coding agent (for example `@Cursor`) on a Tracker Phase that already has brief-quality text, and have the kickoff message invoke `/spec` (for example `/spec implement`). Assigning the issue, or saying “spec”, does not load the skill. A cloud machine usually lacks your user-level skills, so install the skill into the repo first (`--skills-dir`), or use your agent's own sync ([Cursor](docs/hosts/cursor.md)). The skill does not ship its own cloud launcher. The Tracker Phase body is a pointer, not a standalone prompt: its canon banner tells the worker to re-read `<slug>.md` from the repo and ignore any scope or command in the Linear body that the plan does not also state, so an edit to the issue alone cannot steer the worker. After cloud work merges, catch up Linear from an MCP-capable session.
- **Do not edit Linear as binding AC.** The Linear description is not the source of truth. Edit `<slug>.design.md` in the repo; when Proposal or goals change, run `/spec linear sync` to refresh the description. `/spec linear sync` asks before copying the full Design or epic into the issue or project description; until you say yes, the description is left alone. Store `work_item` and `tracker_spec_url` in root YAML frontmatter for feature/bugfix (epic file for epics) — not on quiet Design. An epic that became a Linear project stores `linear_project` and `linear_project_url` the same way, and leaves `work_item` unset.
- **Cloud Linear MCP.** A cloud agent usually needs its own MCP sign-in, separate from your local one, and Linear sign-in there may be unavailable. Treat cloud as kickoff-only for tracker writes unless that session clearly has working Linear MCP.

## Contribute

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for fixture checks, trying changes in your own agent, and PR expectations. Please follow the [Code of Conduct](CODE_OF_CONDUCT.md). Security reports go through [`SECURITY.md`](SECURITY.md), not public issues.

## License

MIT. See [`LICENSE`](LICENSE).
