---
name: sprint-board
description: Work with the TeamCare Sprint Board in the Internal Team Hub through the teamcare-sprint tools. Use whenever the person mentions the sprint board, their week, their cards or queue, capacity or hours, days off, an emergency or small-stuff ticket, a ClickUp ticket on the board, what to work on next, or their standup or EOD.
---

# Sprint Board

The Sprint Board lives in the Internal Team Hub (https://internal.teamcaredental.com). Every `teamcare-sprint` tool runs **as the signed-in person**, with that person's own Hub permissions. Never try to act as someone else, and never look for another way into the board's data.

## Words the board uses

- **Week:** identified by its Monday date, e.g. `2026-11-16`.
- **Card:** one ticket on someone's week. It usually links to a ClickUp task.
- **Queue:** a person's cards in the order they should work them (`queue_rank`, 1 = next).
- **Emergency:** urgent work that jumps to the top and pushes planned work back.
- **Small stuff:** a separate bucket of short tasks, listed after the main queue.
- **Deferred:** parked. It's still on the week but not counted in planned hours.
- **Captain:** the person who reviews and approves landing a card.
- **Landing:** Building → PR open → Ready to deploy → Deployed.
- **Published / frozen:** once a person's week is published, its plan is locked. Changes then go through emergencies or carry-over.
- **Capacity:** the hours a person has that week, after days off.

## How to work

1. **Start with `whoami`.** If it says the person isn't linked to a Sprint Board person, show that message and stop.
2. For "my week" questions, use `my_week`. For someone else's week, use `team_week` with `person`.
3. To match work to a card, use `find_card`, first with the ClickUp ID (e.g. `868mwe1h4`), then with words from the title.
4. **Never invent hours, dates or estimates.** Ask the person, or use the ClickUp estimate and say that's where it came from.
5. **Adding cards is the only change Claude can make.** Use `add_card` (or the `/teamcare-sprint:board-add` steps), and only after the person has confirmed the exact card table. Moving, finishing, reordering or re-estimating cards isn't available from Claude yet: point them to the Hub (https://internal.teamcaredental.com/sprint-board/me).
6. If a tool returns an error, quote it exactly, then explain it in plain words. Never work around it.
7. **Patient privacy:** only ever use patient IDs, never patient names, in anything you write about board work, including EODs and ticket text.

## Something came up

When work appears mid-conversation (a bug report, a customer emergency, a request from Slack) and the person wants it on the board, follow `/teamcare-sprint:board-add`: propose one table of cards with owners, hours, week and kind, get a yes, then call `add_card` once per card. "Give this to Ameer as an emergency" means kind `emergency` with owner Ameer; an emergency goes to the top of that person's queue and pushes their other cards down.

## How to show a week

Keep it short:

- One line per card, in the order the tool returns them: title, hours, status/landing, and the ClickUp link if there is one. Mark emergency, small stuff, deferred and frozen cards.
- Then one line: planned hours versus capacity (and days off, if any).
- Then the next card to work on: the first card whose status isn't `done` and that isn't deferred.
- If planned hours exceed capacity, say by how much.
