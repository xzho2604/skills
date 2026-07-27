# Pre-delivery checklist

Run this before handing the page back. Anything unchecked is a defect, not a preference.

## Self-contained

- [ ] Zero external URLs in the file. Grep it: `grep -nE 'https?://|//(cdn|fonts)\.' page.html`
      — the only acceptable hits are inside visible page copy, never in `src`, `href`,
      `@import`, or `url()`.
- [ ] All CSS and JS are inline in `<style>` / `<script>` tags.
- [ ] Images and icons are `data:` URIs or pure CSS/SVG markup written into the file.
- [ ] No webfont link. Fonts are system stacks, or an inlined `@font-face` `data:` URI.
- [ ] The page renders correctly with the network off.

## Themes

- [ ] Palette is defined as CSS custom properties on `:root`.
- [ ] Overrides exist under `@media (prefers-color-scheme: dark)`.
- [ ] Overrides also exist under `:root[data-theme="dark"]` **and**
      `:root[data-theme="light"]`, declared *after* the media query so a viewer toggle wins.
- [ ] No component styles live inside the media query — components read tokens only.
- [ ] Both themes actually checked, not assumed. Text contrast holds in both
      (≥ 4.5:1 body, ≥ 3:1 large display).
- [ ] Accent color is adjusted for dark (lighter, less saturated), not reused raw.

## Layout

- [ ] Page body never scrolls horizontally at 320px, 768px, and 1440px.
- [ ] Wide content (tables, code, diagrams) scrolls inside its own `overflow-x: auto`
      container.
- [ ] Nested flex/grid children have `min-width: 0`; grid tracks use `minmax(0, 1fr)`.
- [ ] Images have `max-width: 100%`.
- [ ] Spacing uses the chosen scale consistently; between-section gaps exceed
      within-section gaps.

## Correctness and accessibility

- [ ] Every tag closed, every attribute quoted.
- [ ] Heading levels are sequential (`h1` → `h2` → `h3`), not chosen for size.
- [ ] `:focus-visible` has a visible outline.
- [ ] `prefers-reduced-motion: reduce` is respected.
- [ ] Diagrams have a text equivalent (caption, `aria-label`, or adjacent prose).
- [ ] Information is never carried by color alone.
- [ ] `<title>` is set, concise, and stable across redeploys.

## Content integrity

- [ ] Every fact, number, name, and quote came from the user's real material.
- [ ] No lorem ipsum, no placeholder names, no invented metrics or testimonials.
- [ ] Numbered markers used only where the content is a genuine sequence.
- [ ] The page does not impersonate a real person or organization, fabricate records or
      reviews as genuine, or collect credentials.

## Design

- [ ] The plan was checked against the generic-AI-design defaults in
      `design-fundamentals.md` and none of them survived.
- [ ] Exactly one accent color, spent in one place.
- [ ] Neutrals are hue-biased, not pure grey.
- [ ] The page has one clear focal point at a distinctly larger scale.
- [ ] Swapping this design onto an unrelated subject would look obviously wrong.
