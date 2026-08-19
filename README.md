# claude-skills

Reusable [Agent Skills](https://docs.claude.com/en/docs/agents-and-tools/agent-skills) for Claude Code and other Claude surfaces, maintained by [doughawk.design](https://doughawk.design).

Each skill is a folder containing a `SKILL.md` — portable markdown with YAML frontmatter, no build step.

## Skills

| Skill | What it does |
| --- | --- |
| [`make-a-plan`](skills/make-a-plan/SKILL.md) | The front door for any coding task. Interviews you first, confirms a short brief **before any code exists**, then plans, splits into workstreams, and delegates execution to smaller-model subagents (most capable model orchestrates). Degrades gracefully to plan + sequential execution on tools without subagents. |

## Install

**Per project (recommended for teams)** — commit the skill into your repo so everyone who clones it gets it:

```bash
mkdir -p .claude/skills
cp -r skills/make-a-plan .claude/skills/
```

**Personal (all projects on your machine):**

```bash
mkdir -p ~/.claude/skills
cp -r skills/make-a-plan ~/.claude/skills/
```

**Packaged `.skill` file** — grab it from [Releases](../../releases); it can be saved directly into a Claude profile.

## Usage

Type `/make-a-plan` at the front of any coding request, or just ask for non-trivial build/fix/scaffold work — the skill triggers on its own. Say "just go" to skip the interview; trivial one-liners never trigger it.
