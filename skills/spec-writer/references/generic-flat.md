# Trello, Asana, ClickUp, Notion, Monday, and similar tools

These tools don't enforce a rigid epic/story/task ontology the way Jira does — the hierarchy comes from whatever board/project/list structure the team has set up, not from the tool itself. Ask what that structure looks like for their workspace before assuming a mapping; the notes below are starting points, not fixed rules.

## General approach

- **Epic** → whatever the team uses as a grouping container: a Trello board or list, an Asana project or section, a ClickUp folder or list. Ask which one applies. Give it a short title and a description of what the group of work covers.
- **User story / Task** → the atomic item: a Trello card, an Asana task, a ClickUp task. Title (per the format rules in the main SKILL.md) plus a description.
- **Acceptance criteria / breakdown** → a checklist on the card/task. All of these tools support checklists natively; that's the most portable way to represent acceptance criteria or a sub-breakdown without relying on tool-specific fields.

## Diagrams

None of these tools render Mermaid source natively in card/task descriptions by default. Include both the Mermaid source and a rendered PNG (see the main SKILL.md for how to render it) — don't rely on the source block alone.

## Tool-specific notes

- **ClickUp**: some plans support custom Task Types, which can include an actual "Epic" type — ask if the user's workspace has this configured before defaulting to the folder/list mapping above.
- **Asana**: subtasks are a first-class feature or a Task, distinct from the project/section grouping — if the user wants a breakdown within a story/task rather than a separate container, subtasks are usually the right fit.
- **Notion**: there's no card/task primitive at all — everything is a database entry. Ask what properties (fields) their database schema actually has rather than assuming Title/Description/Status; suggest a reasonable Title + Description if they don't have an established schema yet.
