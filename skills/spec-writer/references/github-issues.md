# GitHub Issues

## Hierarchy

GitHub has no native "Epic" issue type. The closest built-in structure is **sub-issues** — a parent issue with linked child issues, shown as a progress bar on the parent. Some orgs additionally enable custom **Issue Types** (e.g. defining "Epic" and "User Story" as types), similar to Linear's custom types. If a GitHub MCP is connected, use it to check the actual repo/org for custom issue types, existing labels, and open milestones instead of assuming — then tell the user what you found so they can correct it. Without MCP access, ask if the user's org has these configured before assuming plain issues.

## Default mapping (no custom issue types)

- **Epic** → a parent tracking **Issue**: Title, and a Description body containing either a task-list checklist of the sub-issues or (if sub-issues are enabled in their org) actual linked sub-issues. Milestones are another option for grouping if the team prefers that over parent/child issues — ask if unclear.
- **User story / Task** → a regular **Issue**, optionally linked as a sub-issue of the epic's tracking issue.

## Diagrams

GitHub renders Mermaid source natively in issue/PR bodies — a fenced ` ```mermaid ` code block is enough, no PNG fallback needed.

## Fields to consider for an Issue

- **Title**: per the title format rules in the main SKILL.md.
- **Body**: Markdown description. Write acceptance criteria as a `- [ ]` checklist — this is the GitHub-native way to represent them and it renders as trackable checkboxes.
- **Labels**: for type/priority/area, if the repo uses a labeling convention — ask rather than inventing label names that might not exist in their repo.
- **Milestone**: if they're using milestones for grouping instead of (or alongside) sub-issues.
- **Assignees**, **Projects** (GitHub Projects custom fields like estimate/priority, if they use Projects).
