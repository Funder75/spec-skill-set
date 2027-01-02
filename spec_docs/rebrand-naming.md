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

## In play

1. **Arcrite Spec** — Best of the list. Arch + rite hits ritual/canon without sounding academic. Spoken: “run this through Arcrite Spec…” lands. Coin feels inventable; no hard hit in a quick search. Risk: “rite” can read religious/ceremonial to some ears; still the clearest wanted-feeling match.
2. **Arqis Spec** — Clean opaque coin; /q/ gives distinctiveness vs Arch*. Spoken is OK if you commit to “AR-kiss” or “AR-kwis” and stick to it. Metaphor is thinner (structure via Arch echo only). Ownability looks freer than Arqen/Arxen. Risk: spelling → pronunciation drift.
3. **Arken Spec** — Sayable, brand-y, soft Arch echo. Spoken test passes. Risk: Tolkien Arkenstone gravity; also generic fantasy-product vibes. Worth a deep-check only if you want more English-feeling than Arqis.
4. **Arka Spec** — Short and sayable, but the coin is thin: Arka is a real name/word in several languages. Feels less “ours” than Arcrite/Arqis. Borderline — mutate further or drop.

These coins predate the January 2027 round below, which has a newer brief.

---

## Latest round: writing-first direction (January 2027)

**In short:** No name chosen. The brief moved from "harness for AI agents" to "writing clear specs and steering them". Spec Director is the strongest candidate so far, but it is not felt to be perfect.

### Brief for this round

- **Focus.** Writing specifications, steering them, and keeping them clear and concise. Do not target AI agents in the name.
- **Length.** A longer or multi-word name is fine. The abbreviation and skill name come after the name is chosen.
- **Ring.** The name needs a ring to it. A correct idea that sounds flat is not enough.
- **Spec in the name.** The last request was for names that all contain "spec".
- **Inspiration words.** regulator, nutshell, concise, pithy, succinct, incisive, conical, hone, whetstone.

This brief is newer than the positioning under **What we are naming** and the coins under **In play**. Where they differ, start from this one.

### Reactions so far

| Name | Idea | Outcome |
| ---- | ---- | ------- |
| **Spec Director** | You direct; the spec carries it out | Liked most; not perfect |
| **Spec Tailor** | Spec cut to fit, nothing extra | Considered; two close lookalikes |
| **Nib** | Pen tip: broad idea to fine line | Liked; too crowded |
| **Step by Spec** | Guided stages, led by the spec | Right idea, no ring |
| **Sharp Nib** | Incisive pen | Rejected: sounds like C# and F# |
| **Whetstone** | Hones a rough idea | Asked for; too crowded |

- **Spec Director, for:** it says "spec" and "steering", and it needs no explanation. No product with that name was found.
- **Spec Director, against:** it can sound like a job title, and clear and concise is left to the tagline.
- **Spec Tailor, for:** it is warmer, and it says concise. Measure, pattern, cut, fitting, finish map onto our stages.
- **Spec Tailor, against:** it is weak on steering, because the tailor does the work.

### Suggested, no reaction yet

- **Up to Spec.** Everyday phrase for "meets the standard". It says quality more than steering.
- **Stage Directions.** Short written lines that steer a performance, and our workflow runs in stages. It lacks "spec".
- **Spec Direction.** Like "art direction": a craft, not a job title.
- **Spec-in-Chief.** From "editor-in-chief". Playful.
- **Spec & Span.** From "spick and span": clean and tidy, from idea to done.
- **Nibmeister.** The expert who grinds a pen nib to suit its writer.
- **Nib & Tuck.** From "nip and tuck": small, precise trims.
- **Also raised.** Short Sharp Spec, Cut to Spec, To the Letter, Spell It Out, Plain Spec, Spec Producer, Bespec, Circumspec.

### What we learned

- **Ring comes from a beat or an image.** A repeatable phrase or one sharp picture works better than an accurate description.
- **Short everyday words are mostly gone.** AI coding tools have taken many of them.
- **Judge collisions by weight.** A known, similar product should block a name. An unused hobby project need not.
- **Steering is the hard part.** Most names that say concise do not say who is in charge.

### Limits of the checks

