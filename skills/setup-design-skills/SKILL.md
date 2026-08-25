---
name: setup-design-skills
description: "Configure this project for the design skills: pick where briefs, specs, and design tickets live (GitHub, GitLab, Notion, or local markdown), set the triage vocabulary for design requests, and lay out the design glossary and design ADRs. Run once before first use of the other design skills."
disable-model-invocation: true
---

# Set Up the Design Skills

Scaffold the per-project configuration that the design skills assume:

- **Issue tracker**: where design requests, briefs, specs, and tickets live (GitHub, GitLab, Notion, or local markdown)
- **Triage labels**: the strings used for the five canonical design-triage roles
- **Domain docs**: where the design glossary (`CONTEXT.md`) and design ADRs live, and the consumer rules for reading them

This is a prompt-driven skill, not a deterministic script. Explore, present what you found, confirm with the user, then write.

## Process

### 1. Explore

Look at the current workspace to understand its starting state. Read whatever exists; don't assume:

- Is this a git clone at all? Pure-design workspaces often aren't; that rules out the GitHub/GitLab defaults. If it is: `git remote -v` and `.git/config` — which host, which project?
- `AGENTS.md` and `CLAUDE.md` at the workspace root: does either exist? Is there already an `## Agent skills` section in either?
- `CONTEXT.md` and `CONTEXT-MAP.md` at the workspace root
- `docs/adr/` and any per-context `docs/adr/` directories
- `docs/agents/`: does this skill's prior output already exist?
- `.scratch/`: a sign that a local-markdown tracker convention is already in use
- Is a Notion connector among your available tools? This decides whether Notion is offered as a first-class option or folded into "other".
- Is the `triage` skill installed? (a `triage` skill folder alongside this one, or `triage` in your available skills.) This decides whether Section B runs at all.
- Multi-context signals: a monorepo (`pnpm-workspace.yaml`, a `workspaces` field in `package.json`, a populated `packages/*` with its own `src/`) or several distinct product areas each keeping their own docs tree. These are present only in a genuinely large multi-product workspace; their absence means single-context, which is almost every project.

### 2. Present findings and ask

Summarise what's present and what's missing. Then take the sections in order. One section, one answer, then the next.

Lead each section with the recommended answer so the user can accept it in a word. Give a one-line explainer only when the choice genuinely branches; skip the section entirely when exploration already settled it (Section B when `triage` isn't installed, Section C when there's no multi-context signal).

**Section A: Issue tracker.**

> Explainer: The "issue tracker" is where design requests, briefs, specs, and tickets live for this project. Skills like `to-tickets`, `triage`, and `to-spec` read from and write to it. They need to know whether to call `gh issue create`, create a Notion page, write a markdown file under `.scratch/`, or follow some other workflow you describe. Pick the place your team actually tracks design work.

> **Personas:** design engineers usually track work where the code lives — when a remote points at GitHub or GitLab, propose that. Pure designers and design leads more often live in Notion or plain markdown — when there's no remote (or no repo at all), lead with those two instead.

Default posture: if a `git remote` points at GitHub, propose GitHub. If it points at GitLab (`gitlab.com` or a self-hosted host), propose GitLab. Otherwise (or if the user prefers), offer:

- **GitHub**: tickets live in the project's GitHub Issues (uses the `gh` CLI)
- **GitLab**: tickets live in the project's GitLab Issues (uses the [`glab`](https://gitlab.com/gitlab-org/cli) CLI)
- **Notion**: tickets live as pages in a Notion database (uses the Notion MCP connector; only offer this when exploration found it connected)
- **Local markdown**: tickets live as files under `.scratch/<feature>/` in this workspace (good for solo projects or workspaces without a remote)
- **Other** (Jira, Linear, etc.): ask the user to describe the workflow in one paragraph; the skill will record it as freeform prose

Record the choice in `docs/agents/issue-tracker.md`. The GitHub and GitLab templates carry a "PRs as a request surface" flag, defaulted **off**. Leave it off and don't raise it: a user who wants external PRs in the triage queue can flip the flag in the file later. The Notion template carries three fill-in lines (workspace, requests database, specs location) — collect those answers and fill them before writing.

**Section B: Triage label vocabulary.** Skip this section entirely if the `triage` skill isn't installed (exploration told you), since an uninstalled skill needs no labels.

If it is installed, ask exactly one question:

> Do you want to keep the default triage labels? (recommended: **yes**)

The defaults are the five canonical roles, each label string equal to its name: `needs-brief`, `blocked-on-research`, `in-crit`, `ready-to-build`, `declined`. On **yes**, write them as-is. Only if the user says no, usually because their tracker already uses other names (e.g. a Notion Status option called `In critique` for `in-crit`), collect the overrides so `triage` applies existing labels instead of creating duplicates.

**Section C: Domain docs.** Default to **single-context** (one `CONTEXT.md` + `docs/adr/` at the workspace root). This fits almost every project; write it without asking.

Offer **multi-context** (a root `CONTEXT-MAP.md` pointing to per-context `CONTEXT.md` files) only when exploration found multi-context signals. Then confirm which layout they want.

### 3. Confirm and edit

Show the user a draft of:

- The `## Agent skills` block to add to whichever of `CLAUDE.md` / `AGENTS.md` is being edited (see step 4 for selection rules)
- The contents of `docs/agents/issue-tracker.md`, `docs/agents/domain.md`, and `docs/agents/triage-labels.md` (the last only when `triage` is installed)

Let them edit before writing.

### 4. Write

**Pick the file to edit:**

- If `CLAUDE.md` exists, edit it.
- Else if `AGENTS.md` exists, edit it.
- If neither exists, ask the user which one to create; don't pick for them.

Never create `AGENTS.md` when `CLAUDE.md` already exists (or vice versa); always edit the one that's already there.

If an `## Agent skills` block already exists in the chosen file, update its contents in-place rather than appending a duplicate. Don't overwrite user edits to the surrounding sections.

The block:

```markdown
## Agent skills

### Issue tracker

[one-line summary of where design work is tracked]. See `docs/agents/issue-tracker.md`.

### Triage labels

[one-line summary of the label vocabulary]. See `docs/agents/triage-labels.md`.

### Domain docs

[one-line summary of layout: "single-context" or "multi-context"]. See `docs/agents/domain.md`.
```

Include the `### Triage labels` sub-block, and write `docs/agents/triage-labels.md`, only when `triage` is installed and Section B ran. When it isn't, both are omitted.

Then write the docs files using the seed templates in this skill folder as a starting point:

- [issue-tracker-github.md](./issue-tracker-github.md): GitHub issue tracker
- [issue-tracker-gitlab.md](./issue-tracker-gitlab.md): GitLab issue tracker
- [issue-tracker-notion.md](./issue-tracker-notion.md): Notion issue tracker
- [issue-tracker-local.md](./issue-tracker-local.md): local-markdown issue tracker
- [triage-labels.md](./triage-labels.md): label mapping (only if `triage` is installed)
- [domain.md](./domain.md): design glossary + ADR consumer rules and layout

For "other" issue trackers, write `docs/agents/issue-tracker.md` from scratch using the user's description.

### 5. Done

Tell the user the setup is complete and that `to-spec`, `to-tickets`, `triage`, `design-review`, and `implement` will now read from these files. Mention they can edit `docs/agents/*.md` directly later; re-running this skill is only necessary if they want to switch issue trackers or restart from scratch.
