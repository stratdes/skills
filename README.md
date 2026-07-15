# skills

A Claude Code plugin with skills for working project tickets end-to-end, from spec to PR.

## Skills

### [spec-writer](skills/spec-writer/SKILL.md)

Helps you specify epics, user stories, and tasks for a project management tool (Jira, Linear, GitHub Issues, Trello, Asana, ClickUp, ...) through an interactive back-and-forth — asking clarifying questions, adapting terminology and fields to the target tool, and drafting titles and descriptions in English.

### [task-implementer](skills/task-implementer/SKILL.md)

Implements a project task end-to-end starting from just a link to the ticket — fetches it via the project management tool's MCP, writes the code/tests/docs it calls for, verifies the implementation works, and opens a PR, without touching the ticket's own status or comments.

## Installation

Add this repo as a marketplace and install the plugin:

```
/plugin marketplace add stratdes/skills
/plugin install skills@stratdes-skills
```

Both skills rely on an MCP connection to your project management tool (Jira, Linear, GitHub, etc.) to fetch and reference tickets — connect the relevant MCP server before using them.

## License

MIT, see [LICENSE](LICENSE).
