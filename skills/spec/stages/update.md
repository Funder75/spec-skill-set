# Update

Brings active folders and project settings from an older version up to date. Run it only when the user asks, or says yes to an offer. No other step updates a folder on its own.

1. **Find what is behind.** Read [SCHEMA_VERSION](../SCHEMA_VERSION). If it cannot be read, stop. Compare it with `schema_version` in:
   - the one folder the user named, or every active folder in the chosen `spec_docs`
   - that `spec_docs/README.md`, in the line under **Project conventions**

   A missing number means version 1. Skip `archive/` always, and refuse a path inside it. An epic has no number of its own, but some steps name epics. Skip a folder that has no `<slug>.md`, and say so.
2. **List the steps** from [UPDATE_CHANGES.md](../UPDATE_CHANGES.md) that lead from that number to the current one. If one is missing in between, stop.
3. **Ask once.** Say in plain words what will change in which folders. Wait for a yes.
4. **Apply each step in order.** Follow its text. When a step asks for the user, ask, then go on.
5. **Write the new number** in each folder and in the README.
6. **Is there a backlog?** When `spec_docs` has no `backlog.md`, create it, or offer to rename `ideas.md` or `todos.md`: [spec-docs.md](../spec-docs.md) › Backlog. Ask in step 3.
7. **Run the checker** on each folder you changed. Fix what the update caused. Report what was wrong before.

Tell the user what changed, in which folders. Do not add steps to the list, and do not change the version number of this skill.
