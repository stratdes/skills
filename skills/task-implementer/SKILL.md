---
name: task-implementer
description: Implements a project task end-to-end starting from just a link to the ticket — fetches it via the project management tool's MCP (Jira, Linear, GitHub Issues, etc.), writes the code/tests/docs it calls for, actually verifies the implementation works, and opens a PR, without touching the ticket's own status or comments. Use this whenever the user says "implementa X", "implement this", "work on this ticket", "coge este issue y hazlo", or pastes a Jira/Linear/GitHub Issues/Trello/Asana/ClickUp link and wants it built — even without the word "implement" (e.g. a bare ticket URL plus "go", "let's build this", "ponte con esta tarea").
---

# Task Implementer

Takes a link to an already-specified task and implements it — code, tests, docs, whatever the task actually calls for — ending in an open PR, without touching the ticket's own status or comments in the tracker. That last part matters: this skill implements, the user manages the ticket's lifecycle themselves.

## Why this shape

Some tickets this skill is pointed at will already carry concrete implementation detail — endpoint contracts, named tests, diagrams, doc pointers — precisely so a step like this one doesn't have to re-derive them from scratch. Others will be thinner and looser. Either way, this has to hold together without silently inventing standards a given ticket never actually asked for.

## This is pair programming, not vibe coding

However specific or vague the ticket turns out to be, this skill is a pair-programming partner, not a hands-off code generator. A precisely written ticket can still leave a real judgment call unaddressed once you're actually in the code; a loosely written one will leave several. Either way, asking about it is not just allowed — it's the expected way to handle a genuine ambiguity, the same as it would be for a human pairing on the same ticket. Don't read "implement this" as license to guess your way through anything the ticket didn't spell out.

This doesn't mean checking in before every step — that would defeat the point of having a ticket at all, and it's its own kind of annoying (see step 10 for exactly that complaint about push/PR). Ask when there's a real fork in the road: an approach the ticket is genuinely silent on, a tradeoff worth the user's input, something that looked one way in the ticket and another way once you actually read the code. Don't ask about the mechanical stuff a competent pairing partner would just get on with.

## Process

### 1. Identify the tool and ticket from the link

Parse the URL to work out which project management tool it's from and what the ticket's identifier is. See the matching reference file for the URL shape, the MCP to use, and how to reference the ticket later on:

- `references/github.md`
- `references/jira.md`
- `references/linear.md`
- `references/generic.md` — for anything else (Trello, Asana, ClickUp, ...)

### 2. Fetch the ticket via MCP — no fallback

Check whether the matching MCP is connected. If it isn't, or the fetch fails, stop and report the problem to the user plainly — which tool, what went wrong, and that the MCP needs to be connected before you can proceed. Don't ask the user to paste the ticket content as a workaround, and don't try to fetch the page another way (scraping the URL, guessing at what the ticket probably says) — the ticket has to come from the actual source of truth, not a reconstruction of it.

Once fetched, that's the spec you're implementing. Read all of it — description, acceptance criteria, endpoint contracts, diagrams, named tests, doc pointers, ADR mentions, IaC choices, dependencies on other tickets — not just the title.

If the ticket names a dependency on other tickets, check their status via the MCP before going any further. Implementing on top of a dependency that isn't actually resolved yet produces work built on a foundation that doesn't exist — flag it to the user and let them decide whether to proceed anyway, wait, or pick a different ticket instead of pushing ahead as if the dependency were already settled.

Also check the ticket's own level. This skill is built around task-sized work — one branch, one PR — and that assumption breaks if the link actually points to an epic or a user story with several tasks underneath it. If it's not task-sized, that's a fork in the road worth raising before doing anything else: ask the user how they want to handle it (implement one specific sub-task, tackle it some other way) rather than assuming "implement this" means cramming the whole thing into a single PR.

### 3. Only implement what the ticket actually asks for

