# Design fundamentals

Read this before planning a page. It is the portable substitute for a host's built-in
design skill — everything here works in any agent, with no dependencies.

---

## The generic-AI-design defaults

These are the looks that signal "an AI made this". If your plan contains any of them,
revise it. They are not *bad* in isolation; they are exhausted, and reaching for them is
what makes a page read as machine-generated rather than designed.

| Default to avoid | Why it reads as AI |
| --- | --- |
| Warm cream background + serif headings + terracotta accent | The single most-produced LLM aesthetic |
| Near-black page with one lone acid/neon accent | Second most-produced |
| Purple → blue gradient hero | The 2023 SaaS template, still everywhere |
| Inter, Space Grotesk, or Poppins as the display face | Default-of-the-default typography |
| Emoji as section markers (🚀 Features, ✨ Benefits) | Decoration standing in for hierarchy |
| Everything centered, top to bottom | No compositional decision was made |
| Uniform rounded cards, each with a colored left rail | Card soup |
| Glassmorphism / frosted blur on everything | Effect applied without reason |
| Three equal feature columns with icon-title-blurb | Template, not content |

The test: could this page's visual design be swapped onto an unrelated subject without
anyone noticing? If yes, it was not designed for this subject.

---

## Color

**Derive the palette from the subject.** A page about shipping logistics, a page about
sleep research, and a page about a compiler should not look alike. Pull from the subject's
materials, vocabulary, and mood — the physical world it belongs to.

**Structure a palette as:**

- **2–3 neutrals** — background, surface, border. Give them a slight hue bias toward the
  accent (e.g. `#12100E` rather than `#111111`). Pure grey is the tell of an unconsidered
  palette.
- **2–3 ink levels** — primary text, secondary text, muted. Contrast ratio ≥ 4.5:1 for
  body text against its background, ≥ 3:1 for large display text.
- **Exactly one accent.** Spend boldness in one place — a hero rule, a key number, the
  active state. An accent used everywhere is an accent used nowhere.
- **Semantic colors** (good / warning / critical) are a *separate* axis. Never overload the
  accent to also mean "success".

**Express every value as a CSS custom property.** Components reference tokens; tokens
change per theme. This is what makes the dark theme a five-line diff instead of a rewrite.

```css
:root {
  --bg: #FBF9F4;
  --surface: #FFFFFF;
  --border: #E4DED1;
  --ink: #1B1814;
  --ink-2: #57503F;
  --accent: #B4451F;
}
@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) {
    --bg: #14120E;
    --surface: #1D1A15;
    --border: #322C22;
    --ink: #F2EDE3;
    --ink-2: #A79C87;
    --accent: #E2703C;
  }
}
:root[data-theme="dark"] {
  --bg: #14120E;
  /* …same overrides… */
}
```

The `:root[data-theme="…"]` blocks must come **after** the media query so an explicit
viewer toggle wins in both directions.

Dark mode is not "invert the light theme". Saturated colors need to be *lighter and less
saturated* on dark backgrounds to hold the same perceived weight. Shadows mostly stop
working; use borders and surface lightness to build depth instead.

---

## Type

**Pair two faces**: a characterful display face for headings and a highly readable body
face. Add a mono face only when the subject involves code, data, or identifiers.

**Use system font stacks.** Webfont CDNs are blocked in many publishing contexts and fail
silently — you get a fallback you never chose. These stacks are available everywhere:

```css
/* Geometric / neo-grotesque */
--font-sans: ui-sans-serif, system-ui, -apple-system, "Segoe UI", Helvetica, Arial, sans-serif;
/* Transitional serif — good display face, feels authored */
--font-serif: ui-serif, Georgia, Cambria, "Times New Roman", serif;
/* Mono */
--font-mono: ui-monospace, SFMono-Regular, "SF Mono", Menlo, Consolas, monospace;
```

Named faces that ship broadly and have more personality than the defaults: `Iowan Old
Style`, `Palatino`, `Charter`, `Optima`, `Futura`, `Avenir Next`, `Baskerville`,
`Copperplate`, `Didot`, `Rockwell`. Always end the stack with a generic family.

If a specific webfont is genuinely essential, inline it as a base64 `@font-face` `data:`
URI. Subset it first — a full weight is often 100–200 KB.

**Hierarchy comes from ratio, not from bold.** Build a scale (e.g. 1.25× or 1.333×
steps) and use size, weight, color, and letter-spacing together. Tighten tracking on
large display text (`letter-spacing: -0.02em`); loosen it on small caps and eyebrows
(`+0.08em`). Body copy wants `line-height: 1.55–1.7` and a measure of 60–75 characters
(`max-width: 65ch`).

---

## Layout

**Make one compositional decision and commit to it.** An asymmetric two-column with a
sticky rail. A single narrow editorial measure. A wide grid that breaks to full-bleed for
diagrams. Anything but "centered stack of cards".

- Establish a spacing scale (4 / 8 / 12 / 16 / 24 / 32 / 48 / 64 / 96) and use only those
  values. Inconsistent spacing is the most common thing that makes a page feel amateur.
- Space communicates grouping. The gap *between* sections must be visibly larger than the
  gap *within* a section.
- Alignment beats decoration. Things that line up need fewer boxes, rules, and shadows.
- Give the page one moment of real scale — one element much larger than everything around
  it. A page where everything is medium-sized has no focal point.

**Wide content must scroll in its own container**, never the body:

```css
.scroll-x { overflow-x: auto; max-width: 100%; }
```

Nested flex/grid children need `min-width: 0` (and grid tracks `minmax(0, 1fr)`) or long
unbreakable strings will blow out the layout.

---

## Diagrams

Prefer real HTML/CSS over hand-authored SVG — it is easier to make responsive, theme-aware,
and accessible, and it stays editable.

- **Flow / pipeline** → flex row of nodes with `::after` connectors; wraps to a column on
  narrow screens.
- **Layer stack** → grid rows with varied surface tints from your tokens.
- **Comparison** → a real `<table>` with `tabular-nums`, inside a `.scroll-x` wrapper.
- **Hierarchy / tree** → nested lists styled with borders as the connecting lines.
- **Generative or decorative** → `<canvas>` with a small inline script; gate it behind
  `prefers-reduced-motion`.

Every diagram needs a text-equivalent path: a caption, `aria-label`, or the same
information in adjacent prose. A diagram that only exists as color is inaccessible.

---

## Motion

Restraint is the whole rule. One entrance transition and considered hover/focus states
beat a page of scroll-triggered reveals — over-animation is itself an AI tell.

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

Focus must stay visible: `:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }`.

---

## Copy

The design is only half of it. Write from the reader's side of the screen.

- Name things by what people actually call them, not by internal jargon.
- Active voice. Specific over clever. A concrete number beats an adjective.
- Structural devices must encode something true — numbered steps only for real sequences,
  eyebrows only when they add a real category.
- Never invent facts, metrics, testimonials, or logos to fill a layout. If the material
  is thin, design for less content rather than fabricating more.
