# Audit

Reviews a spec and, unless the user narrows it, the code. Read-only: report in chat, write no report file, and change nothing unless the user asks you to fix what you found. Follow [writing-style.md](../writing-style.md) in the report.

The user may narrow it to the documents, the code, or one phase.

1. Find the folder ([stage-detection.md](../stage-detection.md)). No folder: say there is no spec, and stop.
2. Run the checker, `scripts/validate` in this skill's folder, with `--check-paths` when there is a technical spec. Take every error into the report. If it cannot run, say so and check by hand.
3. Read the main file, the design, the technical spec and the phases in question.
4. Go through [analysis-checklist.md](../analysis-checklist.md). Skip what does not apply, and say why.
5. Find the code that the **Files** lists name and compare. This is not a full code review.
6. Put findings with the same cause together, and list each place. Report every important finding.

## Report

```markdown
# Audit: <title>

- **Verdict:** <safe to go on or not, and with which step>
- **Biggest risk:** <one line>
- **Found:** <n> critical, <n> warnings, <n> improvements

## Critical

### C1 — <the problem in plain words>

- **What's wrong:** <…>
- **Why it matters:** <what happens if nobody fixes it>
- **Where:** `<file>` › <section>, "<short quote>"
- **What to do:** <one action, or the options to choose from>

## Warnings

### W1 — …

## Improvements

### O1 — …

## Checked and fine

- <…>

## Results

| Result | Phase | Checks | In the code | Status |
| ---- | ----- | ------ | ----------- | ------ |

## Next step

<one step>
```

- **Critical:** the next step would do the wrong thing, two documents contradict each other, or the code breaks a rule.
- **Warning:** something will mislead whoever continues, or the documents are out of date.
- **Improvement:** clearer or shorter would be better.

## After the report

End with one question at most. When something can be fixed in the documents, offer to fix it. Otherwise, offer to carry on with the next step from [stage-detection.md](../stage-detection.md). When there is a critical finding, say that carrying on means building with that problem. When a question that matters is still open, ask that instead.
