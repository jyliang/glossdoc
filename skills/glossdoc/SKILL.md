---
name: glossdoc
description: Render a document as a composite — one canonical source (Markdown + Mermaid fragments) plus a chosen gloss (lens), served over HTTP for any reader. Use when the user says "gloss this as X", wants a human-and-machine-readable doc, a founding/conviction doc, a review doc, or any sectioned HTML document built from fragments.
metadata:
  short-description: Content + gloss → served composite
---

# glossdoc

One source, many glosses. A document has one content and many readings; this skill holds the content **once** — as small fragments — and renders it through a chosen *gloss* (a lens) into a composite a human reads in a browser and a machine parses on disk.

The output is a directory: an HTML host plus Markdown and Mermaid fragments, served over HTTP. The host is the skeleton; the meaning lives in `sections/*.md`; diagrams live in `diagrams/*.mermaid`. See [`references/host-contract.md`](references/host-contract.md) for the host/fragment contract and [`references/glosses.md`](references/glosses.md) for how glosses work.

## Goal

Turn content plus a gloss into `<dir>/` — `index.html`, `sections/*.md`, `diagrams/*.mermaid`, `serve.sh` — that renders the source through that gloss, reads correctly over HTTP, and never forks the content into a separate human copy and machine copy.

## How to gloss a document

Six beats: source, gloss, scaffold, fragments, host, serve.

### Step 1: Get the source

Gather the content as **fragments** — one idea per section. If you're handed a single document, split it at its natural section boundaries. If you're handed raw intent, draft the sections first. The fragments are the source of truth; everything else is a lens over them.

### Step 2: Pick the gloss

Choose from the catalog ([`glosses/`](../../glosses/)) — `conviction`, `findings`, `reference`, `plain`, or one you author. Read the chosen gloss's preset: it fixes the **accent**, the **badge set**, the **section shape**, and which sections are heroes. If no gloss fits, `reference` is the neutral default; for a machine-only reading, use `plain` (Step "Plain gloss" below).

### Step 3: Scaffold the directory

Mechanically, with the CLI:

```bash
glossdoc new <dir> --gloss <name>   # copies host.html + serve.sh, seeds sections/ + diagrams/
```

Or by hand: copy `templates/host.html` → `<dir>/index.html` and `templates/serve.sh` → `<dir>/serve.sh` (`chmod +x`), and make `<dir>/sections/` and `<dir>/diagrams/`.

### Step 4: Write the fragments

One `sections/NN-<topic>.md` per section, numbered `00-`, `10-`, `20-` so filesystem order is reading order (gaps let you insert). Plain Markdown, no frontmatter. Open load-bearing claims with the gloss's badge — e.g. `**Critical**{.badge .critical}` or `**Settled**{.badge .settled}`. One Mermaid diagram per `diagrams/<name>.mermaid`. Every fragment must read on its own.

### Step 5: Wire the host

In `index.html`: fill `{{TITLE}}`, `{{KIND}}`, `{{MARK}}`, `{{META}}`, `{{DECK}}`, `{{KEY_LEGEND}}`; set `:root` `--accent` / `--accent-soft` / `--accent-border` to the gloss's palette; and replace the nav chips + `<section>` list to match your `sections/`. Add `class="hero"` or `class="verdict"` for oversized openers; add a `<div data-mermaid="…">` before a section's `data-md` for a diagram. Keep the `<head>` (CSS + render script) verbatim, and keep the host **structural** — no prose in `index.html`.

### Step 6: Serve and verify

The host loads fragments via `fetch()`, which browsers block over `file://` — so it must be read over HTTP. Run `./serve.sh` on a scratch port and `curl` the index and one fragment for `200`s before handing off. Tell the human to run `./serve.sh` and open the printed URL; **never** tell them to double-click `index.html`.

## Plain gloss — the machine reading

When the gloss is `plain` (or the caller wants `format: markdown`), skip the host entirely: the reading *is* the raw fragments. Emit the `sections/*.md` as-is, or concatenate them in numeric order into a single `<dir>.md`. Same source, no lens — this is the reading the deterministic toolchain (git, grep, the pipeline) wants.

## Rules

- **DO** keep the host structural — layout, nav, and `data-md` / `data-mermaid` references only. Prose belongs in a fragment.
- **DO** make each fragment read on its own: no host-specific includes, no cross-fragment references that resolve only after rendering.
- **DO** put exactly one Mermaid diagram per `.mermaid` file.
- **DO** pin the CDN versions already in the host (`markdown-it@14`, `markdown-it-attrs@4`, `mermaid@10`) so the doc renders the same next year.
- **DO** verify it serves: `curl` the index, one section, and one diagram for `200`s.
- **DO NOT** inline prose or diagrams into `index.html`.
- **DO NOT** introduce a build step — the shape is "serve and read", nothing more.
- **DO NOT** fork the content into a human copy and a machine copy. The fragment is the single source; a gloss is only a lens. If you're tempted to keep two versions in sync, you've already lost — render both from the one source.

## Related

- [`references/host-contract.md`](references/host-contract.md) — the host/fragment medium, in detail.
- [`references/glosses.md`](references/glosses.md) — what a gloss is, the axes of variation, and how to author one.
- [`glosses/`](../../glosses/) — the gloss catalog.
- `flow` (companion plugin) — orchestrates the work and hands each checkpoint here to be glossed.
