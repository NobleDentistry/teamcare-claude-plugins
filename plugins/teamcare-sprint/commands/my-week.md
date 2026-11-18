---
description: Show your Sprint Board week (or a teammate's) in queue order, with hours versus capacity
argument-hint: "[week YYYY-MM-DD] [person]"
---

Use the sprint-board skill.

Arguments: $ARGUMENTS. Either one can be missing: a week (a date; use the Monday of that week) and/or a person's name.

1. Call `whoami`. If the person isn't linked to the board, show its message and stop.
2. If a person was named, call `team_week` with that person (and the week, if one was given). Otherwise call `my_week` (with the week, if one was given).
3. Show the week the way the skill describes: cards in order, then planned hours versus capacity, then the next card to work on, then a warning if it's over capacity.
