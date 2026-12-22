# TeamCare Claude plugins

Internal Claude Code plugins for the TeamCare team.

## teamcare-sprint

Connects Claude Code to the Sprint Board in the Internal Team Hub. You act as yourself, signed in with your TeamCare Google account.

### Install

In Claude Code:

```
/plugin marketplace add NobleDentistry/teamcare-claude-plugins
/plugin install teamcare-sprint@teamcare
```

### First run

1. Run `/mcp`, pick **plugin:teamcare-sprint:teamcare-sprint**, and sign in with your TeamCare Google account. Approve the "Connect Claude Code" screen.
2. Try `/teamcare-sprint:my-week` (or just `/my-week` if nothing else uses that name).

If Claude says you're "not linked to a Sprint Board person", sign in once at https://internal.teamcaredental.com. If that doesn't fix it, ask a Sprint admin to add you to the board.

### Commands

- `/teamcare-sprint:my-week [week] [person]`: your week, or a teammate's, in queue order with hours versus capacity.
- `/teamcare-sprint:board-add [links, names or what came up]`: turns tickets into board cards (normal, small stuff or emergency) assigned to anyone you can plan for. Claude shows the cards as a table and adds them only after you say yes. Needs Sprint Board edit access.
- Moving a card: ask Claude to move it up or down a queue, or push it to a later week. Claude shows the change and the queue afterwards, and moves it only after you say yes.
- Editing a card: ask Claude to change anything the Hub's card editor can, such as the title, notes, ClickUp link, due date, owners, estimate, captain or kind. Claude shows the change as before and after, and makes it only after you say yes. Board permissions apply, and Claude tells you if a change didn't go through.
- `/teamcare-sprint:update [card] [what changed]`: sets a card's progress or landing stage (PR open, ready, deployed), with undo.
- `/teamcare-sprint:eod [date]`: fills in today's hours, drafts your EOD, shows you the exact message, and posts it to your EOD channel in Slack as you only after you say yes. Pass a date to close a day you missed (this week or last). Claude also gathers the day's PRs and commits, puts each on its card, asks whether you want to add a Loom, and can attach screenshots you drag in from Finder. Screenshots must come from local dev or staging with fake data, never production.
- `/teamcare-sprint:days-off [who] [dates]`: adds or removes days off for anyone (Sprint admins only). Paste a TimeBot request and Claude reads it.

### Updating

```
/plugin marketplace update teamcare
```

Claude asks before every call to the board, and always before adding a card. Don't add these tools to your allow list.
