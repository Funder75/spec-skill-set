# Open questions split

## Proposal

- **What:** Give Design and Tech separate Open questions jobs, and require a clear confirm when promoting with Design questions still open.
- **Why:** One meaning mixes product forks with implement blockers, so authors and agents scan the wrong list at promote and implement.

Today every open question lives on Design, including phase Blocks. Tech must not hold an Open questions section. After Design locks, new questions go on the root. Promote does not ask about remaining Design questions.

This change splits those jobs. Design keeps product and behaviour forks. Tech takes the Blocks and phase-style list. Promote may continue with Design questions still open only when the author explicitly says to proceed anyway.

- **Who and when:** Spec authors and agents at Design review, tech promote, and implement.

## Out of scope

- Rewriting folders under `spec_docs/archive/`
- Migrating every active `spec_docs/` folder in this work
- Changing how Decisions are written or where they live
- New stored data or external APIs

## Goals and acceptance criteria

**In short:** Two Open questions homes, a soft promote confirm, and clear post-lock placement.

### G1 (design meaning) — Design Open questions hold product forks only

- Design Open questions cover product or behaviour forks that change scope, goals, or journeys.
- Their fields fit that job. They do not name phase Blocks for implement.
- A long list at Design is still normal when many product forks remain.

### G2 (tech meaning) — Tech Open questions hold today’s Blocks-style list

- Tech Open questions take the job Design Open questions have today for Priority, Blocks, and phase or gate blockers.
- Implement scans Tech Open questions, and root Open questions when present, for Blocks that stop a phase.
- Tech may omit the section when empty.

### G3 (promote confirm) — Promote with open Design questions needs an explicit go-ahead

- Promote to tech may run while Design still has open questions.
- The promote step must list those open Design questions and ask the author to confirm they still want to promote.
- Without that confirmation, promote stops. A silent continue is a defect.
- The default nudge remains: answer Design questions first when practical.

### G4 (post-lock homes) — After lock, product questions stay on the root; tech questions stay on Tech

- After Design is locked, new product or behaviour questions go under root `## Open questions`.
- New technical or phase-blocking questions go under Tech Open questions.
- Locked Design is not edited to add new Q items on the routine path.

### G5 (skill wiring) — Stages, templates, validate, and README markers match the split

- Create, tech promote, plan, and implement prose match G1 (design meaning) through G4 (post-lock homes).
- Design and Tech templates show the matching Open questions shape.
- Validate and README citation markers point at the correct home for each kind of question.

## User journeys

**In short:** Authors settle product forks on Design, confirm before a soft promote, and implementers read Tech for phase Blocks.

### Design and promote

Starting point: An author is writing Design and later asks to promote to tech.

1. They record product and behaviour forks as Design Open questions.
2. They answer those they can before promote.
3. At promote, if any Design Open question remains, the agent lists them and asks whether to promote anyway.
4. On explicit confirm, promote continues and Tech may gain its own Open questions section.
5. Without confirm, promote stops and Design stays the place to answer.

End state: Tech exists only after a clear promote choice when Design questions remain.

Goes wrong when:

- Promote continues with open Design questions and no confirm. G3 (promote confirm) prevents that.
- Design still carries phase Blocks that only implementers need. G1 (design meaning) and G2 (tech meaning) prevent that.

Covers: G1 (design meaning), G2 (tech meaning), G3 (promote confirm), G5 (skill wiring)

### Implement with Blocks

Starting point: An agent starts a phase that might be blocked by an open question.

1. They scan Tech Open questions for a Blocks line naming this phase or gate.
2. They also scan root Open questions when that section exists.
3. They do not treat Design’s product Open questions as phase Blocks by default.

End state: A blocking technical question stops the phase; a product fork on Design does not silently look like a phase Block.

Goes wrong when:

- Implement still reads only Design for Blocks. G2 (tech meaning) and G4 (post-lock homes) prevent that.

Covers: G2 (tech meaning), G4 (post-lock homes), G5 (skill wiring)

## Problem and current behaviour

- **Today.** Design owns every Q item, including phase Blocks. Tech must not have Open questions. After lock, new questions go on the root. Promote does not surface remaining Design questions.
- **Gap.** Product forks and implement blockers share one label, so promote and implement use the wrong list.

## Constraints

- **Quiet Design.** Routing chrome, Progress, and tech state stay on the root.
- **Locked Design.** Routine promote and implement do not silently edit Design after Progress leaves `design`.

## Decisions

### D1 (question homes) — Design product, Tech Blocks, root after lock for product

- **Date:** 2026-12-04 · **Area:** Open questions placement
- **Why:** Keeps stakeholder forks readable on Design, moves implement Blocks to Tech, and preserves a post-lock home for product questions without unlocking Design on every discovery.
- **Rejected:** Retire root Open questions and put every post-lock question on Tech only.

### D2 (soft promote) — Allow promote with open Design questions after explicit confirm

- **Date:** 2026-12-04 · **Area:** Tech promote gate
- **Why:** Authors sometimes need a technical draft while a product fork stays open. The confirm keeps that choice visible.
- **Rejected:** Hard refuse promote while any Design Open question remains.
