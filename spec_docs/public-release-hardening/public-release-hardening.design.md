# Public release hardening

## Proposal

- **What:** Harden the validation tooling and automated checks, align skill templates and stage prompts, and polish packaging and public repository documentation.
- **Why:** Resolve the remaining pre-release review warnings so the plugin installs cleanly, runs fast and accurately in any repository layout, and reads clearly for public users.

A full pre-release review surfaced thirteen non-critical gaps across scripts, skill instructions, and repository packaging. Addressing them prepares the plugin and repository for a clean public release without changing the core spec workflow.

## Out of scope

- Review criticals C1 (expected schema baseline on the introducing branch), C2 (bare-identifier pattern matching on unrelated technical terms), and C3 through C8 (already resolved prior to this spec).
- Executing a plugin rebrand or repository rename; existing internal naming notes remain untouched per D3 (keep scratch notes).
- Support for non-Cursor hosts or non-Linear issue trackers.
- Rewriting or migrating historical folders under the spec archive.

## Goals and acceptance criteria

### G1 (fast accurate validator) — Validation runs fast and catches invalid stage combinations

- Validating a typical spec folder completes in under one second rather than tens of seconds.
- Indented fenced code blocks are ignored when scanning prose for placeholders, bare identifiers, and rule syntax.
- Validation fails when a folder is at plan or implementing progress while its technical spec is still pending.
- Existing pass and fail validation behaviour stays intact for valid folders and legacy skipped technical specs.

### G2 (ci fixture coverage) — Automated checks exercise every validator scenario

- Continuous integration runs every pass and fail validator fixture automatically on pull requests and branch pushes.
- The fixture suite covers path checking, active and archived epic-child links (including matching no-dependency forms), and the invalid plan-with-pending-tech failure from G1 (fast accurate validator).

### G3 (clean plugin bundle) — Published plugin omits internal test fixtures and local sync previews accurately

- Internal validator test fixtures live outside the packaged skill directory so consumers do not receive test files in installed plugins or local sync copies.
- Running the local skill sync helper with dry-run and auto-confirm enabled accurately previews orphan file deletions instead of silently skipping them.

### G4 (consistent templates schema) — Templates and bootstrap stay aligned under one schema bump

- The starter root template drops the unused stages table and empty implementation-plan placeholder per D1 (drop root stages table), leaving frontmatter progress and the phases table as the single status home.
- Nested data-shape and interface subheadings in the technical template sit one heading level below their parent sections.
- Bootstrapping a new spec tree or filling conventions from scratch stamps the current schema version integer into the new tree conventions file instead of leaving a placeholder.
- The contract template updates ship together under one schema version increment with matching update guidance for active folders.

### G5 (multi tree consistency) — Multi-tree repos resolve paths from the active spec tree

- Optional wireframe files are created inside the spec folder's resolved home tree rather than a hardcoded root folder path.
- Audit and Linear sync look up project conventions from the active spec tree first, falling back to the root tree only for unfilled fields.

### G6 (lean public prompts) — Skill prompts drop dead citations and duplicated rules

- Dangling parenthetical citations to deleted historical specs are removed across skill and stage files per D2 (strip and deduplicate).
- Repeated policy boilerplate across skill and stage instructions is consolidated so each rule lives in one owning place, reducing per-turn prompt size.
- Every existing workflow rule, stage gate, and the role-map heading anchor verified by maintainer schema checks stays intact.

### G7 (clean repo hygiene) — Active specs, conventions, and contributor templates match the current workflow

- The completed merge-prep spec folder is archived cleanly with archived progress status.
- Unfilled placeholders in this repository's spec conventions file (including inapplicable tracker label mappings) are resolved or removed.
- Bug report, feature request, pull request, and contributing templates drop retired depth and lite-mode wording in favour of the current workflow.
- Existing internal scratch notes remain untouched per D3 (keep scratch notes).

### G8 (public release polish) — Packaging metadata, public README, and wireframe link are release-ready

> **Open:** Q1 (manifest version metadata)

- The plugin manifest includes complete author, repository, and homepage metadata alongside the agreed release version.
- Dense lifecycle paragraphs in the public README are broken into concise, scannable sections without losing accuracy.
- The optional wireframe stylesheet reference pairs its pinned package version with subresource integrity verification.

## User journeys

### Contributor validates a spec folder locally or in continuous integration

Starting point: A contributor edits a spec folder or updates the validation script and wants quick verification before merging.

1. The contributor runs the validator locally on their spec folder and receives a result in under one second.
2. If the folder moved to plan progress without emitting its technical spec, validation stops with a clear finding.
3. On pull request push, automated checks run the full pass and fail fixture suite, including epic-child links and path checks.

End state: Valid folders pass quickly and broken structure is caught both locally and in automated checks.

Goes wrong when:

- An indented fenced code block in a spec triggers false positives; G1 (fast accurate validator) handles indented fences cleanly.
- A script regression breaks epic links or path checks; G2 (ci fixture coverage) catches it in automated checks.

Covers: G1 (fast accurate validator), G2 (ci fixture coverage)

### Consumer installs and uses the skill in a single- or multi-tree repository

Starting point: A developer installs the plugin or syncs it locally and creates a spec in a repository or monorepo package tree.

1. The installed plugin contains only runtime skill files with no internal test fixtures.
2. Bootstrapping a spec tree writes a conventions file already stamped with the current schema version.
3. During create, promote, audit, and optional Linear sync, the agent loads leaner instructions and resolves wireframe and conventions paths relative to the active spec tree.

End state: The consumer gets a clean installation, accurate multi-tree path handling, and lower prompt overhead.

Goes wrong when:

- A new tree conventions file keeps an unstamped version placeholder; G4 (consistent templates schema) stamps it at bootstrap.
- A package-tree spec writes wireframes or reads conventions from the repo root; G5 (multi tree consistency) keeps lookups scoped to the active tree.
- Prompt cleanup accidentally drops a workflow rule or breaks schema-version checks; G6 (lean public prompts) preserves every rule and required anchor.

Covers: G3 (clean plugin bundle), G4 (consistent templates schema), G5 (multi tree consistency), G6 (lean public prompts)

### New user evaluates the repository and files an issue or pull request

Starting point: A prospective user opens the public repository to evaluate the plugin or report feedback.

1. The user skims the public README and understands the lifecycle without reading long walls of text.
2. They inspect the plugin manifest and active spec directory and see complete package metadata and clean, up-to-date project conventions.
3. When opening an issue or pull request, the templates ask about current workflow concepts rather than retired depth flags.

End state: The public repository looks cohesive, accurate, and ready for external adoption.

Goes wrong when:

- Issue forms ask for retired depth labels that no longer exist; G7 (clean repo hygiene) updates all contributor templates.
- Missing manifest metadata or an unverified external stylesheet raises trust concerns; G8 (public release polish) resolves both.

Covers: G7 (clean repo hygiene), G8 (public release polish)

## Constraints

- **Preserve:** Every workflow rule, stage gate, and the role-map heading anchor verified by maintainer schema checks must survive prompt cleanup in G6 (lean public prompts).
- **Preserve:** Historical archived specs are never auto-migrated; any template contract change includes matching update guidance in G4 (consistent templates schema).
- **Performance:** Validation on a typical spec folder must finish in under one second in G1 (fast accurate validator).
- **Security:** External stylesheet references in optional wireframes must pin an exact version and include subresource integrity attributes in G8 (public release polish).

## Open questions

### Q1 (manifest version metadata) — Target release version and manifest metadata values

- **Priority:** — · **Owner:** author
- **Options:**
  - **A.** Keep version `0.1.0` for initial public release and populate author, repository, and homepage metadata from the repository owner and URL.
  - **B.** Bump to a higher release version (for example `0.2.0` or `1.0.0`) alongside the author, repository, and homepage metadata.

## Notes

- **Candidate vertical slices:** The three review categories map cleanly to three vertical slices at technical-spec promote: Scripts and CI covering G1 (fast accurate validator) through G3 (clean plugin bundle), Skill templates and stages covering G4 (consistent templates schema) through G6 (lean public prompts), and Packaging, repo hygiene, and public docs covering G7 (clean repo hygiene) and G8 (public release polish).
- **Review traceability:** The warnings addressed here correspond to W1 through W5 (category 1), W6 through W10 (category 2), and W11 through W13 (category 3) from the pre-release review on the `flow-redux` branch.

## Decisions

### D1 (drop root stages table) — Remove unused stages table and placeholder from root template

- **Date:** 2026-12-05 · **Area:** Templates and stages
- **Why:** No stage updates the stages table or empty implementation-plan placeholder, and frontmatter progress plus the phases table already serve as the single status home. Bundling this removal with the technical template heading fix requires only one schema version increment.
- **Rejected:** Wiring tech, plan, and implement stages to maintain duplicate status rows in the root body.

### D2 (strip and deduplicate) — Remove dead citations and consolidate repeated prompt rules

- **Date:** 2026-12-05 · **Area:** Skill prompts
- **Why:** Hundreds of parenthetical references point to deleted historical specs and add noise for public readers and agents. Consolidating duplicated policy blocks alongside stripping dead references delivers meaningful token savings while keeping every rule in one owning file.
- **Rejected:** Stripping only dangling citations while leaving duplicated boilerplate untouched.

### D3 (keep scratch notes) — Leave internal naming and to-do notes untouched

- **Date:** 2026-12-05 · **Area:** Repository hygiene
- **Why:** Keeping existing naming brainstorm and to-do notes preserves author context in the repository while still completing active spec archival and conventions cleanup before release.
- **Rejected:** Deleting both files from git before release, or deleting only the to-do list.