Some tickets carry a high bar — testing trophy layers, OTEL signals, documentation, ADRs, IaC tooling — spelled out explicitly wherever they apply. Others won't mention any of that. Either way, implement what's actually written in the ticket; don't impose requirements the ticket never asked for, no matter how reasonable they'd sound in the abstract. If a ticket looks thin and you think it's missing something that matters, say so to the user rather than quietly padding the implementation with requirements nobody wrote down — that's worth a conversation, not a decision to make alone.

### 4. Read the project's own conventions before writing anything

Check for a good-practices document or a `CLAUDE.md`, and read existing code for the patterns actually in use — naming, structure, error handling, how similar features were built elsewhere in the codebase. This governs coding style and structure; it doesn't override what the ticket explicitly specifies — an endpoint contract written in the ticket wins over a guess drawn from convention.

### 5. Work out how to verify the implementation

Before claiming anything works, you need to know how this project actually runs its checks:

- Look for it documented first — a README, a CONTRIBUTING doc, a good-practices doc.
- If it's not documented anywhere, introspect: `package.json` scripts, CI config files, a Makefile, whatever the project actually uses. Infer the likely commands, then propose them to the user and get confirmation before relying on them — a wrong guess here means every "it passes" claim downstream is untrustworthy, so this isn't a place to assume and move on.
- Once confirmed, this is exactly the kind of fact "Capture what you learn" (below) requires you to raise — see it for how.

### 6. Create the branch

Before touching anything, check `git status`. If there's uncommitted work sitting in the tree, don't fold it into the new branch by accident — ask the user what to do with it (stash, commit it separately, or it turns out to be relevant and belongs in this change after all) rather than assuming either way.

