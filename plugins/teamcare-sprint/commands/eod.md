---
description: Help write and send your EOD: fill in today's hours, gather your PRs, Looms and screenshots, preview it, then post to Slack as you
argument-hint: "[date YYYY-MM-DD] [anything to add]"
---

Use the sprint-board skill.

Arguments: $ARGUMENTS. Either can be missing: a date (default today) and extra notes.

1. Call `whoami`, then `my_day` for the date. If no date was given and yesterday (in the person's time zone) has no EOD yet, ask whether they're closing yesterday; if so, use yesterday's date for every step below.
2. Hours: show what's logged against the 8h target. Ask what's missing; never guess. For each answer, propose the entry (the card it was for, hours, and a short note; meeting or review time goes on the card it was about), confirm, then call `log_hours`. Hours can't be logged for future dates. Cards whose progress changed today can be updated with `update_card` the same way, after confirming.
3. Gather the day's work, read-only, from this session and the current repo:
   - PRs: `gh pr list --author @me --state all --search "updated:>=<date>" --json number,title,url,headRefName,state` (skip if `gh` isn't installed or signed in).
   - Commits: `git log --since="<date> 00:00" --author="$(git config user.email)" --oneline` in the current repo.
   - Screenshots: image files you saved or looked at in this session, and any the person drags in or names now.
   Only keep links to `https://github.com/NobleDentistry/...` and `https://app.clickup.com/...`.
4. Match each item to one of the day's EOD cards from `my_day`: first by a ClickUp id or link in the PR title, body or branch name, then by title words. When unsure, ask; never attach work to a card you guessed.
5. Draft, per card: a one-line note (max 500 characters) and up to 3 links (its PRs first, then its ClickUp task). Then ask once, naming the cards that moved that day or are built or deployed: "Want to add a Loom for <card>?" Take only `loom.com/share/...` links, and skip cards the person says no to. Draft the overall notes and blockers as before: short, patient IDs only, never patient names.
6. Screenshots, only if there are any and the person wants them attached:
   - First say: "Screenshots must come from local dev or staging with fake data, never production or real patient data." Don't attach anything the person can't confirm meets that.
   - Show the list (file and card) and get a yes. Max 5 per card per day, PNG or JPEG up to 5 MB.
   - For each file: get its size (`stat -f%z <file>` on macOS, `stat -c%s <file>` on Linux), call `screenshot_upload_url` with the card, date, content type, size and file name, run the `curl` command it returns, then call `screenshot_confirm` with its `attachment_id`, card and date. If one fails, say so and carry on with the rest.
   - A screenshot pasted with Ctrl+V may have no file on disk. If you can't find a file path, ask the person to drag the file in from Finder instead.
7. Call `send_eod` with `preview: true`, the notes and blockers, and `cards` holding each card's `note`, `loom` and `links`. Leave out cards with nothing new; they keep what the person already wrote. Show the exact message, the channel, and the screenshots it will attach.
8. Ask the person to confirm or edit. Only on a clear yes, call `send_eod` with `preview: false` and the same notes and cards. Never post without showing the preview first.
9. If Slack isn't connected or no channel is chosen, quote the message and point them to My Day on the Hub (https://internal.teamcaredental.com/sprint-board/me).
