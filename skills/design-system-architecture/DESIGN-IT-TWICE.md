# Design It Twice

When the user wants to explore alternative interfaces for a chosen deepening candidate, use this parallel sub-agent pattern. Based on "Design It Twice" (Ousterhout) — a principle design already knows: your first idea is unlikely to be the best. Designers sketch two IA structures before committing; do the same for a component API.

Uses the vocabulary in [SKILL.md](SKILL.md): **module**, **interface**, **seam**, **adapter**, **leverage**.

Works at any scale: two prop/variant shapes for a component, two slot structures for a pattern, two IA structures for a navigation redesign.

## Process

### 1. Frame the problem space

Before spawning sub-agents, write a user-facing explanation of the problem space for the chosen candidate:

- The constraints any new interface would need to satisfy (states it must cover, content it must accept, contexts it must survive: themes, locales, breakpoints)
- The dependencies it would rely on, and which category they fall into (see [DEEPENING.md](DEEPENING.md))
- A rough illustrative sketch — a prop table, a slot diagram, or a boxes-and-labels IA outline — to ground the constraints; not a proposal, just a way to make the constraints concrete

Show this to the user, then immediately proceed to Step 2. The user reads and thinks while the sub-agents work in parallel.

### 2. Spawn sub-agents

Spawn 3+ sub-agents in parallel. Each must produce a **radically different** interface for the deepened module.

Prompt each sub-agent with a separate brief (which screens consume it, the coupling details, the dependency category from [DEEPENING.md](DEEPENING.md), what sits behind the seam). The brief is independent of the user-facing problem-space explanation in Step 1. Give each agent a different design constraint:

- Agent 1: "Minimize the surface: aim for 1–3 props or top-level sections max. Maximise leverage per thing a consumer learns."
- Agent 2: "Maximise flexibility: slots, composition, extension points for cases you can't predict."
- Agent 3: "Optimise for the most common consumer: make the default case zero-configuration."
- Agent 4 (if applicable): "Design around adapters for cross-seam dependencies: vendor kits, sibling libraries, platform variants."

Include both [SKILL.md](SKILL.md) vocabulary and the project's design glossary (from domain-modeling) in the brief so each sub-agent names things consistently with the architecture language and the product's own language.

Each sub-agent outputs:

1. Interface (props/variants/slots — or Figma component properties and usage rules — plus content constraints, state coverage, and accessibility guarantees)
2. Usage example showing how a screen consumes it
3. What the implementation hides behind the seam
4. Dependency strategy and adapters (see [DEEPENING.md](DEEPENING.md))
5. Trade-offs: where leverage is high, where it's thin

### 3. Present and compare

Present designs sequentially so the user can absorb each one, then compare them in prose. Contrast by **depth** (leverage at the interface), **locality** (where change concentrates), and **seam placement**.

After comparing, give your own recommendation: which design you think is strongest and why. If elements from different designs would combine well, propose a hybrid. Be opinionated: the user wants a strong read, not a menu.

> **In this setup:** for component-scale candidates, sub-agents can mock each interface as switchable variants via the prototype skill, or stage the contenders side by side in a Figma file for the comparison step.
