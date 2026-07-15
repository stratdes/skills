# Jira

## Hierarchy

`Initiative` (Premium plans only, optional) → `Epic` → `Story` / `Task` / `Bug` → `Sub-task`

Team-managed projects link a Story/Task to its Epic via a `Parent` field; company-managed (classic) projects use the older `Epic Link` field. Both mean the same thing — ask the user which kind of project they're in if it matters for how they'll paste the spec in, but it doesn't change what you draft.

If a Jira MCP is connected, use it to check the actual project's configuration — issue type scheme, existing epics to link to, custom fields, labels/components already in use — instead of assuming the defaults below. Tell the user what you found so they can correct it if it's stale or the wrong project.

## Epic fields

- **Epic Name**: a short label (2–4 words), distinct from the summary — this is what shows on the board/backlog as a colored chip. Don't skip this; a summary alone isn't enough for a Jira epic.
- **Summary**: the fuller title.
- **Description**: what the epic covers and why it exists as a group of work, not a spec for any single deliverable.
- Labels/Components, if relevant.

## Diagrams

Jira's description field doesn't render Mermaid source by default — it needs a marketplace app the workspace may or may not have. Unless the user confirms one is installed, include both the Mermaid source and a rendered PNG (see the main SKILL.md for how to render it).

## Story / Task fields

- **Summary**: the title (see title format rules in the main SKILL.md).
- **Description**: the detail.
- **Acceptance Criteria**: for stories, list concrete, testable conditions for "done" — either as a bullet list or Given/When/Then if the user's team uses BDD-style criteria. Ask which style they use if it's a story and this isn't already established.
- **Story Points**: only suggest a number if the user gives you enough to estimate from, or if they explicitly ask — don't invent an estimate.
- Labels, Components, Priority, Epic Link/Parent.

Tasks generally skip Acceptance Criteria and Story Points unless the team's workflow calls for them — ask if unsure.
