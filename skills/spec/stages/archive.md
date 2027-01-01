# Archive

Finishes a spec and moves its folder to `archive/`. The approval of the design covers this step, so usually it happens by itself.

## Is anything missing?

1. **Every phase is `Done` or `Deferred`,** and the checker, `scripts/validate` in this skill's folder, finds no errors. If not, name what is open and stop. On a small page, every **Done when** line is ticked and **Result** is filled in.
2. **Compare the result with the plan.** Read the goals, the technical rules, and each phase's **Changed from the plan** and **Left for later**. Look at the code on the **File** lines. Change no code. It is a gap when:
   - a goal has no visible result in the code
   - a rule is broken, or its file or symbol is gone, and nothing explains it
   - a change from the plan is written down nowhere else
3. **Write "As built"** in the main file: in a few bullets, where things ended up. List each gap there, and under **Left for later** with a place to follow it up. On a small page, **Result** is enough.

## Move or ask

| Situation | What to do |
| --------- | ---------- |
| No gap, and the user approved the design or chose `risky work only` | Move it, and say so in the final message |
| Any gap | Ask. Name each gap, and suggest fixing it now or moving on |
| `every step`, or the user only asked you to check | Ask |
| The user asked to archive | Move it. Ask first only when there is a gap |

On "no", leave the folder where it is and keep what you wrote.

## Move

1. The target is `archive/<slug>/` in the same `spec_docs`. If it exists, stop and say so. Never overwrite.
2. For a linked ticket, do the check in [linear-sync/status.md](linear-sync/status.md) › Before closing the ticket.
3. Move the whole folder. Rename nothing in it.
4. Set `progress: archived`, only after the move has worked.
5. When `epic` names an epic, set `**Status:** done` on the entry with this slug, in the same `spec_docs`. Look in the active folder first, then in `archive/`. If it is missing, mention it and go on.
6. Update the ticket when the check allowed it.
7. Send the [final message](../running.md#the-final-message).

A folder in `archive/` is not archived again, and not changed except to correct its text.
