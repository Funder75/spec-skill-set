---
kind: feature
epic: n/a
depends_on: spec_docs/always-emit-tech
work_item: n/a
tracker_spec_url: n/a
progress: design
tech: pending
---

# Tech and phase skim

- **Design:** [tech-skim-clarity.design.md](./tech-skim-clarity.design.md)
- **Tech:** n/a

## Source

> Findings in `spec_docs/todos.md` after the file rework: slice leads, system footprint, Shared / Generalised, the word Shapes, and Covers as a wall of ids. Lands after always-emit tech, which decides where file facts live.

## Code scope

| Path | Area | Today | Change |
| ---- | ---- | ----- | ------ |
| `skills/spec/templates/tech.md` | Tech seed | Footprint, Shared / Generalised, Shapes, rules first | Slice lead, Shared, Data shapes |
| `skills/spec/stages/tech-specs.md` | Promote | Slicing prose matches the old headings | Same names and the slice lead |
| `skills/spec/templates/root.md` | Phase seed | Covers is one fill-in line | Covers is a bullet list |
| `skills/spec/stages/plan.md` | Phases | Covers described as an id string | Require the bullet list |
| `skills/spec/writing-style.md` | Style | Names the old section labels | Use the new labels |
| `skills/spec/scripts/` | Validator | Fixtures use the old headings | Fixtures follow the new skim |
| `spec_docs/README.md` | Tree guide | Mentions Shared / Generalised | Use the Shared name |
