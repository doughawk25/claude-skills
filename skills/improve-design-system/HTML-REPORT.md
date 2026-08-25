# HTML Report Format

The design-system review is rendered as a single self-contained HTML file in the OS temp directory. Tailwind and Mermaid both come from CDNs. Mermaid handles graph-shaped diagrams reliably; hand-built divs and inline SVG handle the more editorial visuals (surface tables, mass diagrams, variant collapses). Mix the two: don't lean on Mermaid for everything, it'll start to look generic.

## Scaffold

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>Design system review for {{system name}}</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script type="module">
      import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs";
      mermaid.initialize({ startOnLoad: true, theme: "neutral", securityLevel: "loose" });
    </script>
    <style>
      /* small custom layer for things Tailwind doesn't cover cleanly:
         dashed seam lines, hand-drawn-feeling arrow heads, etc. */
      .seam { stroke-dasharray: 4 4; }
      .leak { stroke: #dc2626; }
      .deep { background: linear-gradient(135deg, #0f172a, #1e293b); }
    </style>
  </head>
  <body class="bg-stone-50 text-slate-900 font-sans">
    <main class="max-w-5xl mx-auto px-6 py-12 space-y-12">
      <header>...</header>
      <section id="candidates" class="space-y-10">...</section>
      <section id="top-recommendation">...</section>
    </main>
  </body>
</html>
```

## Header

System name, date, and a compact legend: solid box = module, dashed line = seam, red arrow = override leaking out, thick dark box = deep module. No introduction paragraph. Straight into the candidates.

## Candidate card

The diagrams carry the weight. Prose is sparse, plain, and uses the glossary terms (from the design-system-architecture skill) without ceremony.

Each candidate is one `<article>`:

- **Title**: short, names the deepening (e.g. "Collapse Button's 12 booleans into variant + state").
- **Badge row**: recommendation strength (`Strong` = emerald, `Worth exploring` = amber, `Speculative` = slate), plus a tag for the dependency category (`self-contained`, `token-backed`, `cross-team`, `external` — from design-system-architecture's DEEPENING.md).
- **Modules**: monospaced list of the components/tokens/patterns involved and where they live, `font-mono text-sm`.
- **Before / After diagram**: the centrepiece. Two columns, side by side. The surface, not code: props, variants, tokens, slots. See patterns below.
- **Problem**: one sentence. What hurts.
- **Solution**: one sentence. What changes.
- **Wins**: bullets, ≤6 words each. e.g. "Crits hit one interface", "Error state stops leaking", "Delete 4 shallow card variants".
- **ADR callout** (if applicable): one line in an amber-tinted box.

No paragraphs of explanation. If the diagram needs a paragraph to be understood, redraw the diagram.

## Diagram patterns

Pick the pattern that fits the candidate. Mix them. Don't make every diagram look the same. Variety is part of the point.

### Surface table (the workhorse for shallow components)

Two prop/variant tables side by side. Before: the 12 booleans, each row a promise to support every combination. After: `variant` + `size` + `state`, with the absorbed behaviour listed faded beneath the surface line. This is the direct picture of depth: short table on top, tall behaviour underneath.

```html
<div class="grid grid-cols-2 gap-4">
  <div class="rounded-lg border border-slate-200 bg-white p-4">
    <p class="text-xs uppercase tracking-wider text-slate-500">Before — 12 props</p>
    <ul class="font-mono text-sm">
      <li>isPrimary</li><li>isDanger</li><li>isGhost</li><li>hasIcon</li>
      <li>iconLeft</li><li>isLoading</li><li>isDisabled</li>…
    </ul>
  </div>
  <div class="rounded-lg border-2 border-slate-900 bg-white p-4">
    <p class="text-xs uppercase tracking-wider text-slate-500">After — 3 props</p>
    <ul class="font-mono text-sm"><li>variant</li><li>size</li><li>state</li></ul>
    <p class="text-xs text-slate-400 mt-2">absorbed: loading, focus, truncation, RTL, a11y</p>
  </div>
</div>
```

### Mermaid graph (for override fan-out / consumption)

Use a Mermaid `flowchart` or `graph` when the point is "N screens each rebuild this state by hand, and look at the mess." Wrap it in a Tailwind-styled card so it doesn't feel parachuted in. Style with classDef to colour override edges red and the deep module dark. Before: every screen with a red edge to a hand-recoloured border. After: one edge each to the documented state.

```html
<div class="rounded-lg border border-slate-200 bg-white p-4">
  <pre class="mermaid">
    flowchart LR
      A[Checkout screen] -.override.-> C[Input border #dc2626]
      B[Settings screen] -.override.-> C
      classDef leak stroke:#dc2626,stroke-width:2px;
      class A,B,C leak
  </pre>
</div>
```

### Hand-built boxes-and-arrows (when Mermaid's layout fights you)

Modules as `<div>`s with borders and labels. Arrows as inline SVG `<line>` or `<path>` elements positioned absolutely over a relative container. Reach for this when you want the "after" diagram to feel like one thick-bordered deep module with greyed-out internals — sub-components and layer structure visible but faded — since Mermaid won't render that with the right weight.

### Cross-section (good for missing token seams)

Stack horizontal bands (`h-12 border-l-4`) to show what a value passes through. Before: raw `#6b21a8` pasted on 9 screens, no band between screen and value. After: screen → semantic token → primitive token, each band labelled.

### Mass diagram (good for "interface as wide as behaviour")

Two rectangles per module: one for interface surface area, one for the behaviour behind it. Before: interface rectangle is nearly as tall as the behaviour rectangle (shallow). After: interface rectangle is short, behaviour rectangle is tall (deep).

### Variant collapse

Before: five near-identical card components rendered as sibling boxes, differences highlighted. After: one box labelled with the unified pattern, the old five shown faded inside it as internal states.

## Style guidance

- Lean editorial, not corporate-dashboard. Generous whitespace. Serif optional for headings (`font-serif` works well with stone/slate).
- Colour sparingly: one accent (emerald or indigo) plus red for overrides leaking and amber for warnings.
- Keep diagrams ~320px tall so before/after sits comfortably side by side without scrolling.
- Use `text-xs uppercase tracking-wider` for module labels inside diagrams, so they read as schematic, not as UI.
- The only scripts are the Tailwind CDN and the Mermaid ESM import. The report is otherwise static: no app code, no interactivity beyond Mermaid's own rendering.

## Top recommendation section

One larger card. Candidate name, one sentence on why, anchor link to its card. That's it.

## Tone

Plain English, concise, but the system nouns and verbs come straight from the design-system-architecture skill. Concision is not an excuse to drift.

**Use exactly:** module, interface, implementation, depth, deep, shallow, seam, adapter, leverage, locality.

**Never substitute:** element, asset, widget (for module) · API, prop list, property panel (for interface) · boundary, layer (for seam) · wrapper (for adapter, when you mean adapter).

**Phrasings that fit the style:**

- "Button is shallow: 12 booleans, surface nearly matches the behaviour."
- "Error state leaks across the seam: every screen recolours the border by hand."
- "Deepen: one interface, one place to crit."
- "Two adapters justify the seam: light theme and dark."

**Wins bullets** name the gain in glossary terms: *"locality: inconsistency concentrates in one module"*, *"leverage: one interface, N screens"*, *"interface shrinks; behaviour absorbs the overrides"*. Don't write *"more consistent"* or *"cleaner design"*, because those terms aren't in the glossary and don't earn their place.

No hedging, no throat-clearing, no "it's worth noting that…". If a sentence could be a bullet, make it a bullet. If a bullet could be cut, cut it. If a term isn't in the design-system-architecture glossary, reach for one that is before inventing a new one.
