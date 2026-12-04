# Tech and phase skim

## Proposal

- **What:** Make each technical slice say what it is, and make phase coverage easy to scan.
- **Why:** After the file rework, several headings do not say what the reader is looking at. People re-read rules to learn the boundary.

This follows always-emit tech. That spec decides where facts live. This one only changes labels and the opening of a slice, so a reader can skim.

- **Who and when:** Authors and agents reading a technical spec or a phase packet.

## Out of scope

- Whether technical specs can be skipped, where files are listed, or what Approach contains. `always-emit-tech` owns that.
- Merging Gates and Close-out.
- Rewriting folders under `spec_docs/archive/`.
- Turning Shared into one or more slices.

## Goals and acceptance criteria

**In short:** A slice opens with its job and boundary. Unclear zone names go away or get a plain name. Covers becomes a list.

### G1 (slice lead) — Every slice says what it owns before the rules

- Each slice opens with a short description and one sentence that states its boundary.
- Rules, when present, come after that lead.
- A flat technical spec uses the same lead once, at the top of the body.
- The boundary sentence is the slicing check a reader can see. It is not a second rule list.

### G2 (drop footprint) — The system-footprint table is removed

- New technical specs do not include a system-footprint section.
- External boundaries (storage, security, packaging, routes) are named in the slice lead that owns them, or in the cross-cutting section when they span slices.
- Readers are not asked to maintain an index that repeats those sentences.

### G3 (shared zone) — Shared stays one zone, under a plain name

- The heading is Shared, not Shared / Generalised.
- The section holds only an item that a second slice depends on: a rule, a type, a stored key, or a shared screen piece.
- It is not a slice, and it is not split into several shared slices.
- When Shared would hold most of the document, those items move back under the slice that owns them. Later slices cite that owner.
- A one-line purpose under the heading states that rule so the name does not have to carry it.

### G4 (data shapes) — The types section is named Data shapes

- The section that holds field tables is called Data shapes.
- The name covers payloads and view data, not only stored models.
- Rule ids and slice ids do not change because of this rename.

### G5 (covers list) — Covers is a bullet list

- Each phase Covers section is a bullet list.
- Each bullet is one goal, slice, or rule in full id form, or a tight group of related ids.
- A single comma-separated paragraph is not the form.

## User journeys

**In short:** A reader learns the slice boundary before the rules, and scans phase coverage as a list.

### Skim a technical spec

Starting point: A reader opens a technical spec to implement one capability.

1. They read Shared only when a later slice depends on it.
2. They read the slice lead and learn what the slice owns and what it refuses.
3. They read rules and data shapes only for that slice.
4. They do not look for a footprint table to learn which slice owns a boundary.

End state: The reader can say the slice boundary in one sentence without reading every rule.

Goes wrong when:

- The slice still opens on rules, and the boundary is implicit. G1 (slice lead) prevents that.
- A footprint table and the slice lead disagree. G2 (drop footprint) prevents that.

Covers: G1 (slice lead), G2 (drop footprint), G3 (shared zone), G4 (data shapes)

### Skim a phase

Starting point: An author checks what a phase is responsible for.

1. They read the phase goal.
2. They scan Covers as bullets and see the goals, slices, and rules in play.
3. They open Read first for the slices, not for a restatement.

End state: Coverage is visible without parsing a long line.

Goes wrong when:

- Covers is one dense paragraph and a missed id is easy to skip. G5 (covers list) prevents that.

Covers: G5 (covers list)

## Decisions

### D1 (boundary in the lead) — The slice lead replaces the footprint table

- **Date:** 2026-12-04 · **Area:** Technical spec
- **Why:** The footprint table was an index of boundary changes pointing at slices. Readers could not tell that from the heading. A boundary sentence on the slice is the same fact, next to the work.
- **Rejected:** Keeping the table and adding a glossary line that explains it.

### D2 (shared stays put) — Shared is not turned into slices

- **Date:** 2026-12-04 · **Area:** Technical spec
- **Why:** Shared is the promotion bucket for items two slices use. Making it a slice, or several slices, hides that rule and blows up ids. Size is a smell: move items back to an owner.
- **Rejected:** Splitting Shared when it feels large. Renaming only, without saying what may live there.

### D3 (data shapes) — Data shapes, not Data models

- **Date:** 2026-12-04 · **Area:** Technical spec
- **Why:** Shapes is too vague. Data models suggests stored records. The section also holds request payloads and view data.
- **Rejected:** Keeping the name Shapes. Using Data models.

### D4 (covers bullets) — One scan line per bullet

- **Date:** 2026-12-04 · **Area:** Phase packet
- **Why:** Covers is a trace, and a paragraph trace is hard to check. Bullets match how the rest of a packet is skimmed.
- **Rejected:** A table of ids. That is heavier than the job.
