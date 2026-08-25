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

## Product-design skill set

A complete design workflow: 31 skills that run one main flow — fragment → brief → explore → prototype → crit → spec → handoff — plus on-ramps, upkeep, and vocabulary layers, for three personas: the pure product designer, the design engineer, and the design team lead. Adapted from [mattpocock/skills](https://github.com/mattpocock/skills) by Matt Pocock (MIT); [SOURCES.md](SOURCES.md) maps every skill to its original.

**Getting started**

Install `ask-doug` first — it's the router that tells you which skill fits your situation:

```bash
npx skills@latest add doughawk25/claude-skills --skill=ask-doug
```

Run `/setup-design-skills` before your first real flow — it configures where briefs, specs, and tickets live.

Grab the whole set at once with `--skill '*'` (note: that installs everything in this repo, including `make-a-plan` and `design-system-guardrails` above). Every skill also installs individually with `--skill=<name>`, and each has a packaged `.skill` file on the [releases page](https://github.com/doughawk25/claude-skills/releases/latest).

**The skills**

| Skill | What it does |
| --- | --- |
| **Router** | |
| `ask-doug` | Points you to the right skill for your situation. |
| **Main flow: fragment → brief → explore → prototype → crit → spec → handoff** | |
| `grill-me` | Interviews you to sharpen a fragment into a brief. |
| `research` | Investigates a question against primary sources, leaves cited notes. |
| `to-questionnaire` | Turns a question only someone else can answer into a form. |
| `prototype` | Builds a throwaway prototype that answers one design question. |
| `crit-loop` | Runs critique-then-revise cycles at agreed checkpoints. |
| `design-review` | Reviews a design revision against the design system and the brief. |
| `frontend-code-review` | Reviews front-end code against repo conventions and the spec. |
| `to-spec` | Turns the conversation into a full design spec. |
| `to-tickets` | Splits a spec into tracer-bullet tickets with blocking edges. |
| `implement` | Builds a ticket to spec, critting and reviewing along the way. |
| `handoff` | Writes a portable handoff doc for another agent or colleague. |
| **On-ramps** | |
| `triage` | Moves incoming design requests through triage into agent-ready briefs. |
| `diagnosing-ui-bugs` | Diagnoses hard front-end bugs where the build doesn't match the design. |
| `diagnosing-ux-issues` | Diagnoses hard UX issues where users struggle for no obvious reason. |
| `wayfinder` | Maps a huge, foggy effort as decision tickets, resolved one-by-one. |
| **Design-system health** | |
| `improve-design-system` | Surveys the design system for deepening opportunities, ranked as a report. |
| **Vocabulary underneath** | |
| `domain-modeling` | Builds and sharpens the project's design language and glossary. |
| `design-system-architecture` | Shared vocabulary for designing deep, well-seamed components. |
| **Standalone** | |
| `grilling` | The relentless-interview primitive underneath `grill-me` and other skills. |
| `design-ops-wizard` | Walks a human through design-ops steps only they can do. |
| `wait-what` | Re-pitches the last message in plain language when it didn't land. |
| `loop-me` | Grills you into specs for recurring design-ops workflows. |
| `teach` | Teaches a concept over multiple sessions in a stateful workspace. |
| `writing-fragments` | Mines raw fragments for a piece of design writing. |
| `writing-beats` | Assembles mined fragments into a journey of beats. |
| `writing-shape` | Shapes raw material into a finished article, paragraph by paragraph. |
| `writing-for-agents` | Reference for writing skills, AGENTS.md, briefs, and other agent-read docs. |
| `claude-handoff` | Hands the conversation to a background agent that keeps working. |
| `git-guardrails-claude-code` | Blocks destructive git commands like push and reset --hard. |
| **Precondition** | |
| `setup-design-skills` | Configures where briefs, specs, and tickets live before first use. |

## Installing

The `npx skills` one-liners above are the fastest path — the [skills CLI](https://skills.sh) clones this repo and copies the chosen skill into your agent's skills directory (project-level by default, `-g` for user-level), and works for Claude Code and most other coding agents. Beyond that, there are three manual ways, depending on who should have access.

**Project install** — commit the skill folder at `.claude/skills/<name>/` in a shared repo, and everyone who clones that repo gets the skill automatically.

**Personal install** — copy the folder to `~/.claude/skills/<name>/` on your own machine, and it's available across every project you work on there.

**Packaged `.skill` file** — download the `.skill` file from a release and save it into a Claude profile in one click; good for sharing a skill with someone outside a repo. Unzip it if you need the plain folder back.

## Releases

Every release attaches each skill's packaged `.skill` file as an individual download. Use the `/releases/latest/download/<skill-name>.skill` links above if you always want the current version — they redirect to whatever the latest release published.
