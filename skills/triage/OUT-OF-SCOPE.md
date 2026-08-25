# Out-of-Scope Knowledge Base

The `.out-of-scope/` directory in a workspace stores persistent records of rejected design requests. It serves two purposes:

1. **Institutional memory**: why a request was declined, so the reasoning isn't lost when the request is closed
2. **Deduplication**: when a new request comes in that matches a prior rejection, the skill can surface the previous decision instead of re-litigating it

## Directory structure

```
.out-of-scope/
├── dark-mode.md
├── customizable-dashboards.md
└── mascot-illustrations.md
```

One file per **concept**, not per request. Multiple requests asking for the same thing are grouped under one file.

## File format

The file should be written in a relaxed, readable style, more like a short design rationale than a database entry. Use paragraphs and examples to make the reasoning clear and useful to someone encountering it for the first time.

```markdown
# Dark Mode

This product does not support dark mode or user-facing theming.

## Why this is out of scope

The design system's color tokens are a single-theme palette resolved
at the primitive level: there is no semantic token layer to switch on.
Supporting themes would require:

- Introducing a semantic token layer between primitives and components
- Re-auditing every component's contrast in a second palette
- Redrawing the illustration set, which bakes in light backgrounds

This is a significant design-system rework that doesn't align with the
product's focus. Theming is a concern for teams that embed or
white-label the product, and they restyle it downstream.

## Prior requests

- #42: "Add dark mode support"
- #87: "Night theme for accessibility"
- #134: "Dark theme option"
```

### Naming the file

Use a short, descriptive kebab-case name for the concept: `dark-mode.md`, `customizable-dashboards.md`, `mascot-illustrations.md`. The name should be recognizable enough that someone browsing the directory understands what was declined without opening the file.

### Writing the reason

The reason should be substantive: not "we don't want this" but why. Good reasons reference:

- Product scope or design philosophy ("This product focuses on X; theming is a downstream concern")
- Design-system constraints ("Supporting this would require Y, which conflicts with our Z token architecture")
- Strategic decisions ("We chose pattern A instead of B because...")

The reason should be durable. Avoid referencing temporary circumstances ("we're too busy right now"); those aren't real rejections, they're deferrals.

## When to check `.out-of-scope/`

During triage (Step 1: Gather context), read all files in `.out-of-scope/`. When evaluating a new request:

- Check if it matches an existing out-of-scope concept
- Matching is by concept similarity, not keyword: "night theme" matches `dark-mode.md`
- If there's a match, surface it to the lead: "This is similar to `.out-of-scope/dark-mode.md`. We declined this before because [reason]. Do you still feel the same way?"

The lead may:

- **Confirm**: the new request gets added to the existing file's "Prior requests" list, then closed
- **Reconsider**: the out-of-scope file gets deleted or updated, and the request proceeds through normal triage
- **Disagree**: the requests are related but distinct, proceed with normal triage

## When to write to `.out-of-scope/`

Only when a **design-request** (not a ux-issue) is *rejected* as `declined`. This applies to contributions exactly as it does to requests: a rejected contributed design is recorded here so the same idea doesn't return as a fresh mockup.

Do **not** write here when something is closed as `declined` because it's **already designed**. That's a built pattern, not a rejected one; recording it would poison the dedup checks with false rejections. Instead, the closing comment points to where the pattern already lives.

The flow:

1. Lead decides a design request is out of scope
2. Check if a matching `.out-of-scope/` file already exists
3. If yes: append the new request to the "Prior requests" list
4. If no: create a new file with the concept name, decision, reason, and first prior request
5. Post a comment on the request explaining the decision and mentioning the `.out-of-scope/` file
6. Close the request with the `declined` label

## Updating or removing out-of-scope files

If the lead changes their mind about a previously declined concept:

- Delete the `.out-of-scope/` file
- The skill does not need to reopen old requests; they're historical records
- The new request that triggered the reconsideration proceeds through normal triage
