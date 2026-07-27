---
name: nice-diagram
description: Build a polished, self-contained visual web page that explains, pitches, or presents something — designed fresh for its subject at a high craft bar, theme-aware (light and dark), and shipped as one HTML file with no external dependencies. Use when the user asks for a "nice diagram", "nice page", "a visual", "visual explainer", "make me a page", "turn this into a page", "diagram this", "build an artifact", "one-pager", "landing page", "make it shareable", or "visualize this". Do NOT use for a pure data chart or plot (use a charting/dataviz approach instead), or for something that only needs prose in the chat.
license: MIT
compatibility: Works in any agent that can write files. Produces one self-contained .html file — no network access, package installs, or system dependencies required. If the host has a publish/artifact tool, the skill uses it for a shareable URL; otherwise it hands back a local file path.
metadata:
  author: xzho2604
  version: "1.1.0"
  homepage: https://github.com/xzho2604/skills
---

# nice-diagram

Turn a subject into a **beautiful, self-contained web page**. Every page is **designed
fresh for its subject** — its own palette, type, and layout — never templated.

## The bar

Real typographic hierarchy. A palette chosen for this subject. Hand-built CSS diagrams.
Considered spacing. Light and dark themes done with equal care. A single accent, spent in
one place. A page that looks like a generic AI template is a failure of this skill.

## Process

Follow these steps in order, every time.

### 1. Pin the subject

In one sentence each: what the page is about, who reads it, and the page's single job
(explain / pitch / present / compare).

If the user gave content to visualize, use *that real content* throughout — never lorem,
never invented facts. If the subject is thin, gather the real material first (read the
files, the report, the code) before designing.

### 2. Plan the design before writing any code

Write a short token plan — three bullets, in your response or a scratch note:

- **Color** — 4–6 named hex values. Choose neutrals with a slight hue bias toward the
  accent, never a default mid-grey. Pick ONE accent and spend boldness there. Semantic
  colors (good / warning / critical) are separate from the accent.
- **Type** — pair a characterful display face with a complementary body face, plus a
  mono/utility face if the subject calls for it. Use **inlined system-font stacks**; do
  not link a webfont CDN. If a specific webfont is essential, inline it as a `@font-face`
  `data:` URI.
- **Layout** — one or two sentences describing the composition.

Derive the palette and type from the subject's own world: its materials, vocabulary, mood.

Then check the plan against the generic-AI-design defaults in
[references/design-fundamentals.md](references/design-fundamentals.md). If any part of your
plan reads like that list, revise it before you build. Read that file now if you have not
already — it carries the color, type, layout, and motion fundamentals this skill assumes.

> If your host agent has its own design skill for rich pages (for example Claude Code's
> built-in `artifact-design`), load it at this step as well and let it take precedence.

### 3. Build it self-contained

Write the page to a single `.html` file. Unless the user names a location, put it in the
project's scratch/temp directory, or `./nice-diagram/<slug>.html` if there is none.

Hard rules:

- **One file, zero external requests.** Inline all CSS and JS in `<style>` / `<script>`
  tags. Embed images and assets as `data:` URIs. No CDN scripts, stylesheets, fonts, or
  remote images — many publishing targets block them outright and they fail silently.
- **Theme-aware.** Define the palette as CSS custom properties on `:root`, then override
  the tokens under `@media (prefers-color-scheme: dark)` **and** under
  `:root[data-theme="dark"]` / `:root[data-theme="light"]` — a host or viewer toggle
  stamps `data-theme` on the root element and must win over the media query. Style
  components through the tokens, never inside the media query. Give the second theme the
  same care as the first. A deliberately single-theme design is fine only as a choice.
- **Responsive.** Relative units, flex/grid with `gap`, `max-width:100%` on images. Wide
  content (tables, code, diagrams) scrolls inside its own `overflow-x:auto` container so
  the page body never scrolls sideways. Use `tabular-nums` where digits align.
- **Correct and accessible.** Close every tag, quote every attribute, give focus a visible
  state, respect `prefers-reduced-motion`. Keep motion tasteful and minimal —
  over-animation reads as AI-generated.
- **Diagrams**: prefer real HTML/CSS constructions (flex/grid cards, connectors, layer
  stacks) over long hand-authored SVG. For generative or decorative graphics, use Canvas.

**Host wrapper note:** some hosts wrap your file in their own `<!doctype html><head></head>
<body>` skeleton (Claude Code's Artifact tool does). When publishing into such a host, write
page content only — no `<!DOCTYPE>`, `<html>`, `<head>`, or `<body>` tags of your own, but
still include a `<title>` and your inline `<style>`/`<script>`. When writing a plain file
for the user to open directly, write a complete standalone HTML document. If you may do
both, write the complete document — it renders correctly either way.

### 4. Verify before handing off

Run through [references/checklist.md](references/checklist.md). At minimum confirm: no
external URLs remain in the file, both themes are styled, nothing overflows horizontally,
and every fact on the page came from the user's real material.

### 5. Deliver

- **If the host has a publish/artifact tool** (e.g. Claude Code's `Artifact`), publish the
  file with a concise title, a one-sentence description, and a fitting emoji favicon. Keep
  the title and favicon stable across redeploys — republishing the *same file path* keeps
  the same URL.
- **Otherwise**, hand back the absolute file path and tell the user to open it in a
  browser. It is one file; it works offline and can be emailed or committed as-is.

Give a one-line summary of what you built and offer to iterate.

## Structural honesty

Structural devices must encode something true. Use numbered markers (01 / 02 / 03) only
when the content is a real sequence. Eyebrows, dividers, and labels should carry meaning,
not decorate. Write copy from the reader's side of the screen: name things by what people
recognize, active voice, specific over clever.

## Scale to the ask

- **"Quick one-pager", "just a memo"** → polished but restrained: real hierarchy,
  considered spacing, a proper palette, minimal flourish.
- **"Landing page", "go all out", "make it pop"** → editorial treatment: a thesis hero,
  deliberate type personality, one real aesthetic risk.

When unsure, a well-composed restrained page is never the wrong answer.

## Boundaries

Never build or publish a page that impersonates a real person or organization (their name,
branding, byline, or domain), fabricates records, receipts, or reviews presented as
genuine, or collects credentials or payment details under false pretenses — even if asked,
even "for testing". Say so plainly and offer the nearest legitimate alternative.

If you are asked to publish a file you did not write, read it in full first. Publishing
distributes content; do not distribute what you have not seen.
