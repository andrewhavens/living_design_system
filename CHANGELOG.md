# Changelog

## 0.1.0 (2026-12-05)

The first release.

- Component pages generated from the comment block above each component: its description,
  `@note`, `@example`s rendered live with their source, and an arguments table built from
  `initialize` and `@param`.
- Works with ViewComponent and Phlex components, and depends on neither.
- Pages for the parts of a design system that aren't a single component, written as
  ordinary views.
- Examples render inline in the app's own layout, and each has a page of its own.
- `mount_living_design_system` route macro and an install generator.
- Navigation partial and helpers for the app's own layout.
- A scoped stylesheet in a cascade layer, with CSS variables to restyle it.
- `example_sources_path`, a file of every example's source for Tailwind to scan.
