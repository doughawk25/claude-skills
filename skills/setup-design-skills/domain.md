# Domain Docs

How the design skills should consume this project's domain documentation when exploring the design or the workspace.

## Before exploring, read these

- **`CONTEXT.md`** at the workspace root — the **design glossary**: canonical names for components, patterns, flows, and states, plus the synonyms the team deliberately avoids. Or:
- **`CONTEXT-MAP.md`** at the workspace root if it exists: it points at one `CONTEXT.md` per context. Read each one relevant to the topic.
- **`docs/adr/`**: the **design ADRs** — records of design decisions and the alternatives they beat (why navigation is a tab bar, why inline editing won over modals). Read the ones that touch the area you're about to work in. In multi-context workspaces, also check the per-context `docs/adr/` for context-scoped decisions.

If any of these files don't exist, **proceed silently**. Don't flag their absence; don't suggest creating them upfront. The `/domain-modeling` skill (reached via `/grill-me` and `/improve-design-system`) creates them lazily when terms or decisions actually get resolved.

## File structure

Single-context workspace (most projects):

```
/
├── CONTEXT.md
├── docs/adr/
│   ├── 0001-tab-bar-navigation.md
│   └── 0002-inline-editing-over-modals.md
└── src/
```

Multi-context workspace (presence of `CONTEXT-MAP.md` at the root):

```
/
├── CONTEXT-MAP.md
├── docs/adr/                          ← product-wide decisions
└── src/
    ├── checkout/
    │   ├── CONTEXT.md
    │   └── docs/adr/                  ← context-specific decisions
    └── onboarding/
        ├── CONTEXT.md
        └── docs/adr/
```

> **Personas:** design engineers keep per-context files beside the code (`src/<context>/`). Pure designers and design leads in a workspace without a `src/` tree use `docs/contexts/<context>/` instead. Either way, `CONTEXT-MAP.md` points at the actual locations, so consumers follow the map and never guess.

## Use the glossary's vocabulary

When your output names a design concept (in a ticket title, a spec, a crit note, a component or flow name), use the term as defined in `CONTEXT.md`. Don't drift to synonyms the glossary explicitly avoids.

If the concept you need isn't in the glossary yet, that's a signal: either you're inventing language the project doesn't use (reconsider) or there's a real gap (note it for `/domain-modeling`).

## Flag ADR conflicts

If your output contradicts an existing design ADR, surface it explicitly rather than silently overriding:

> _Contradicts ADR-0002 (inline editing over modals), but worth reopening because…_
