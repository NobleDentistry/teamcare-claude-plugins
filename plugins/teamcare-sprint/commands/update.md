---
description: Update a Sprint Board card's progress or landing stage (PR open, ready, deployed) after you confirm
argument-hint: "[card or ClickUp link] [what changed]"
---

Use the sprint-board skill.

Arguments: $ARGUMENTS. If empty, work out the card and the change from this conversation (the PR just opened, the ticket just finished).

1. Call `whoami`. If the person isn't linked to the board, show its message and stop.
2. Find the card with `find_card` (ClickUp ID first, then title words). If several match, list them and ask which.
3. Propose the change in one line: card, percent before → after, landing before → after, and a short note. Landing past Building needs 100%: if they say "PR is open" on a card below 100%, propose `percent: 100` with `landing: "pr_open"` together. Only a captain or Sprint admin can set Ready to deploy or Deployed.
4. Ask the person to confirm. Don't call `update_card` until they say yes.
5. Call `update_card`. Show before → after, and say they can undo it; if they ask, call `undo_update` with the returned `receipt_id`.
6. If it refuses, quote the message exactly and explain it.
