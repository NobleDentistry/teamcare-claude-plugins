---
description: Add cards to the Sprint Board (normal, small stuff or emergency) and assign them to anyone, after you confirm
argument-hint: "[ClickUp links, names, or what came up]"
---

Use the sprint-board skill.

Arguments: $ARGUMENTS. They can be empty: then use what this conversation already discussed.

1. Call `whoami`. If the person isn't linked to the board, show its message and stop.
2. Work out the cards to add from the arguments and this conversation: ClickUp tasks already discussed, and phrases like "this one to Ameer as an emergency". If the person asks for new ClickUp tasks and ClickUp tools are connected, create those first and use their links.
3. Show every proposed card in one table:

   | # | Title | Owner(s) | Hours | Week | Kind | Position | Due | ClickUp | Captain |

   - Kind is normal, small stuff or emergency. Week is its Monday date (default this week).
   - Position is top, bottom or "before <card>" (default: emergencies on top, others at the end). Due is a date only if the person gives one. Use `list_people` to check owners' capacity and days off when it helps.
   - Never invent hours. Ask, or use the ClickUp estimate and say it came from ClickUp.
   - Leave Captain blank unless the person names one; the board picks its default.
   - Titles use patient IDs only, never patient names.
4. Ask the person to confirm or edit the table. Don't call `add_card` until they say yes.
5. Call `add_card` once per confirmed card.
6. For each result, show the card, each owner's queue position, and for an emergency how many of their cards moved down. Name any cards in `no_longer_fits` and offer to push them to next week with `move_card`, only on a yes. If there's a `place_error`, the card was saved at its default spot: say so and don't add it again. If `add_card` refuses (a name matches several people, the ticket is already on that week, no edit access), quote its message and ask how to proceed. Never retry with a guess.