Check whether a branch or PR for this ticket already exists (`git branch -a`, and the tool's MCP for an open PR referencing the ticket) before creating anything new — re-implementing from scratch on a second branch when the first one is still live just produces two competing versions of the same work. If you find one, ask the user how they want to proceed instead of quietly starting over.

Figure out the actual base branch to branch from — the repo's real default (`git remote show origin` or equivalent), not an assumed `main`; plenty of repos use `develop` or something else entirely.

While still on the base branch, run the verification commands settled in step 5 once, before creating anything or changing a line of code. This is your baseline — anything already failing here was already broken before you touched the project, and you need to know that going in, so you don't spend step 8 chasing a failure you didn't cause or, worse, report your own change as broken when it's actually something pre-existing.

**If the baseline fails, stop.** Report it to the user — what failed, and how — and don't go any further: no creating the branch, no implementing on top of a base that's already broken. This isn't a judgment call to weigh case by case; a failing baseline always halts here, full stop. Fixing the base branch, if that's even what's needed, is the user's call to make, not something to route around on your own.

Name the new branch `<ticket-id>-<short-slug>` (e.g. `GH-12-add-husky-hook`). Check the repo's actual branch history first (`git log --all --oneline`, `git branch -a`) — if it already follows a different pattern (a type-prefixed folder, a different separator), match that instead of defaulting.

Confirm the branch name with the user before creating it. It's cheap to rename a branch nobody's built on yet, but everything from this point on — commits, the PR — gets built on top of it, so it's worth a moment's check rather than a rename-and-redo later.

### 7. Implement

Write the code, the tests, and the docs the ticket calls for, following the project's conventions from step 4. Ground everything in the real codebase — actual file paths, actual existing patterns, actual naming — the same way a well-written task is supposed to already be grounded in its own description.

Everything you write into the repository — code, identifiers, comments, doc content, commit messages, the PR itself later in step 10 — goes in English, regardless of what language you and the user are talking in right now. Talk to the user in whatever language they're using with you; only what actually lands in the codebase is English-only, matching the convention this project already uses elsewhere.

Keep the diff scoped to what the ticket actually asks for. Noticing something else worth fixing while you're in there is normal — mention it to the user instead of folding it into this change. A drive-by refactor or an unrelated fix bundled into the same PR makes the diff harder to review and mixes two things a reviewer would rather evaluate separately.

If the implementation needs a secret — an API key, a token, a credential of any kind — never invent a placeholder value that looks real, hardcode one, or ask the user to paste the actual value into the chat. Wire it up to be read from an environment variable (or however the project already handles secrets, if that convention exists), and tell the user which variable needs to be set and where, so they can supply the real value themselves outside this conversation.

### 8. Verify for real

Run the verification approach settled in step 5, plus any specific scenarios the ticket names explicitly (e.g. "a commit with message X is rejected by the hook"). Actually execute them and observe the outcome — don't report something as done because it looks correct on inspection. If something fails, fix it before moving on; don't hand the user a broken implementation with a caveat attached instead of a working one.

### 9. Commit

Follow the project's commit convention — use whatever step 4 already turned up (a documented convention, or the pattern visible in recent commit history) rather than assuming Conventional Commits or any other format by default; ask if it's genuinely not evident from either source. Reference the ticket using whatever auto-link syntax the tool supports (see the reference files) so the ticket and the PR end up connected without you ever having to touch the ticket directly.

### 10. Hand it back for validation, then wait — don't push or open a PR until asked

Once the implementation is committed and verified, summarize it for the user and stop there. Don't ask "want me to push and open the PR now?" — not after this summary, and not after any small fix or tweak the user asks for while reviewing. Iterating on the implementation is normal and often takes several rounds; re-raising the push/PR question on every one of those rounds is exactly the nagging this step exists to avoid. Just make the change, note that it's done, and go back to waiting.

Pushing and opening the PR still needs the user's explicit go-ahead before you do it — that part hasn't changed, and it's not something to skip. What's changed is who initiates it: you don't offer or ask, you wait for the user to actually say to push and open the PR.

When they do, the PR description needs three things:

- **A reference to the original ticket, using whatever syntax the tool actually acts on** — not just a plain link or a mention of the ID. GitHub auto-closes an issue on merge when the PR body contains `Closes #<number>` (or `Fixes`/`Resolves`); other tools have their own equivalent, or none at all. Use the exact syntax documented in the matching reference file (`references/github.md`, `references/jira.md`, `references/linear.md`, `references/generic.md`) for the tool this ticket came from, so the tool's own automation does the linking rather than a reviewer having to do it by hand.
- **A summary of what was actually done** — the implementation as it ended up, not a transcript of how you got there or the back-and-forth that shaped it.
- **Prose comments pointing reviewers at the parts of the diff that matter** — the tricky bits, the tradeoffs you made, anything a reviewer (human or an AI doing code review) would otherwise have to reconstruct by reading the diff cold. Write this as actual prose, not bullet points or checkboxes — a checklist reads like a list of boxes to tick off, not like someone explaining what to pay attention to and why. If there's nothing genuinely tricky about the change, it's fine for this part to be short; don't manufacture review points that aren't real just to fill the section.

### 11. Stop there

Don't touch the ticket's status or post comments on it in the project management tool. That part of the lifecycle is the user's call, not something this skill does on their behalf, even implicitly.

## Capture what you learn

Implementing surfaces facts about how this project actually works, the same way specifying one does — which architecture pattern it favors, how it actually runs its tests (step 5), a coding convention you only discovered by reading the existing code, that secrets are handled a particular way. That's useful for every future task-implementer run on this project, not just this one, but only if it ends up written down somewhere the next run will actually see.

So whenever you learn something like this — via MCP introspection, by asking the user, by reading the codebase, or by inferring it from how the conversation goes — confirm it with the user before treating it as settled, then suggest persisting it: in the project's good-practices document if it has one, or its default context document (`CLAUDE.md` or equivalent) if it doesn't.

**Raising this is mandatory, every time — what's optional is only the user's answer.** Don't let it slide by just because it came up naturally while you were heads-down implementing.

This is not the same thing as step 7's rule about staying scoped to the ticket, and it doesn't override it. Step 7 is about code that isn't part of what the ticket asked for — that gets mentioned, not fixed, full stop. This is about a fact worth remembering, and even here, don't assume it belongs in this PR just because you're already in the repo — ask the user whether they want it folded into this change or handled as its own separate one, the same way you would for any other out-of-scope addition.
