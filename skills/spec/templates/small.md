---
size: small
kind: {{feature | bugfix}}
work_item: {{id, or "n/a"}}
tracker_spec_url: n/a
progress: design
schema_version: {{number from SCHEMA_VERSION}}
---
<!-- One page, at most 400 words below the header. The checker reports a longer page.
     No other file goes in this folder. Remove every comment.
     When the page comes from an epic, add `epic: <epic-slug>` and `depends_on: …` to the header. -->

# {{What the user can do afterwards, in a few words}}

**What changes:** {{What people can do now that they could not before. One or two sentences, no code names.}}
**Why:** {{One sentence.}}

**Done when**
- [ ] {{Something anyone can see or try. For a bug fix, the first line is the fault that is gone.}}
- [ ] {{Something that must keep working.}}

**Not included:** {{What someone might expect but will not get.}}
**Assumption:** {{What you decided without asking, and how to change it. Repeat the line for each one. Leave it out when there is none.}}
**Files:** {{The files that change, in plain words with paths, and the tests.}}
**Needs you:** {{no | yes, and why}}

**Result:** {{Leave empty. Filled in after the work: what changed and how it was checked.}}
