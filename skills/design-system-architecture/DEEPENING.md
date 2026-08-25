# Deepening

How to deepen a cluster of shallow modules safely, given its dependencies. Assumes the vocabulary in [SKILL.md](SKILL.md): **module**, **interface**, **seam**, **adapter**.

A deepening candidate usually looks like: five near-identical card variants scattered across files, a "state" that every screen rebuilds by hand, a pattern that exists only as tribal knowledge. Deepening means merging that behaviour behind one small surface.

## Dependency categories

When assessing a candidate for deepening, classify its dependencies. The category determines how the deepened module is verified across its seam.

### 1. Self-contained

Pure structure and style: layout, typography, spacing, its own states. No dependency on anything outside the system. Always deepenable: merge the shallow variants into one component and review through the new interface directly. No adapter needed. Most Button/Badge/Card consolidations are here.

### 2. Token-backed

Depends on values that vary by context but have stand-ins inside the system: theme modes (light/dark), density scales, brand palettes. Deepenable if the token binding exists. The deepened component is verified by flipping modes, not by inspecting internals. The seam is internal — consumers never see the raw values, only the component; the tokens are how its maintainers swap contexts.

### 3. Cross-team but owned

Modules from another library your organisation controls: a sibling product's component set, a platform team's primitives. Define a **contract** (interface) at the seam: which tokens, states, and content rules cross it. The deep module owns the pattern; the other library's pieces are consumed as **adapters**. Review against the contract, not against the other team's internals — their refactors shouldn't break your pattern.

Recommendation shape: *"Define a contract at the seam, wrap the platform primitive in an adapter that speaks our tokens and props, so the pattern sits in one deep module even though two teams ship pieces of it."*

### 4. True external

Third-party UI you don't control: vendor kits (date pickers, charts, maps), embedded widgets, platform-native controls. Never let vendor vocabulary reach your screens. The deepened module wraps the external piece in an adapter that translates to your tokens, props, and states; if the vendor changes or gets replaced, only the adapter changes.

## Seam discipline

- **One adapter means a hypothetical seam. Two adapters means a real one.** Don't introduce a wrapper layer unless at least two adapters are justified (typically: your themed version + the vendor original, or light + dark, or web + native). A single-adapter seam is just indirection — a component that renames a primitive and adds nothing.
- **Internal seams vs external seams.** A deep component can have internal seams (private sub-components and layer structure, used by its own maintainers) as well as the external seam at its interface. Don't publish internal sub-components through the library just because the maintainer composes with them.

## Validation strategy: replace, don't layer

- Old per-screen redlines and one-off specs for the shallow variants become waste once the deepened module's documented surface exists; delete them.
- Write new documentation and review checklists at the deepened module's interface. The **interface is the review surface**.
- Crits and design-review assert on what consumers can observe through the surface — states, content behaviour, theming — not on internal layer structure.
- Validation should survive internal refactors, since it describes behaviour, not construction. If rebuilding the auto layout or swapping a sub-component breaks the spec, the spec was reviewing past the interface.