Candidates were checked to different depths on npm, PyPI, GitHub, and web search. Domains were not checked. Trademarks got one web search, for Nib only. "Free" here means "nothing found", not cleared for use.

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
| 1 | **Spec signal optional, not banned.** A Spec* / *spec name is still fully in play if it clears collisions and wins on sayability + ownability + prefix. Spec is not *required*; Specmill is not privileged just for containing “Spec.” Non-Spec and Spec* compete on equal footing. |
| 3 | **Short prefix matters a lot.** Invented or shortened forms are OK when memorable and clear; every command should read as belonging to the same skill (`/<prefix>-create`, `/<prefix>-implement`, …). Opaque-short beats long-readable when those conflict. |
| 4 | **Agent-agnostic.** Name and positioning must not lock to Cursor (see `docs/hosts/README.md`). |

---

## Crowded neighborhoods (harder ownability — not automatic kills)

These semantic areas are heavily claimed by adjacent tools. Hunting *only* here produces frustration; that does **not** mean Spec* / *spec is ruled out.

| Lane | Status | Why careful |
| ---- | ------ | ----------- |
| Spec* / *spec | **Still in play** — crowded, higher ownability bar | OpenSpec, Spec Kit, SpecForge, SpecRail, ReSpec (W3C), cospec (multiple), … Known collisions stay dead; new Spec* coins / compounds can still win if freer + stronger on spoken test + prefix |
| Rail / Jig / Forge | Avoid as primary | SpecRail, CodeRail, AgentRail, Jig (agent harnesses), SpecForge |
| Ghost / stealth coder | Avoid | Interview-cheating / invisible assistants |
| Hold / stop / gate-as-pain | Avoid | Reads as friction to the coder; wrong emotional sell |
| Rudder / Helm | Avoid | Rudder = major agent harness; Helm already skipped earlier |

**Spec* policy:** optional signal, equal competition with non-Spec. Prefer a coined Spec* that we can own over a contested dictionary Spec* neighbor. Do not treat “left Spec*” as a goal in itself.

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
| Nib | Crowded | waagbo/nib: spec and implement skills; several coding agents; mynib.dev (PRD writer); npm and PyPI taken |
| Fine Nib | Avoid | Plugin name used by waagbo/nib |
| Whetstone | Crowded | calebini/whetstone: spec sharpening; iliaal/whetstone: agent plugin; npm and PyPI taken |
| Spec Tailor | Burned nearby | leonardopordeus/tailor-spec: near-identical skill; AmanKtyr/Tailor: spec-driven framework. Both tiny |
| Spec Director | Nothing found | Nearest is Intertek SpecDIRECT, a building-products database |
| Up to Spec | Nothing found | Checked on npm, PyPI, GitHub, and web |
| Stage Directions | Nothing found | No spec or coding tool by this name |
| Nibmeister / Nib & Tuck | Nothing found | Nibmeister is a real fountain-pen term |
| True to Spec | Burned nearby | Used as a slogan by two agent tools |
| Showrunner | Burned nearby | Coding-agent session tool and a Claude Code skill |
| Spec Maestro / Spec Conductor | Burned nearby | Tiagofv/spec-maestro; several Conductor spec workflows |
| Clearspec / Specwright / Throughline | Burned nearby | Existing AI coding or requirements tools |
| Plain Spec | Minor | Small PlainSpec standard on GitHub |

---

## Candidate scratchpad

Not a shortlist vote. Capture reactions and open questions.

### Specmill (working title only)

- **Idea:** Spec + mill (precision shaping / CAD-to-code machining).
- **Slash sketch:** `/smill-*` (5 chars).
- **Pros:** Precision metaphor; `/smill-*` is short and family-clear; likely freer than Ghost/reSpec/cospec.
- **Cons:** Spec* neighborhood is crowded (higher collision bar, not a ban); “mill” may feel colder than ritual/steer metaphors; easy to over-weight because it’s familiar.
- **Status:** Provisional working title for docs that already say Specmill — **not accepted as final.** Compete on equal footing with other Spec* and non-Spec candidates.

Draft promotion thoughts *if* Specmill won (do not treat as decided scope):

- Plugin display name Specmill; skills split under `/smill-*` (explore, create, promote, plan, implement, next, archive, …).
- Artifact naming sketch: `<slug>.smill.md` vs keep current extensions — open.
- Alias one release (`/spec`) vs hard cut — open.
- Repo rename vs brand-only — open.
- Provisional copy:
  - Logline: Specmill — Stage-gated specification workflow and execution harness for AI coding agents.
  - Hook: Move from rough concept to verified implementation without losing control of your codebase. Specmill guides you and your AI agent through explicit, reviewable stages—design spec, technical spec, implementation plan, and code execution—catching design flaws upstream and keeping autonomous coding strictly aligned with your decisions.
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

