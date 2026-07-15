# Linear

## URL shape and ticket ID

`https://linear.app/<workspace>/issue/<TEAM>-<number>/<slug>` — the ticket ID is the `<TEAM>-<number>` part (e.g. `ENG-123`); the trailing slug is just a human-readable title fragment and isn't needed for anything.

## MCP

Use the Linear MCP to fetch the issue (title, description, priority, estimate, project, labels). If it isn't connected, stop and report per step 2 of the main skill.

## Referencing the ticket in commits/PRs

If the repo has the Linear–GitHub integration enabled, a PR description containing `Fixes ENG-123` / `Closes ENG-123` (same magic words as GitHub issues) auto-links the PR to the Linear issue and moves it through the workflow on merge. If that integration isn't set up, including the issue key anywhere in the PR description still gives a human reader something to search for, even without the automatic linking — don't assume the integration exists without checking.
