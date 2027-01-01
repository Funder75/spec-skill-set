# Audit checklist

Used only by [stages/audit.md](stages/audit.md). Each line says when to report something. Describe the problem in plain words in the report: the name of a check is not an explanation.

For a folder from an older version, read [old-folders.md](old-folders.md) first. Old names are not findings.

## Documents: something is missing

- **Guessing.** A builder could not finish the next phase from the documents alone.
- **Status.** `progress` or `tech` does not match the files that exist.
- **Technical spec.** It is missing after planning has started.
- **Behaviour left open.** The design leaves something users would notice undecided, and it is neither under **Needs your decision** nor under **Decided for you**.
- **Bug fix.** One of its sections is missing: what happens now, what should happen, what must stay the same, the cause, how it is checked.
- **When things go wrong.** Empty, error or no-access states are missing where people or stored data are involved.
- **Results and parts.** A result or a part is delivered by no phase, or in a medium spec covered by no check.
- **Checks.** A phase has no check for what it delivers, or a check does not say how. A bug fix has no check that proves the fix.
- **Needs you.** A migration, secret, sign-in or stored-data change is in a phase that says `no`. A result only a person can judge has no `after:`.
- **Files.** A **Files** list is missing, or names something that does not exist and is not marked new.
- **Exact values.** A command, route or code is described instead of written out. A rule with several conditions has no table or examples.
- **Callers.** Code calls what will change, and the technical spec does not say so.
- **Question in the way.** An open question stops the phase that is next.

## Documents: two places disagree

- **Done when** and **Not included** contradict, or a phase builds something that is not included.
- The technical spec decides something the design does not, or differs from it.
- Two rules, or a rule and a data shape, contradict.
- The same word means two things.
- The same fact is told in two sections of the design, in different words.
- A phase needs something that an earlier phase left for later.
- A difference from the design is not under **Result**, or the design was changed after the build started without a word about it.
- Another active spec changes the same thing, or expects the opposite.
- The checks differ from the commands in the project settings.

## Code

- The behaviour breaks a rule, or differs from the design.
- A phase is `Done` and what it delivers is not there, a check is not ticked, or a ticked check does not say how it was checked. A phase the user had to judge has no note that they did.
- The code is further along than the status says. See [stage-detection.md](stage-detection.md) › Built already.
- The change touches files that no **Files** list names, and nothing explains it.
- A test cannot fail: it is empty, always true, or does not test the behaviour.
- New code does something that nearby code already did. A new file has no reason.
- Something was built that no document mentions.

## Easy to read

Length alone is not a finding.

- **What changes** or **Why** is missing or holds code names.
- The design uses words that only this workflow knows, or labels outside parentheses. The checker's warnings show where.
- A short form is not explained, a sentence is hard to follow, or a table cell holds a paragraph.
- The same fact is explained in two documents.

## Could be better

- There are more phases than needed, or two that always go together.
- **Extra care** is missing where it is needed, or stands on every phase.
- **Needs you** says yes where a test or a screenshot would do.
- A risk has already been dealt with.
- The spec is larger than the change needs.
- A follow-up in the folder is not in `backlog.md`, and the folder is finished.
