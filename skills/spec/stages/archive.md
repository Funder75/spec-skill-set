# Archive

Writes the result, keeps what was learned, and moves the folder to `archive/`.

## Is anything missing?

1. **Everything is done.** Every phase is `Done` or `Deferred`, or every check is ticked. If not, name what is open and stop.
2. **Compare the code with the design.** Read each result under **Done when**, and the rules in the technical spec, and look at the code in the **Files** lists. Change no code. Tick each result you can confirm. It is a gap when:
   - a result cannot be seen in the code
   - a rule is broken, or its file or symbol is gone, and nothing explains it
   - something differs from the design, and the main file does not say so
3. **Write the result** at the top of the main file, in a few bullets: what people can do now, how it was checked, and what differs from the design. Name each gap. Write it once, and do not repeat the checks. On a small page, fill the **Result** line.
4. **Do the [outsider read](../design-quality.md#outsider-read)** on the top of the main file, down to **Decided for you**. Fix what it finds.

## Keep what was learned

Nobody reads archived folders again, so nothing useful may stay only there.

- **Follow-ups.** Move each open one to **Follow-ups** in `backlog.md`, with a link to where the spec will be after the move. Drop the rest and say why in the final message. Then remove the section.
- **Project settings.** Did a command fail, was one approved, or was a place harder than it looked? Suggest the change in the final message.

## Move or ask

| Situation | What to do |
| --------- | ---------- |
| A gap, or a check that waits for the user | Ask. Name it, and suggest fixing it now or moving on |
| `step by step` | Show the result and ask to archive |
| `until ready to build`, or `all the way` | Move it, and say so in the final message |
| The user asked to archive | Move it |

On "no", leave the folder where it is and keep what you wrote.

## Move

1. The target is `archive/<slug>/` in the same `spec_docs`. If it exists, stop and say so. Never overwrite.
2. For a linked ticket, do the check in [linear-sync/status.md](linear-sync/status.md) › Before closing the ticket.
3. Move the whole folder. Rename nothing in it.
4. **Repair the links.** The folder is now one level deeper, so correct its relative links. Then search the other active folders, the epics and `backlog.md` for its old address, and correct those too.
5. Set `progress: archived`, and the status line to "finished". Then run the checker, `scripts/validate` in this skill's folder, on the moved folder, and fix what it finds.
6. When `epic` names an epic, set `**Status:** done` on the entry with this slug, in the same `spec_docs`. Look in the active folder first, then in `archive/`. If it is missing, mention it and go on.
7. Update the ticket when the check allowed it.
8. Send the [final message](../running.md#the-final-message).

A folder in `archive/` is not archived again, and not changed except to correct its text.
