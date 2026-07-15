# Jira

## URL shape and ticket ID

`https://<site>.atlassian.net/browse/<PROJECT>-<number>` — the ticket ID is the `<PROJECT>-<number>` key (e.g. `ENG-123`). That key is what you need for the MCP call and for referencing the ticket later.

## MCP

Use the Jira MCP to fetch the issue (summary, description, acceptance criteria, issue type, epic link, custom fields). If it isn't connected, stop and report per step 2 of the main skill — don't try to scrape the Jira web UI as a substitute.

## Referencing the ticket in commits/PRs

Jira links a commit to an issue automatically whenever the commit message contains the issue key (e.g. `ENG-123`) — no special syntax needed, just include the key. Whether that also *transitions* the issue (moves it to another status) depends on whether the workspace has Smart Commits enabled, which uses a `#` command syntax like `ENG-123 #comment fixed the bug #close`. Don't rely on Smart Commits to change ticket status — the main skill's step 11 says not to touch the ticket's lifecycle, so just include the plain issue key for linking and leave status changes out of the commit message entirely.
