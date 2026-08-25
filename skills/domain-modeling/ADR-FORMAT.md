# ADR Format

ADRs live in `docs/adr/` and use sequential numbering: `0001-slug.md`, `0002-slug.md`, etc.

Create the `docs/adr/` directory lazily: only when the first ADR is needed.

## Template

```md
# {Short title of the decision}

{1-3 sentences: what's the context, what did we decide, and why.}
```

That's it. An ADR can be a single paragraph. The value is in recording *that* a decision was made and *why*, not in filling out sections.

## Optional sections

Only include these when they add genuine value. Most ADRs won't need them.

- **Status** frontmatter (`proposed | accepted | deprecated | superseded by ADR-NNNN`): useful when decisions are revisited
- **Considered Options**: only when the rejected alternatives are worth remembering
- **Consequences**: only when non-obvious downstream effects need to be called out

## Numbering

Scan `docs/adr/` for the highest existing number and increment by one.

## When to offer an ADR

All three of these must be true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will look at the design and wonder "why on earth did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If a decision is easy to reverse, skip it: you'll just reverse it. If it's not surprising, nobody will wonder why. If there was no real alternative, there's nothing to record beyond "we did the obvious thing."

### What qualifies

- **Structural shape.** "Navigation is a persistent sidebar, not a tab bar." "Checkout is one scrolling page, not a wizard."
- **Patterns shared between contexts.** "Checkout and Account use the same address form pattern; neither invents its own."
- **Tool and system choices that carry lock-in.** Design tool, component library, icon set, type family. Not every plugin: just the ones that would take a quarter to swap out.
- **Boundary and scope decisions.** "Marketing pages own their own type scale; product surfaces use the system's." The explicit no-s are as valuable as the yes-s.
- **Deliberate deviations from the obvious path.** "We use a sheet instead of a modal because X." Anything where a reasonable reader would assume the opposite. These stop the next designer from "fixing" something that was deliberate.
- **Constraints not visible in the design.** "We can't use custom fonts because of licensing." "Touch targets must be 44pt because of the accessibility requirements."
- **Rejected alternatives when the rejection is non-obvious.** If you considered a stepper and picked a single scrolling page for subtle reasons, record it; otherwise someone will propose the stepper again in six months.
