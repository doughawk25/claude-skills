# When to Use Placeholder Content

Placeholder (lorem, fake data, stubbed states) belongs at **content boundaries** only — material outside the question the checkpoint asks:

- Third-party content (feeds, map tiles, ads)
- Photography and illustration not yet commissioned
- Volume: rows 4 through 400 can repeat; rows 1–3 must be real
- Time and randomness — pin the clock ("3 minutes ago", fixed dates)

Don't placeholder:

- Labels, navigation, button copy — the interface IS the words
- Error, empty, and loading messages
- Any data the checkpoint's question hinges on
- Anything you control

The test: **honest placeholder marks content as out of scope for this checkpoint without changing the answer. Dishonest placeholder hides the real question.** Lorem ipsum makes every layout look fine; "John Smith" hides the German compound surname that wraps the row; a tidy 5-item list hides what the screen does with 0 or 500.

> **Personas:** For a design engineer, placeholder means fixture data and stubbed states in the prototype — same rule: stub at system boundaries (APIs, time), never the interaction under crit.

## Designing with honest fake data

**1. Pull samples from the real domain**

Drop real content shapes in rather than inventing decorative text:

> Easy to judge: actual support-ticket subjects from the backlog, real product names with their real lengths.
>
> Hard to judge: "Ticket title goes here" repeated ten times — the crit can't fail, because the content can't misbehave.

**2. Prefer specific records per state over generic filler**

Create one named sample for each state the design must handle, instead of one block of filler that stands for everything:

> GOOD: Each state has its own record
> - "Overdue invoice — 43 days, $12,400" (the alarming one)
> - "Paid invoice — closed yesterday" (the quiet one)
> - "Disputed invoice — awaiting customer reply" (the ambiguous one)
>
> BAD: Filler requires the crit to imagine the states
> - "Invoice 1", "Invoice 2", "Invoice 3"

The per-state approach means:

- Each record exercises one specific shape
- No imagination required during the crit
- Easy to see which states the design actually covers
- Edge cases (longest name, zero items, failure) become explicit records instead of afterthoughts

> **In this setup:** stock design-system components with their default content (per design-system-guardrails) are honest structural placeholders for anything outside the checkpoint; a custom-styled stand-in is not — it smuggles an unreviewed decision into the crit.
