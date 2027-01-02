---
kind: bugfix
size: medium
epic: n/a
depends_on: n/a
work_item: n/a
tracker_spec_url: n/a
run: all the way
approved: 2027-01-02
progress: implementing
tech: emitted
schema_version: 4
---

# Short commands in Claude cloud

**Status:** waiting for the account upload and a new cloud session
**Needs you:** yes, delete the old Spec skill, upload the plugin zip, and try `/spec-create` in a new Claude cloud session
**Read more:** [design](./claude-cloud-shortcuts.design.md), [technical spec](./claude-cloud-shortcuts.tech.md)

## Decided for you

- The upload stays one Spec add-on, with every short command inside it. Reason: cloud already uses that add-on, and one upload keeps the short commands next to `/spec`.
- The packager writes `spec-plugin.zip` and stops writing `spec.skill`. Reason: the old file would still upload only `/spec`.
- The packager test is not added to the automatic test run on each change. Reason: the install-script test is also run by hand when that script changes.

## Checks

- [x] The upload file holds `/spec` and every short command (G1, G2, proves the fix). **Checked by:** `bash tests/package-claude-account-skill/run.sh`. It failed before the fix, with no `spec-plugin.zip`, and now passes 23 checks.
- [ ] In a new Claude cloud session, `/spec-create` starts creating a spec (G1). **Check by:** a new Claude Code cloud session, typing `/spec-create create a spec for a readme typo`.
- [ ] The other short commands work in that session (G2). **Check by:** the session lists them, and `/spec-explore` with a small idea gives one answer and writes nothing.
- [ ] `/spec` still works in that session (G3). **Check by:** `/spec help` in the same session.
- [x] The Claude install notes say how to put the short commands on the Claude account (G4). **Checked by:** reading `docs/hosts/claude-code.md`. It now says to upload `spec-plugin.zip` and that the short commands work in cloud.
- [x] The project's own checks pass. **Checked by:** `/bin/sh skills/spec/scripts/validate spec_docs/claude-cloud-shortcuts/`. Exit 0.
- [x] The install notes and the project readme describe the new upload. **Checked by:** reading `docs/hosts/claude-code.md` and the project readme. Both now point at the plugin zip and the account plugin.

## Details for the agent

- Read first: [technical spec](./claude-cloud-shortcuts.tech.md)
- Write the packager test first, and run it before changing the packager.
- Then write the plugin manifest, change the packager, and update the docs.
- Build `dist-claude-upload/spec-plugin.zip`. The current Spec item is a skill, so delete it, then upload the zip as a plugin. You already said yes to that upload.
- Extra care: the account upload changes what every new cloud session loads.

## Source

> "/spec-create isn't installed in this session" in Claude cloud. You need all the short commands in cloud as well. You kept the short names and said yes to replacing the Spec package on your Claude account. You chose to go all the way.
