# CONTEXT.md Format

## Structure

```md
# {Context Name}

{One or two sentence description of what this context is and why it exists.}

## Language

**Sheet**:
{A one or two sentence description of the term}
_Avoid_: Modal, drawer, tray

**Empty State**:
What a surface shows before it has any user content.
_Avoid_: Blank state, zero state

**Crit**:
A structured review of a design against its brief.
_Avoid_: Feedback session, design review meeting
```

## Rules

- **Be opinionated.** When multiple words exist for the same concept, pick the best one and list the others under `_Avoid_`.
- **Keep definitions tight.** One or two sentences max. Define what it IS, not what it does.
- **Only include terms specific to this project's context.** General design concepts (buttons, breakpoints, hover states) don't belong even if the project uses them extensively. Before adding a term, ask: is this a concept unique to this context, or a general design concept? Only the former belongs.
- **Group terms under subheadings** when natural clusters emerge. If all terms belong to a single cohesive area, a flat list is fine.

## Single vs multi-context workspaces

**Single context (most workspaces):** One `CONTEXT.md` at the workspace root.

**Multiple contexts:** A `CONTEXT-MAP.md` at the workspace root lists the contexts, where they live, and how they relate to each other:

```md
# Context Map

## Contexts

- [Onboarding](./onboarding/CONTEXT.md): first-run experience up to the first saved project
- [Checkout](./checkout/CONTEXT.md): cart, payment, and order confirmation flows
- [Design System](./design-system/CONTEXT.md): shared components, tokens, and patterns

## Relationships

- **Onboarding → Checkout**: Onboarding ends where Checkout begins; the handoff screen belongs to Checkout
- **Checkout → Design System**: Checkout consumes system components only; no local one-offs
- **Onboarding ↔ Checkout**: Shared terms for `Account` and `Plan`
```

The skill infers which structure applies:

- If `CONTEXT-MAP.md` exists, read it to find contexts
- If only a root `CONTEXT.md` exists, single context
- If neither exists, create a root `CONTEXT.md` lazily when the first term is resolved

When multiple contexts exist, infer which one the current topic relates to. If unclear, ask.