### Blind / informed sparks (stems, not finals)

Post–blind + informed rounds: few keepers. Treat these as **stems for coinage**, not shortlist winners.

| Spark | Keep as | Notes |
| ----- | ------- | ----- |
| Arch | Stem only | Strong structure / intentional-form charge; spoken test OK; `/arch-*` clean. Bare **Arch** almost certainly fails ownability (Arch Linux, architecture-as-category, crowded product space). Mutate or blend — don’t ship naked Arch. |
| Praxis | Stem / shorten | Metaphorically close (practice vs theory → design → verified build). Fights “everyday English > exotic jargon.” Full `/praxis-*` hits the 6-char ceiling. Prefer opaque-short (**Prax** / `/prax-*`) or a coin from the stem over the lecture-hall form. |

Do not deep-check bare Arch or bare Praxis until a coined/shortened form beats them on ownability + prefix.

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

1. ~~Must the name keep a Spec signal?~~ → Settled: optional, not banned. Spec* / *spec still compete. See Criteria.
2. Which 2–3 names (Spec* or non-Spec, including coins from Arch/Praxis/Spec stems) survive saying them out loud — and yield a short, memorable, family-clear prefix?
3. ~~Opaque-short vs long-readable prefix?~~ → Settled: short + family-recognisable; invent/shorten OK. See Criteria.
4. ~~Agent-agnostic?~~ → Settled: yes. See Criteria.
5. When chosen: plugin id, repo name, artifact extension (`.spec.md` vs new), and `/spec` alias policy.

---

## How to continue

1. Score **Spec* and non-Spec equally** on metaphor + spoken test + short brandable prefix + ownability. Spec* is crowded, not ruled out.
2. **Coinage is the active route** after blind/informed rounds: stem → mutate/blend → spoken + prefix filter → deep-check only survivors. Prefer clear-and-ours invented forms over contested dictionary brands. Spec is a valid stem alongside Arch / Praxis.
3. React to the active shortlist + Arch / Praxis / Spec stems (keep / kill / coin); invent prefixes early (`/<x>-implement` test).
4. Deep-check at most 5–8 survivors; append to Collision log.
5. Draft logline + slash map only for names still standing (host-agnostic copy).
6. Choose → write rebrand promotion scope → promote implementation work from `todos.md`.

---

## Blind naming prompt (paste into a fresh agent)

Domain-blind on purpose: do **not** tell the agent what the product is. Use this to escape Spec*/agent-tool associations.

```text
You are a brand naming partner. Invent product names from feeling and structure only — not from a known category. Do not ask what the product is. Do not guess the industry. Do not steer toward software, AI, developer tools, docs, or “specs.”

What the name must evoke
- A known sequence of stages people move through on purpose (ritual / canon), not chaos
- Precision and refinement: rough idea → shaped, trusted outcome
- A human stays in control while something powerful carries the work forward
- Steering, coordinating, guiding — not blocking, freezing, or “stop”
- Everyday English metaphors beat exotic shop jargon
- Clear and ownable beats clever and contested

Emotional don’ts
- No “hold / stop / gate / friction” as the brand feeling
- No invisibility, ghost, stealth, or “it works while you disappear”
- No bare category words alone (e.g. just “Harness,” “Framework,” “Process”)
- No names that only make sense after a long explanation

Hard constraints
- 1–2 words preferred; coined compounds OK if sayable
- Must sound natural in: “run this through ___ before we finish”
- Must support a short command-style prefix (about 3–6 letters) that still feels like the same family (e.g. /____-start, /____-finish)
- Prefer names that could belong to a craft, ritual, journey, or precision practice — without locking to one industry

Output
1. 25 names across at least 5 different metaphor families (not 25 variants of one idea)
2. For each: name, 3–6 letter prefix sketch, one-line why it fits the feeling, one risk (confusion / tone / overused word)
3. Then pick your top 8 and rank them for: sayability, distinctiveness, and “family prefix” strength
4. End with 5 wildcards you’d only dare after the safer list — still following the emotional don’ts

Stay abstract. If you catch yourself naming for code, agents, documents, or checklists-as-docs, discard that lane and invent a new metaphor family.
```

