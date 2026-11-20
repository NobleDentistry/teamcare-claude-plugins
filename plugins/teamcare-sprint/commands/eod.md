---
description: Help write and send your EOD: fill in today's hours, draft the summary, preview it, then post to Slack as you
argument-hint: "[date YYYY-MM-DD] [anything to add]"
---

Use the sprint-board skill.

Arguments: $ARGUMENTS. Either can be missing: a date (default today) and extra notes.

1. Call `whoami`, then `my_day` for the date. If no date was given and yesterday (in the person's time zone) has no EOD yet, ask whether they're closing yesterday; if so, use yesterday's date for every step below.
2. Hours: show what's logged against the 8h target. Ask what's missing; never guess. For each answer, propose the entry (the card it was for, hours, and a short note; meeting or review time goes on the card it was about), confirm, then call `log_hours`. Hours can't be logged for future dates. Cards whose progress changed today can be updated with `update_card` the same way, after confirming.
3. Draft the notes from this conversation and the person's work today (cards touched, PRs, blockers, tomorrow's focus). Patient IDs only, never patient names. Keep it short.
4. Call `send_eod` with `preview: true`. Show the exact message and the channel it will go to.
5. Ask the person to confirm or edit. Only on a clear yes, call `send_eod` with `preview: false` and the same notes. Never post without showing the preview first.
6. If Slack isn't connected or no channel is chosen, quote the message and point them to My Day on the Hub (https://internal.teamcaredental.com/sprint-board/me).
