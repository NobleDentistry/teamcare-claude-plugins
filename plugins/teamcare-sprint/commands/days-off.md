---
description: Add or remove days off on the Sprint Board (Sprint admins only), after you confirm
argument-hint: "[who] [dates] [sick, vacation, half day…]"
---

Use the sprint-board skill.

Arguments: $ARGUMENTS. It can also be a pasted time-off request (for example from TimeBot in Slack).

1. Call `whoami`. Only Sprint admins can set days off. If the person isn't an admin, say so and suggest they ask a Sprint admin, or add it on the Hub if their access allows.
2. Work out each person, date and kind from the arguments or the pasted text: who, which days (YYYY-MM-DD), full or half day, and a short note such as "Sick leave" or "Vacation". Default to the person themselves when no one else is named. Read dates in the person's own week; don't guess a year or a month that isn't stated.
3. Show one table: | Who | Date | Full/half | Note | Add or remove |. Ask the person to confirm.
4. Only on a yes, call `set_days_off` once per person with their dates. Use `remove: true` only when they asked to take days off the board.
5. Show what was added, removed or skipped, and each week's capacity before → after. If someone is now over capacity, say by how much and suggest which card could move, but don't move it (moving cards isn't available from Claude yet).
6. If it refuses (for example no admin access, or a name matching several people), quote the message exactly.