---

## Informed naming prompt (paste after blind / creative rounds)

Use when the agent has already done a blind round (and optionally a creative off-course round). Give it the real product, burned lanes, and shortlist sparks — still demand new names. Spoken test is the primary filter.

```text
You are a brand naming partner. You already did a blind round and a creative off-course round. Those surfaced mostly known/dead lanes plus a few interesting sparks. Now you get the real product and the real constraints. Use them. Still invent new names — do not only remix the shortlist.

What this product is
- A repo-canonical, stage-gated spec-to-code workflow and execution harness for AI coding agents
- Stages: design → tech → plan → implement → archive, with human review/Close
- Positioning: move from rough concept to verified implementation without losing control of the codebase
- Explicit, reviewable stages; catch design flaws upstream; keep autonomous coding aligned with decisions
- Host-agnostic (AI coding agents, not Cursor-locked)
- Working title only (not privileged): Specmill — Spec + mill; prefix sketch /smill-*

What the name must evoke
- Ritual / canon: stages as a known sequence; repo artifacts as authority
- Precision, refinement, shaping
- Coordinator / harness / steered process — human stays in control while power carries the work
- Everyday English metaphors > exotic shop jargon
- Clear and ownable > clever and contested

Emotional don’ts
- No hold / stop / gate / friction as the brand feeling
- No ghost / stealth / invisibility / “it works while you disappear”
- No bare category words alone (Harness, Framework, Process, Driven)
- No names that only make sense after a long explanation

Crowded / burned lanes
- Spec* / *spec: crowded neighborhood, NOT ruled out. Known dead: reSpec/ReSpec, cospec, SpecForge, SpecRail. New Spec* names still compete if ownable + sayable + strong prefix. Spec signal is optional, not banned.
- Avoid as primary: Rail / Jig / Forge; Rudder / Helm; Ghost*; Hold / Gate-as-pain
Known dead or burned nearby: Ghost Coder, reSpec/ReSpec, cospec, Rudder, Signoff, Jig, SpecForge/SpecRail/AgentRail/CodeRail, Hone/Steward/Marshal; avoid Coldread-as-brand; Kerf/Datum-as-CAD if metaphor-only

Active metaphor sparks already on the table (compete with; do not treat as winners)
Course, Bearing, Rein, Rig, Temper, Gauge, Charter, Score, Caliber, Conductor
Also: Specmill as working title only — equal footing with other Spec* and non-Spec names.

Hard naming constraints
- Prefer short. One word ideal. If two words, they MUST contract cleanly into one brandable form (like SpecMill → Specmill / SpecMill), sayable as a single name
- Must sound natural in the spoken test: “run this through ___ before we finish”
- Must support a short slash-family prefix (~3–6 chars), always recognisable as the same skill family (/____-create, /____-implement, …). Opaque-short beats long-readable when those conflict
- Invented/shortened forms OK when memorable and clear
- Distinct from the burned list above

How to work (use these as tools, not decoration)
1. Start from the product truth + wanted associations + burned lanes — then invent NEW metaphor families, not just variants of Course/Bearing/Rig/Specmill
2. For every candidate, run the spoken test out loud: “run this through ___ before we finish.” Kill anything that sounds awkward, bureaucratic, painful, or category-generic
3. Immediately sketch the contracted one-word form (if compound) and the 3–6 letter prefix. If contraction or prefix is weak, the name fails
4. Prefer names that pass the spoken test AND own a clean prefix over names that are merely clever

Output
1. 20 NEW names across at least 5 metaphor families you did not already lean on in prior rounds (label the family). Include a mix of Spec*-shaped and non-Spec names (roughly balanced is fine); Spec* is allowed and competitive — skip only known-dead collisions (reSpec, cospec, SpecForge, SpecRail, …)
2. For each: name · contracted one-word form (if needed) · 3–6 letter prefix · one-line fit to product · spoken-test verdict (pass/fail + why) · one collision/tone risk
3. Kill list: 8 names you almost suggested but rejected (and why — usually spoken test, contraction, or known-dead collision)
4. Top 8 ranked for: spoken-test strength, short-name/contraction quality, prefix family strength, distinctiveness from burned neighbors (Spec* and non-Spec ranked in one list)
5. For the top 3 only: draft the one-liner in the form “___ — …” matching the product positioning (host-agnostic)

Do not rehash Ghost/Hold/Promptbook/Collet/Datum/Rudder/Rail/Jig/Forge. Do not pad with long uncontractable two-word phrases. Do not avoid Spec* on principle. The spoken test is the best filter we have — use it ruthlessly.
```

