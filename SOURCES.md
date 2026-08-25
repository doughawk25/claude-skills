# Sources — product-design skill set

Every skill in the product-design set (all of `skills/` except `make-a-plan` and `design-system-guardrails`, which are original) is adapted from [mattpocock/skills](https://github.com/mattpocock/skills) by Matt Pocock, MIT licensed. This file maps each skill to its origin.

Status: all rewrites landed and verified (frontmatter, cross-references, support files, config contracts) — every row is `done`.

| Final skill | Matt's original | Disposition | Status |
|---|---|---|---|
| git-guardrails-claude-code | git-guardrails-claude-code | verbatim | done |
| grilling | grilling | light edit | done |
| grill-me | grill-me | light edit, absorbed grill-with-docs | done |
| ~~grill-with-docs~~ | grill-with-docs | dropped — folded into `grill-me` | done |
| handoff | handoff | light edit | done |
| claude-handoff | claude-handoff | light edit | done |
| research | research | light edit | done |
| domain-modeling | domain-modeling | light edit | done |
| to-questionnaire | to-questionnaire | light edit | done |
| wait-what | wait-what | light edit | done |
| wayfinder | wayfinder | light edit | done |
| loop-me | loop-me | light edit | done |
| triage | triage | light edit | done |
| teach | teach | light edit | done |
| writing-fragments | writing-fragments | light edit | done |
| writing-beats | writing-beats | light edit | done |
| writing-shape | writing-shape | light edit | done |
| writing-for-agents | writing-for-agents | light edit | done |
| ask-doug | ask-matt | adapted + renamed | done |
| crit-loop | tdd | adapted + renamed | done |
| design-review | code-review | adapted + renamed | done |
| diagnosing-ux-issues | diagnosing-bugs | adapted + renamed | done |
| diagnosing-ui-bugs | diagnosing-bugs | adapted + renamed | done |
| frontend-code-review | code-review | adapted | done |
| design-system-architecture | codebase-design | adapted + renamed | done |
| improve-design-system | improve-codebase-architecture | adapted + renamed | done |
| design-ops-wizard | wizard | adapted + renamed | done |
| prototype | prototype | adapted | done |
| implement | implement | adapted | done |
| to-spec | to-spec | adapted | done |
| to-tickets | to-tickets | adapted | done |
| setup-design-skills | setup-matt-pocock-skills | replaced | done |

## Support-file changes

- **crit-loop** (was `tdd`): `tests.md` and `mocking.md` replaced by `checkpoints.md` and `placeholder-content.md`
- **design-ops-wizard** (was `wizard`): `template.sh` replaced by `template.md`
- **diagnosing-ux-issues** (was `diagnosing-bugs`): the `scripts/` repro tooling replaced by `observation-protocol.md`
- **diagnosing-ui-bugs** (also from `diagnosing-bugs`): keeps `scripts/hitl-loop.template.sh`, adapted to a front-end example (viewport resize + DevTools computed-style capture)
- **setup-design-skills** (was `setup-matt-pocock-skills`): gained `issue-tracker-notion.md` alongside the ported github/gitlab/local tracker docs
- **git-guardrails-claude-code**: verbatim, keeps `scripts/block-dangerous-git.sh`

## Dropped (5)

`migrate-to-shoehorn`, `resolving-merge-conflicts`, `scaffold-exercises`, `setup-pre-commit`, `setup-ts-deep-modules` — deep-repo engineering discipline or Matt-personal tooling; no design translation would be honest.

Also removed everywhere: `agents/openai.yaml` (unused in this setup).
