# UI Prototype

Generate **several radically different visual variations** of one screen, switchable in place, so they can be compared side by side. The user flips between variants, picks one (or steals bits from each), then throws the rest away.

If the question is about the interaction model rather than what something looks like, this is the wrong branch. Use [LOGIC.md](LOGIC.md).

> **In this setup:** Prototyping in code, scaffold with **monad** and run every variant through **design-system-guardrails** so the options stay inside the system (or are explicitly flagged as off-system explorations). Prototyping in Figma, use the **Figma MCP**: variants become clearly named sibling frames on a prototype page, flipped in presentation mode.

## When this is the right shape

- "What should this screen look like?"
- "I want to see a few options for this dashboard before committing."
- "Try a different layout for the settings screen."
- Staging the alternatives from a design-it-twice pass (see `design-system-architecture`).
- Any time the user would otherwise spend a day picking between three vague directions in their head.

## Two sub-shapes: strongly prefer sub-shape A

A UI prototype is much easier to judge when it's **butting up against the rest of the product**: real navigation, real sidebar, real content, real density. A variant on its own is a vacuum: every option looks fine in isolation. Default to sub-shape A whenever there's a plausible existing screen to host the variants. Only reach for sub-shape B if the prototype genuinely has no nearby home.

### Sub-shape A: adjustment to an existing screen (preferred)

The screen already exists. Variants are rendered **in place**, gated by a `?variant=` URL search param (in Figma: duplicated inside the real screen's frame, surrounded by the real navigation). All the existing content, data, and context stay. Only the part in question swaps. This is the default; pick it unless there's a specific reason not to.

If the prototype is for something that doesn't yet have a screen but *would naturally live inside one* (a new section of the dashboard, a new card on the settings screen, a new step in an existing flow), it's still sub-shape A. Mount the variants inside the host screen.

### Sub-shape B: a new screen (last resort)

Only use this when the thing being prototyped genuinely has no existing screen to live inside (e.g. an entirely new top-level surface, or a flow that can't be embedded anywhere sensible).

In code, create a **throwaway route** following whatever routing convention the project already uses; don't invent a new top-level structure. Name it so it's obviously a prototype (e.g. include the word `prototype` in the path or filename). Same `?variant=` pattern. In Figma, a clearly named prototype page.

Before committing to sub-shape B, sanity-check: is there really no existing screen this could be embedded in? An empty screen hides design problems that a populated one would expose.

In both sub-shapes the floating switcher is identical.

## Process

### 1. State the question and pick N

Default to **3 variants**. More than 5 stops being radically different and starts being noise, so cap there.

Write down the plan in one line, in the prototype's location or a top-of-file note:

> "Three variants of the settings screen, switchable via `?variant=`, on the existing `/settings` route."

This works whether the user is here to push back or not.

### 2. Generate radically different variants

Draft each variant. Hold each one to:

- The screen's purpose and the content it actually has to carry.
- The project's design system — existing components and tokens, whatever the system is.
- A clear name per variant, e.g. `VariantA`, `VariantB`, `VariantC` (in Figma: named frames).

Variants must be **structurally different**: different layout, different information hierarchy, different primary affordance, not just different colours. Three slightly-tweaked card grids isn't a UI prototype, it's wallpaper. If two drafts come out too similar, redo one with explicit "do not use a card grid" guidance.

### 3. Wire them together

Create a single switcher on the screen:

```tsx
// pseudo-code, adapt to the project's framework
const variant = searchParams.get('variant') ?? 'A';
return (
  <>
    {variant === 'A' && <VariantA {...data} />}
    {variant === 'B' && <VariantB {...data} />}
    {variant === 'C' && <VariantC {...data} />}
    <PrototypeSwitcher variants={['A','B','C']} current={variant} />
  </>
);
```

For sub-shape A (existing screen): keep all the existing data and context above the switcher; only the rendered subtree changes per variant.

For sub-shape B (new screen): the throwaway route under `/prototype/<name>` mounts the same switcher.

In Figma, the switcher's job is done by presentation mode: connect the variant frames so arrow keys flip between them.

### 4. Build the floating switcher

In Figma, skip this step — presentation mode already is the switcher (arrow keys flip frames).

A small fixed-position bar at the bottom-centre of the screen with three pieces:

- **Left arrow**: cycles to the previous variant (wraps around).
- **Variant label**: shows the current variant key and, if the variant has a name, that name too. e.g. `B (Sidebar layout)`.
- **Right arrow**: cycles forward (wraps around).

Behaviour:

- Clicking an arrow updates the URL search param (use the framework's router, e.g. `router.replace` on Next, `navigate` on React Router, etc) so the variant is shareable and reload-stable.
- Keyboard: `←` and `→` arrow keys also cycle. Don't intercept arrow keys when an `<input>`, `<textarea>`, or `[contenteditable]` is focused.
- Visually distinct from the screen (e.g. high-contrast pill, subtle shadow) so it's obviously not part of the design being evaluated.
- Hidden in production builds: gate on `process.env.NODE_ENV !== 'production'` or an equivalent check, so a stray prototype merge can't ship the bar to users.

Put the switcher in a single shared component so both sub-shapes can reuse it. Locate it wherever shared UI lives in the project.

### 5. Hand it over

Surface the URL (and the `?variant=` keys), or the Figma presentation link. The user will flip through whenever they get to it. The interesting feedback is usually **"I want the header from B with the sidebar from C"**, which is the actual design they want.

### 6. Capture the answer and clean up

Once a variant has won, capture the answer (which variant and why — this is crit material), then capture the prototype the way the [SKILL](SKILL.md) describes. Fold the winner into the real design and move the rest to the throwaway branch or archive page, not into the main line:

- **Sub-shape A**: fold the winner into the existing screen; drop the losing variants and the switcher from the main line.
- **Sub-shape B**: promote the winning variant to a real screen; drop the throwaway route and the switcher from the main line.

The full set of variants is the primary source, so it lands on the throwaway branch or archive page, not the bin: losing variants and the switcher left in the main line rot fast and confuse the next reader.

## Anti-patterns

- **Variants that differ only in colour or copy.** That's a tweak, not a prototype. Real variants disagree about structure.
- **Sharing too much between variants.** A shared `<Header>` is fine; a shared `<Layout>` defeats the point. Each variant should be free to throw out the layout.
- **Wiring variants to real mutations.** Read-only prototypes are fine. If a variant needs to act, point it at a stub: the question is "what should this look like", not "does the backend work".
- **Judging variants in a vacuum.** Lorem ipsum, three items where production has three hundred, no navigation around it — the variant that wins the vacuum often loses the real screen. Realistic content and real context are part of the prototype.
- **Promoting the prototype directly to production.** The variant was built under prototype constraints (no hardening, minimal states). Rebuild it properly — empty, loading, and error states included — when you fold it in.
