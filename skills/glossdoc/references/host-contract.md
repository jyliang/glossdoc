# The host/fragment contract

A glossdoc composite is a **directory, not a file**. Its structure lives in HTML; its content lives in companion Markdown and Mermaid files. The browser renders everything at load — [markdown-it](https://github.com/markdown-it/markdown-it) (with [markdown-it-attrs](https://github.com/arve0/markdown-it-attrs) for `{.class}` badges) for prose, [Mermaid](https://mermaid.js.org) for diagrams. No build step, no server beyond a static file host.

```
<doc-name>/
  index.html              # the host — structure, nav, layout (one gloss's render)
  sections/               # prose fragments, one section per file
    00-overview.md
    10-<topic>.md
  diagrams/               # Mermaid diagrams, one per file
    <name>.mermaid
  serve.sh                # static HTTP server (fetch() is blocked over file://)
  assets/                 # images, fonts, anything else (optional)
```

## The host

`index.html` declares the document and references its fragments by relative path via `data-md` and `data-mermaid`. It carries layout, the chip-nav, the badge CSS, and the render script — and nothing else. The render script (in `templates/host.html`, kept verbatim) walks every `[data-md]` and `[data-mermaid]`, fetches the file, and renders it in place, then fires `doc:rendered`.

A gloss customizes the host through exactly three CSS variables — `--accent`, `--accent-soft`, `--accent-border` — plus its choice of badge classes and section layout. Every badge class any gloss needs ships in the one host CSS, so a single host file serves every gloss.

## The fragment

Each fragment is plain Markdown (or plain Mermaid) — no frontmatter, no host syntax. It is editable on its own and previews correctly in any Markdown viewer. That is the whole point: the fragment is the **single source**, legible to a human in an editor, to an LLM as text, and to a tool as a diffable file. The host is just one reading of it.

Badges are applied with markdown-it-attrs:

```markdown
**Critical**{.badge .critical} · Anonymous traffic bypasses the limiter — `gateway/handler.go:42`.
```

Numbering (`00-`, `10-`, `20-`) makes filesystem order the reading order and leaves gaps for inserts. Heroes (`class="hero"`) and verdicts (`class="verdict"`) are set on the host `<section>`, not in the fragment.

## Why a directory, not one HTML file

Because the source must stay legible to the non-human readers too. Inline the prose into `index.html` and you've made a thing only a browser can read — no clean diff, no per-section edit, no fragment an agent can parse. Keep them separate and the same bytes serve every intelligence. If you ever find yourself inlining, the composite isn't paying its keep — use the `plain` gloss instead.

## Rules

- **DO** keep the host structural; prose belongs in a fragment.
- **DO** name section files with a numeric prefix so reading order is filesystem order.
- **DO** put one Mermaid diagram per `.mermaid` file — fragments are atomic.
- **DO** pin CDN versions so the document renders the same way next year.
- **DO NOT** reach across fragments at runtime (no shared JS state, no cross-fetches). If two sections need the same fact, repeat it or extract a shared fragment.
- **DO NOT** inline prose or diagrams into the host.
