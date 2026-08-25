---
name: design-system-architecture
description: Shared vocabulary for designing deep design systems. Use when the user wants to design or improve a component API, decide what becomes a token vs a variant vs a pattern, find components worth deepening, wrap a third-party UI kit, make a system easier to adopt or theme, or when another skill (especially improve-design-system) needs the deep-component vocabulary.
---

# Design System Architecture

Design **deep components**: a lot of behaviour behind a small surface, placed at a clean seam, verifiable through that surface. Use this language and these principles wherever a design system is being designed or restructured. The aim is leverage for consumers, locality for maintainers, and consistency for everyone.

This skill is the criteria source for **improve-design-system**: when that skill ranks improvement candidates, it ranks them against these definitions.

## Glossary

Use these terms exactly. Consistent language is the whole point.

**Module**: anything in the system with an interface and an implementation. Deliberately scale-agnostic: a token scale, a component, a pattern, a page template. When you mean a specific scale, say so ("the Button component," "the spacing tokens"); when you mean the general concept, say module. _Avoid_: element, asset, thing.

**Interface**: everything a consumer must know to use the module correctly: the props/variants/slots, but also the tokens it exposes, the states it handles, content constraints (max lengths, required icons), accessibility guarantees, and when to use it versus its neighbours. The usage docs are part of the interface. _Avoid_: API, prop list (too narrow: they name only the mechanical surface).

> **Personas:** pure designers meet the interface as Figma component properties and usage guidelines; design engineers meet it as props and types. Same surface, two renderings. Everything here applies to both.

**Implementation**: what's inside a module: layer structure, auto layout, state logic, sub-components. Distinct from **Adapter**: a thing can be a small adapter with a large implementation (a wrapped vendor date picker) or a large adapter with a small implementation (a placeholder component that just re-skins a primitive). Reach for "adapter" when the seam is the topic; "implementation" otherwise.

**Depth**: leverage at the interface. The amount of behaviour a consumer gets per unit of interface they have to learn. A component is **deep** when a large amount of behaviour sits behind a small surface: a Button with 4 props that handles every state beats one with 12 booleans. It is **shallow** when the surface is nearly as complex as what it hides.

**Seam**: a place where you can change the system without editing every screen that uses it; the *location* at which a module's interface lives. The token/component boundary, the component/pattern boundary, and the pattern/page boundary are the system's main seams. Where to put a seam is its own design decision, distinct from what goes behind it. _Avoid_: boundary (overloaded), layer (implies only vertical stacking).

**Adapter**: a concrete thing that satisfies an interface at a seam. A wrapper component that makes a vendor kit speak your tokens and props is an adapter. Describes *role* (what slot it fills), not substance (what's inside).

**Leverage**: what consumers get from depth. More capability per thing learned. One deep component pays back across N screens and M product teams.

**Locality**: what maintainers get from depth. Change, inconsistency, knowledge, and verification concentrate in one place rather than spreading across screens. Fix the component once, fixed on every screen.

## Deep vs shallow

**Deep component** = small surface + lots of behaviour:

```
┌─────────────────────┐
│   Small Surface     │  ← variant, size, state, icon
├─────────────────────┤
│                     │
│  Deep Behaviour     │  ← loading, disabled, focus,
│                     │    truncation, RTL, a11y
└─────────────────────┘
```

**Shallow component** = large surface + little behaviour (avoid):

```
┌─────────────────────────────────┐
│        Large Surface            │  ← 12 booleans, per-screen overrides
├─────────────────────────────────┤
│  Thin Behaviour                 │  ← consumer assembles the states
└─────────────────────────────────┘
```

When designing an interface, ask:

- Can I reduce the number of props/variants?
- Can I collapse booleans into one enum (12 toggles → `variant` + `state`)?
- Can I hide more decisions inside (spacing, icon placement, truncation)?

## Principles

- **Depth is a property of the interface, not the implementation.** A deep component can be internally composed of small, swappable sub-components; they just aren't part of the surface. A module can have **internal seams** (private layer structure, used by its own maintainers) as well as the **external seam** at its interface. Don't publish internal sub-components just because the maintainer uses them.
- **The deletion test.** Imagine deleting the module. If complexity vanishes, it was a pass-through: a component that only renames a primitive, a token that aliases another token nobody switches. If complexity reappears across N screens, it was earning its keep.
- **The interface is the review surface.** Consumers and reviewers cross the same seam. A design-review or crit-loop checkpoint should be answerable from the documented surface. If verifying a component means detaching instances or reading internal layers, the component is probably the wrong shape.
- **One adapter means a hypothetical seam. Two adapters means a real one.** Don't build a theming seam until a second theme exists; don't abstract "icon set" until a second icon set is real. A single-adapter seam is just indirection.

## Designing for adoption

Good interfaces make correct use the path of least resistance:

1. **Accept content, don't hardcode it.** A Card with slots for header/body/actions survives every product; a Card with baked-in copy gets detached on day one. Detachment is the design-world symptom of an interface that couldn't accept what consumers needed.

2. **Express states as variants, not overrides.** If "error state" means consumers recolour a border by hand, the state lives on every screen instead of in the component. Every documented state is behaviour behind the surface; every manual override is behaviour leaking out of it.

3. **Small surface area.** Fewer props = less to document, teach, and audit. Fewer variants = simpler QA matrix. Every prop you add is a promise to support every combination it creates.

> **In this setup:** design-system-guardrails is the enforcement arm of these principles — it polices that screens compose only from published interfaces and files a request when the surface has a gap instead of letting the gap get patched with an override.

## Relationships

- A **Module** has exactly one **Interface** (the surface it presents to consumers and reviewers).
- **Depth** is a property of a **Module**, measured against its **Interface**.
- A **Seam** is where a **Module**'s **Interface** lives.
- An **Adapter** sits at a **Seam** and satisfies the **Interface**.
- **Depth** produces **Leverage** for consumers and **Locality** for maintainers.

## Rejected framings

- **Depth as component-count or variant-count**: rewards padding the library. We use depth-as-leverage instead: behaviour delivered per thing a consumer must learn.
- **"Interface" as the prop list or the Figma property panel**: too narrow: interface here includes every fact a consumer must know, including usage guidance and content constraints.
- **"Boundary" / "layer"**: overloaded and directionless. Say **seam** or **interface**.

## Going deeper

- **Deepening a component or pattern given its dependencies**, see [DEEPENING.md](DEEPENING.md): dependency categories, seam discipline, and replace-don't-layer validation.
- **Exploring alternative interfaces**, see [DESIGN-IT-TWICE.md](DESIGN-IT-TWICE.md): spin up parallel sub-agents to design the surface several radically different ways — two component API shapes, two IA structures — then compare on depth, locality, and seam placement.
