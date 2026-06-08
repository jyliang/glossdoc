# plain

The machine reading. No host, no badges, no browser — just the fragments. This is the gloss the deterministic toolchain wants: a single Markdown file (or the bare `sections/` directory) that diffs cleanly, greps cleanly, and parses without a renderer.

`plain` is the proof that a composite never forked its content: the same `sections/*.md` that the rich glosses render *are* the plain reading. Nothing is generated twice.

## Preset

- **accent / badges / sections** — none. There is no host to style.
- **output** — either:
  - the `sections/` directory as-is (when the consumer reads fragments directly), or
  - a single `<doc>.md` formed by concatenating `sections/*.md` in numeric order, with each fragment under an `##` heading derived from its filename.

## Example

Given `sections/00-overview.md`, `sections/10-risk.md`, the concatenated plain reading is:

~~~markdown
## Overview

The ingest service fans events from three sources into per-tenant queues.

## Risk

medium — one hot file on the request path, but trivially revertable.
~~~

Badge spans like `**Critical**{.badge .critical}` degrade gracefully here — the `{.badge .critical}` is inert text in a plain Markdown viewer, and the **Critical** still reads. If a consumer wants the badge stripped, drop the trailing `{...}` attribute block.
