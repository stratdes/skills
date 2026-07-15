# Trello, Asana, ClickUp, and similar tools

## URL shape and ticket ID

There's no single pattern — Trello uses a short card ID in the URL, Asana and ClickUp use long numeric task IDs. Whatever the URL contains, that's the identifier to pass to the matching MCP call; there's no separate "key" to derive the way Jira/Linear have one.

## MCP

Use whichever MCP matches the tool the link points to. If none is connected, stop and report per step 2 of the main skill.

## Referencing the ticket in commits/PRs

None of these tools have a GitHub-style auto-close magic word by default. Just include the raw ticket URL in the PR description so there's a working link back to it — that's the most portable option across all of them.