---

## Coinage prompt (paste after blind / informed — active route)

Use when dictionary hunts and blind/informed rounds stalled. Goal: **ownable invented or shortened stems** that pair cleanly with Spec as the product name — e.g. **Chartr Spec** (coin + Spec). Slash commands are deferred (later: `/chartr` from the coin alone); do not optimize for prefix in this pass.

```text
You are a brand naming partner doing a COINAGE pass. Do not hunt for another perfect existing English word. Invent and mutate.

Context
- Product: repo-canonical, stage-gated spec-to-code workflow and execution harness for AI coding agents (design → tech → plan → implement → archive; human review/Close)
- Wanted feeling: ritual/canon of stages; precision/refinement; human steers while power carries the work
- Avoid as primary: Rail/Jig/Forge, Rudder/Helm, Ghost*, Hold/Gate-as-pain
- Product-name pattern for this pass: **[Coin] Spec** — invent a short ownable coin, then combine with Spec (Chartr Spec, Prax Spec, …). Spec is the category signal; the coin carries ownability + identity
- Bare Spec* compounds (Specmill-style) and non-Spec-only names are still allowed if strong — but prefer coins that work as “[Coin] Spec”
- Everyday English metaphors beat exotic jargon — but opaque-short coined forms are explicitly OK when memorable
- Prefer clear and ours over clever and contested
- Working title Specmill is NOT privileged — compete on equal footing
- Slash / skill-command prefix is OUT OF SCOPE for this pass — ignore /____-* for now

Stems already on the table (use as material, not as final answers)
- Arch — keep the structure/intentional-form charge; bare Arch fails ownability; mutate or blend
- Praxis — practice-vs-theory charge; full form is too academic; prefer Prax-class shorts or coins from the stem
- Spec — the pairing half of “[Coin] Spec,” not something to invent around. Skip known-dead collisions only (reSpec, cospec, SpecForge, SpecRail, …)
- Earlier metaphor sparks (optional material only): Course, Bearing, Rein, Rig, Temper, Gauge, Charter, Score, Caliber, Conductor

What to invent
- Truncations, light mutations, blends of two feeling-stems, or small affix twists
- Short coined stems that sound natural when spoken with Spec: “run this through Chartr Spec before we finish”
- The coin alone should be sayable and brandable; Spec is the fixed partner word
- Opaque-short beats long-readable when those conflict

Hard don’ts
- No bare Arch or bare Praxis as “the answer”
- Do not pad with known-dead Spec* neighbors
- No Hold/Stop/Gate/Ghost/Rail/Jig/Forge/Rudder/Helm
- No long multi-word phrases beyond the “[Coin] Spec” pattern (coin itself should be one short token)
- No names that only work after a lecture
- Do not spend cycles on slash prefixes or command maps

How to filter (ruthless)
1. Spoken test with Spec attached: “run this through ___ Spec before we finish.” Awkward / bureaucratic / painful / category-generic → kill
2. Coin alone: short, ownable, memorable — if the stem is a common product noun or famous brand, mutate further
3. Ownability gut-check on the full “[Coin] Spec” form — Spec* neighborhood is crowded; the coin must carry distinctiveness. Not a free pass because Spec is in the name

Output
1. 24 coined stems across at least 6 different construction tactics (label the tactic: truncate / mutate / blend / affix / respell / other). At least 6 from Arch or Praxis/Prax stems; the rest from new or other stems. Present each as “[Coin] Spec” (and note if a bare Spec* or coin-only form is stronger)
2. For each: full product form ([Coin] Spec) · coin alone · stem/tactic · spoken-test verdict (pass/fail + why) · one collision/tone risk
3. Kill list: 10 near-misses you rejected (and why)
4. Top 10 ranked for: spoken-test strength with Spec, coin distinctiveness/ownability, sayability of the pair
5. For top 3 only: one-liner “[Coin] Spec — …” (host-agnostic product positioning)

Do not pad with real words that are already crowded brands. Coinage means invent a stem we can own; Spec is the partner word, not the invention.
```
