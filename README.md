# claude-skills

A small library of [Agent Skills](https://docs.claude.com/en/docs/agents-and-tools/agent-skills) for Claude Code and other Claude surfaces, maintained by [doughawk.design](https://doughawk.design). Each skill is a single `SKILL.md` file — portable markdown with a YAML frontmatter header, no build step, no dependencies. Useful whether you write code every day or you're describing what you want in plain English and letting Claude handle the rest.

## Skills

### make-a-plan

The front door for any coding task. Before any code exists, it interviews you and confirms a short brief, then turns that brief into a plan you approve, and delegates the actual work to smaller-model subagents so the most capable model stays focused on planning and review. It wraps up in plain language, so it works as well for a non-developer describing an idea as it does for an engineer.

Install with one command:

```bash
npx skills@latest add doughawk25/claude-skills --skill=make-a-plan
```

Or download: [the packaged skill](https://github.com/doughawk25/claude-skills/releases/latest/download/make-a-plan.skill) · [the raw SKILL.md](https://raw.githubusercontent.com/doughawk25/claude-skills/main/skills/make-a-plan/SKILL.md).
Folder: [`skills/make-a-plan`](skills/make-a-plan)

### design-system-guardrails

Keeps every UI change composed from your team's actual design system instead of one-off styles. It reads your project's existing components and tokens, builds only from what already exists, and flags anything missing — filing a component request instead of inventing a new button or color on the spot. System-agnostic: each project points it at its own design system through a `design-system.md` config file.

Install with one command:

```bash
npx skills@latest add doughawk25/claude-skills --skill=design-system-guardrails
```

Or download: [the packaged skill](https://github.com/doughawk25/claude-skills/releases/latest/download/design-system-guardrails.skill) · [the raw SKILL.md](https://raw.githubusercontent.com/doughawk25/claude-skills/main/skills/design-system-guardrails/SKILL.md).
Folder: [`skills/design-system-guardrails`](skills/design-system-guardrails)

## Installing

The `npx skills` one-liners above are the fastest path — the [skills CLI](https://skills.sh) clones this repo and copies the chosen skill into your agent's skills directory (project-level by default, `-g` for user-level), and works for Claude Code and most other coding agents. Beyond that, there are three manual ways, depending on who should have access.

**Project install** — commit the skill folder at `.claude/skills/<name>/` in a shared repo, and everyone who clones that repo gets the skill automatically.

**Personal install** — copy the folder to `~/.claude/skills/<name>/` on your own machine, and it's available across every project you work on there.

**Packaged `.skill` file** — download the `.skill` file from a release and save it into a Claude profile in one click; good for sharing a skill with someone outside a repo. Unzip it if you need the plain folder back.

## Releases

Every release attaches each skill's packaged `.skill` file as an individual download. Use the `/releases/latest/download/<skill-name>.skill` links above if you always want the current version — they redirect to whatever the latest release published.
