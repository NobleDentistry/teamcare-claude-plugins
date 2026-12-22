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
2. For "my week" questions, use `my_week`. For someone else's week, use `team_week` with `person`. To see who's on the board, their capacity and days off, use `list_people`.
3. To match work to a card, use `find_card`, first with the ClickUp ID (e.g. `868mwe1h4`), then with words from the title.
4. **Never invent hours, dates or estimates.** Ask the person, or use the ClickUp estimate and say that's where it came from.
5. **Changes Claude can make, each only after the person confirms the exact change:**
   - `add_card`: new cards (`/teamcare-sprint:board-add`). Optional `position` (`"top"`, `"bottom"` or `{ "before": "<card id>" }`) places it in each owner's queue; leave it out and an emergency goes to the top, anything else to the end. Optional `due_day` (YYYY-MM-DD) sets the card's due date.
   - `move_card`: re-rank a card (`position`) or push it to a later Monday (`week`). Use the card id from `my_week`, `team_week` or `find_card`. It never moves a card to an earlier week, and a week planned by the day must be changed in the Hub.
   - `edit_card`: change any field the Hub's card editor can, on an existing card. Give only the fields that change; at least one is required.
     - **Fields:** `title` (200 characters), `notes` (2000), `clickup_url`, `due_day` (YYYY-MM-DD), `owners` (1 to 4), `hours` (0.5 to 80 in 0.5 steps), `captain`, `kind` (`normal`, `small_stuff`, `emergency`), `severity`, and the rest of the editor: `priority`, `scope`, `vendor`, `product`, `project`, `parent`, `status` (`todo`, `doing`, `blocked` with a `blocked_reason`), `tentative`, `carryover`, `background`, `weekly_budget`, `needs_colin`, `colin_note`.
     - **Clearing:** `null` clears `notes`, `clickup_url`, `due_day`, `captain`, `severity`, `vendor`, `product`, `project`, `parent` and `colin_note`; `[]` clears `scope`.
     - **Replacing:** `notes`, `owners` and `scope` replace what's there. To add to them, send the existing content plus the addition. A card holds one ClickUp link, so other links (a PR, a doc) go in `notes`. If you can't see the current notes, say they'll be replaced before asking for the yes.
     - **Confirming:** show the change as before → after (for example "Fix login: owners Ali → Saliha, 6h → 8h, due none → 2026-12-23") and call it only on a yes. Then show the returned `before` and `after` and the `board_url` link. To undo, call it again with the `before` values of the fields that changed.
     - **Duplicate ClickUp task:** it refuses a task already on another of the owners' cards that week. Quote the message and ask; pass `allow_duplicate: true` only if the person says to.
     - **Emergencies:** only Sprint Board editors can switch a card to or from emergency. On: the card goes to the top of each owner's queue in a week planned as a queue, and its owners are alerted in Slack, so say both before asking. It's refused for a card in a published plan. Off: the severity is cleared and the card keeps its place. It's refused while an owner is published, unless they added the card themselves after publishing. `severity` is only for emergencies.
     - **Not here:** week and queue position are `move_card`, progress, landing, finishing and reopening are `update_card`, and Backlog is `backlog_card`.
     - **Errors:** if it says a field didn't change, quote the error, including the part listing what did save, and don't resend the saved fields. The usual cause is that the person can't edit that card or, for `kind`, isn't a Sprint Board editor.
   - `update_card`: progress and landing stage (`/teamcare-sprint:update`); `undo_update` reverses one.
   - `log_hours`: add hours to a day on a card (meeting or review time goes on the card it was about, as Leading).
   - `send_eod`: posts the EOD to Slack as the person (`/teamcare-sprint:eod`). Always call it with `preview: true` first and show the exact text and channel; post with `preview: false` only after a clear yes. A past working day this week or last week that has no EOD yet can still be closed late with `date`. Its `cards` input adds a per-card note, Loom (`loom.com/share`) and up to 3 GitHub (NobleDentistry) or ClickUp links.
   - `screenshot_upload_url` + `screenshot_confirm`: attach a PNG or JPEG screenshot (5 MB, 5 per card per day) to one of the person's EOD cards, uploaded with the returned `curl` command. Only after the person confirms each file.
   - `set_days_off`: add or remove days off (`/teamcare-sprint:days-off`); Sprint admins only. Only use `remove: true` when asked.

   Placement rules: emergencies always sit above other cards; small stuff is its own queue; `before` must name a card in that owner's queue for that week. Anyone can place cards in their own queue; captains and Sprint admins can place them in anyone's. After `add_card` or `move_card`, show the returned queue and name any cards in `no_longer_fits`. Nothing moves to another week by itself: offer a `move_card` for each, and only on a yes. If `add_card` returns `place_error`, the card was saved at its default spot; say so and don't add it again.
6. If a tool returns an error, quote it exactly, then explain it in plain words. Never work around it.
7. **Patient privacy:** only ever use patient IDs, never patient names, in anything you write about board work, including EODs and ticket text.
8. **Screenshots:** only from local dev or staging with fake data, never production or real patient data. Say so before uploading any, and don't upload one the person can't confirm meets that.

## Something came up

When work appears mid-conversation (a bug report, a customer emergency, a request from Slack) and the person wants it on the board, follow `/teamcare-sprint:board-add`: propose one table of cards with owners, hours, week and kind, get a yes, then call `add_card` once per card. "Give this to Ameer as an emergency" means kind `emergency` with owner Ameer; an emergency goes to the top of that person's queue and pushes their other cards down.

## Through the day

- Finished a ticket or opened a PR: propose an `update_card` (100% and PR open together if needed). Remember the PR and any screenshots for the EOD.
- Spent time on something: offer to `log_hours` when the person mentions it.
- End of day: follow `/teamcare-sprint:eod`. Use `my_day` to see what's logged and whether today's EOD already went out. If it's past midnight for the person and yesterday has no EOD, offer to close yesterday instead.
- Someone's out (sick, vacation, a TimeBot request pasted in): follow `/teamcare-sprint:days-off`.

## How to show a week

Keep it short:

- One line per card, in the order the tool returns them: title, hours, status/landing, and the ClickUp link if there is one. Mark emergency, small stuff, deferred and frozen cards.
- Then one line: planned hours versus capacity (and days off, if any).
- Then the next card to work on: the first card whose status isn't `done` and that isn't deferred.
- If planned hours exceed capacity, say by how much.
