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

1. Run `/mcp`, pick **teamcare-sprint**, and sign in with your TeamCare Google account. Approve the "Connect Claude Code" screen.
2. Try `/my-week`.

If Claude says you're "not linked to a Sprint Board person", sign in once at https://internal.teamcaredental.com. If that doesn't fix it, ask a Sprint admin to add you to the board.

Claude asks before every call to the board. Don't add these tools to your allow list.
