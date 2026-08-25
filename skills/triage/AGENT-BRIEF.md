# Writing Agent Briefs

An agent brief is a structured comment posted on a request or contribution when it moves to `ready-to-build`. It is the authoritative design specification that an agent (or builder) will work from. The original request and discussion are context: the agent brief is the contract.

The brief states **what should be designed or built**, which stretches to both surfaces: for a request, that's designing the change from nothing; for a contribution, it's what's left to do *to the attached design*: finish it, close gaps, address crit points. Same principles either way; the contribution example below shows the difference.

## Principles

### Durability over precision

The request may sit in `ready-to-build` for days or weeks. The design files and the product will change in the meantime. Write the brief so it stays useful even as frames are renamed, pages reorganised, or components refactored.

- **Do** describe flows, states, and behavioral contracts
- **Do** name specific components, token roles, or pattern contracts the agent should look for or modify
- **Don't** reference frame names, page positions, or layer paths: they go stale
- **Don't** reference node IDs or canvas coordinates
- **Don't** assume the current file structure will remain the same

### Experiential, not procedural

Describe **what the user should experience**, not **how to construct it**. The agent will explore the design system fresh and make its own construction decisions.

- **Good:** "The card component should accept an optional `badge` slot that renders above the title"
- **Bad:** "Open the Cards page and add a badge layer to the frame in the top-left"
- **Good:** "When a search returns no results, the user should see an empty state with a suggested next action"
- **Bad:** "Duplicate the results frame and swap in the illustration"

### Complete acceptance criteria

The agent needs to know when it's done. Every agent brief must have concrete, checkable acceptance criteria. Each criterion should be independently verifiable.

- **Good:** "Every screen in the flow has designed empty, loading, and error states"
- **Bad:** "The flow should feel complete"

### Explicit scope boundaries

State what is out of scope. This prevents the agent from gold-plating or making assumptions about adjacent flows.

## Template

```markdown
## Agent Brief

**Category:** ux-issue / design-request
**Summary:** one-line description of what needs to happen

**Current experience:**
Describe what the user encounters now. For ux-issues, this is the struggle.
For design-requests, this is the status quo the design builds on.

**Desired experience:**
Describe what the user should encounter after the work is complete.
Be specific about edge cases, empty states, and error conditions.

**Key surfaces:**
- `ComponentName`: what needs to change and why
- Token role: what it currently covers vs what it should cover
- Flow boundary: any new screens or states needed

**Acceptance criteria:**
- [ ] Specific, checkable criterion 1
- [ ] Specific, checkable criterion 2
- [ ] Specific, checkable criterion 3

**Out of scope:**
- Thing that should NOT be changed or addressed in this request
- Adjacent flow that might seem related but is separate
```

## Examples

### Good agent brief (ux-issue)

```markdown
## Agent Brief

**Category:** ux-issue
**Summary:** Card titles truncate mid-word, producing unreadable labels

**Current experience:**
When a card title exceeds two lines, it is clipped at a fixed height
regardless of word boundaries. Users see titles that end mid-word
(e.g. "Quarterly revenue proj") with no way to read the full text.

**Desired experience:**
Titles truncate at the last word boundary before the two-line limit
with an ellipsis, and the full title is available on hover/focus
(tooltip on pointer devices, accessible name everywhere).

**Key surfaces:**
- The `Card` component's title slot: truncation behavior changes,
  no layout change
- Tooltip pattern: reuse the existing one; the full title must also
  be exposed to assistive tech

**Acceptance criteria:**
- [ ] Titles under two lines are unchanged
- [ ] Titles over two lines end at a word boundary with an ellipsis
- [ ] The full title is reachable on hover, focus, and via screen reader
- [ ] Behavior is specified for every card size variant

**Out of scope:**
- Changing the two-line limit itself
- Card body text truncation
```

### Good agent brief (design-request)

```markdown
## Agent Brief

**Category:** design-request
**Summary:** Design empty states for every list surface in the app

**Current experience:**
When a list has no items (projects, notifications, search results),
the user sees a blank region. There is no explanation of why it's
empty or what to do next. Each surface fails differently.

**Desired experience:**
Every list surface has a designed empty state built from one shared
pattern: a short explanation of why it's empty and a single suggested
action. First-run emptiness ("you haven't created anything yet") reads
differently from filtered-out emptiness ("no results match").

**Key surfaces:**
- A new `EmptyState` pattern: illustration slot, one-line explanation,
  one action; must compose from existing type and spacing tokens
- The distinction between first-run and no-results variants: both
  covered by the same pattern with different content contracts

**Acceptance criteria:**
- [ ] An `EmptyState` pattern exists with first-run and no-results variants
- [ ] Every list surface in the current app map has a designed empty state
- [ ] Each empty state names exactly one suggested action
- [ ] The pattern uses existing tokens; no new colors or type styles

**Out of scope:**
- Error and loading states (separate request)
- Onboarding checklists or multi-step first-run tours
```

### Good agent brief (contribution)

For a contribution, "Current experience" describes the state of the attached design, and the brief asks the agent to finish or fix it rather than design from scratch.

```markdown
## Agent Brief

**Category:** design-request
**Summary:** Finish the contributed mobile navigation redesign

**Current experience:**
The contribution replaces the hamburger menu with a bottom tab bar.
The happy path is designed and matches the design system's tab pattern.
Two gaps remain: there is no design for more than five destinations
(the overflow case), and the selected-state contrast fails the
system's accessibility baseline.

**Desired experience:**
The tab bar handles any number of destinations (overflow resolves to
a "More" destination), and every state meets the contrast baseline.
The contributed happy path is kept as-is.

**Key surfaces:**
- The contribution's tab bar component: add the overflow behavior;
  reuse the existing sheet pattern for the "More" destination
- Selected-state token: use the system's interactive-selected role
  instead of the custom color the contribution introduced

**Acceptance criteria:**
- [ ] Overflow behavior is designed for six or more destinations
- [ ] All tab states pass the design system's contrast baseline
- [ ] No new tokens; the custom selected color is replaced
- [ ] The contributed happy-path screens are visually unchanged

**Out of scope:**
- Tablet and desktop navigation
- Changing which destinations appear in the tab bar
```

### Bad agent brief

```markdown
## Agent Brief

**Summary:** Fix the navigation

**What to do:**
The nav feels off. Look at the main file and fix it.
The frame near the top of page 2 has the issue.

**Files to change:**
- Homepage v3 (final) (frame "Nav copy 2")
- Mobile explorations page
```

This is bad because:
- No category
- Vague description ("feels off")
- References frame names and page positions that will go stale
- No acceptance criteria
- No scope boundaries
- No description of current vs desired experience
