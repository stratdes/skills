# Linear

## Hierarchy

`Initiative` (strategic, groups Projects, maps to company goals/OKRs) → `Project` (a deliverable-focused body of work with its own milestones) → `Issue` → `Sub-issue`

Linear does not ship a fixed "Story" or "Task" issue type the way Jira does. Some teams configure custom **Issue Types** (e.g. defining "Epic" and "User Story" as types on Issues) — if the user's workspace has these, use them and treat this like a flatter version of the Jira model. If a Linear MCP is connected, use it to check for custom issue types and existing Projects/labels directly rather than asking — then tell the user what you found so they can correct it if it's stale or incomplete. Without MCP access, ask, then fall back to the default mapping below.

## Default mapping (no custom issue types)

- **Epic** → a **Project**: Title, Description, target date, and Milestones (if the epic naturally breaks into phases). Projects are the closest thing Linear has to a "this spans multiple pieces of work" container.
- **User story / Task** → an **Issue**: Title, Description, Priority, Estimate (if the team sizes work), Labels, and which Cycle/Project it belongs to.

## Diagrams

Linear doesn't render Mermaid source natively in issue descriptions. Include both the Mermaid source and a rendered PNG (see the main SKILL.md for how to render it).

## Fields to consider for an Issue

- **Title**: per the title format rules in the main SKILL.md.
- **Description**: supports Markdown; write acceptance criteria as a checklist if the story needs one.
- **Priority**: only set if the user gives you a signal — don't invent urgency.
- **Estimate**: same caveat as Jira Story Points — only if given enough info, or asked for.
- **Labels**, **Project** (which Project/epic this issue belongs to), **Cycle** (if they're sprint-planning).
