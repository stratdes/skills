# GitHub Issues

## URL shape and ticket ID

`https://github.com/<owner>/<repo>/issues/<number>` — the ticket ID is just the number, but keep the `owner/repo` context too since the MCP calls need it and there could be more than one repo in play.

## MCP

Use the GitHub MCP to fetch the issue (title, body, labels, assignees, linked sub-issues). If it isn't connected, this is exactly the "stop and report" case from step 2 of the main skill — don't fall back to fetching the issue page as plain HTML.

## Referencing the ticket in commits/PRs

GitHub auto-closes an issue when a commit or PR body on the default branch contains one of: `Closes #<number>`, `Fixes #<number>`, `Resolves #<number>` (case-insensitive, also works with the full `owner/repo#<number>` form for cross-repo references). Put this in the PR description rather than every commit — it only needs to fire once, on merge.
