# Audit

Read-only. Report in chat. Do not edit spec docs or code unless the user explicitly asks to fix findings. Do not write a report file or a canvas.

Read [analysis-checklist.md](../analysis-checklist.md) for pass/fail cues. When a root with `## Phases` is in scope, read [design-quality.md](../design-quality.md) before the phase tier, close, and sizing checks. Skip it when the audit has no Phases.

## When

The user asked to audit or review a named spec. Do not run this as part of `/spec next`. Resolve the home tree for the folder first. If that home tree’s `README.md` is missing, fall back to root `spec_docs/README.md` for conventions presence; if both are missing, report that there is no spec and stop. Do not bootstrap.

Optional scope, when the user gives it: docs only, implementation only, one phase, pre-implement, or bloat. Default is docs plus implementation.

## Workflow

1. Resolve the folder by full repo-relative path `…/spec_docs/<slug>/` (R3 (path identity)). When only one tree exists, root `spec_docs/<slug>/` is that path. When the author gives only a bare slug and more than one tree has that folder, ask which full path before opening — do not silently pick root. Do not open that tree’s `archive/` unless they asked for an archived audit (archive path is under the same tree as the folder). If the slug is unclear, ask.
2. Resolve `<skill-root>/scripts/validate` (skill-root is the directory that contains `SKILL.md` and `stages/`) and run it on that resolved full path. A person may run the same path by hand.
   - **Script ran** (exit 0 or findings). Carry every script finding into the report (or note clean). Do not skip the script because it reported findings. Continue with judgment checklist items only for what the script cannot check.
   - **Script failed to run** (missing, not executable, or shell launch error — not a findings exit). Fall back to today's checklist mechanical cues. Do not treat a findings exit as fallback.
3. Prefer progressive root Progress when `<slug>.md` exists (frontmatter `progress` and `tech`). Do not dual-read gate files, Depth, Present?, progress-on-design, or plan-overview Status on active folders. Do not treat `tech: skipped` as a finished skip. On an active folder, `tech: skipped` means write the technical spec before implement. Do not flag `spec_docs/archive/` for a missing technical spec. Then read `<slug>.design.md`, then D1 siblings that exist: `<slug>.tech.md` (unified vertical; UI subsections inside), and historical `<slug>.ui.md` / `<slug>.logic.md` / `<slug>.contracts.md` / `<slug>.data.md` when present. Then the root `## Phases` table and the phase packets in scope (R3 (new names only)). Flag retired basenames (`.gate.md`, `.spec.md`, `.plan.md`) as Critical on active folders. Do not dual-read bare basenames or prompt to migrate (R4 (no auto migrate)). A folder MUST NOT mix `<slug>.tech.md` with `<slug>.logic.md` or `<slug>.contracts.md` — flag that mix as Critical.
4. Map cited paths to code. Grep for the slug, domain nouns, and command names. Do not run a full code review.
5. Apply the checklist dimensions. Skip a dimension only when it does not apply, and say why. Required-doc checks use the D1 names (R1 (filename pattern)). **Skipped gate** on an active folder means write the technical spec before implement. Do not treat a stored skip as finished. Do not flag `spec_docs/archive/` for a missing technical spec. Interpret **Optional doc gap** from root `tech` + file presence on new work. When sliced vertical tech is present, also apply slice coverage, Shared landing, Cross-cutting map (including accessibility / responsive / host UI), Bad slice smells, and additive-rule anti-mirror checks — Bad slice smells are Warnings and MUST NOT hard-block the plan stage (R6 (bad slice smells), R11 (crosscut to gates)). Apply Journey trace UI cites and Approach UI-table restatement checks when tech UI subsections exist. Confirm locked Design silence once Progress is past design (SL4).
6. Merge findings that share a root cause into one finding that lists every place it shows up.
7. Write the report below, following [writing-style.md](../writing-style.md). Include every important finding. There is no cap.

## Report

```markdown
# Spec audit: <slug>

**Progress:** <design | tech | plan | implementing | archived> · **tech:** <pending | emitted | skipped> · **Scope:** <full | docs-only | …>

## Executive summary
- **Verdict:** <safe to continue, or not, and to which step>
- **Top risk:** <one line, citing the finding ID>
- **Counts:** <n> critical · <n> warning · <n> optimization

## Findings

### Critical

#### C1 — <plain-words title of the problem>
- **What's wrong:** <the problem in plain words; not a checklist label>
- **Why it matters:** <what would go wrong if it is ignored>
- **Where:** `path` › <section> — "<short quote>"
- **Suggested actions:**
  - <action>
  - <another action, when more than one fix would work>

### Warning

#### W1 — …

### Optimization

#### O1 — …

### Clean passes
- <what was checked and held>

## Traceability
| Goal | Phase | Acceptance scenarios | Implementation | Status |
| ---- | ----- | -------------------- | -------------- | ------ |
| G1 (short name) | | A1.1 | | |

## Recommended next step
1. …
```

Number findings `C1`, `W1`, `O1` per severity. They take no parenthetical name. Cite spec IDs in full form (`G1 (short name)`). When a finding is a choice for the user, the suggested actions are the options.

| Level | Use when |
| ----- | -------- |
| **Critical** | The next gate or the current phase would do the wrong thing; specs contradict; code breaks a stated rule |
| **Warning** | A gap that will mislead the next session; drift in finished work; an **Open** item that blocks the active phase |
| **Optimization** | Clearer phasing, less duplication, a thin doc that should fold back |

End with one next step: fix docs, fix code, a product decision, or continue with implement. If the findings are fixable here, ask before editing.
