# glossdoc

**One source, many glosses.** glossdoc renders a document the way each reader needs to read it — and the reader can be any kind of intelligence.

A *gloss* is a reading. The same source — a spec, a review, a thesis — is a verdict for one reader, a by-file checklist for the engineer fixing it, structured fragments for the pipeline, a ten-second skim for someone deciding whether to care. glossdoc holds the canonical source **once** and serves a gloss for whoever — or whatever — is reading.

> Companion: [flow](https://github.com/jyliang/flow) orchestrates the work; glossdoc renders what each step leaves behind. Flow is *process*; glossdoc is *representation*. Flow chains steps and leaves checkpoints — glossdoc is how a checkpoint becomes readable to everyone who opens it.

## Why

A document has one content and many readings. We kept forking the two — a markdown file for the machine, a rendered doc for the human — and they drift. glossdoc refuses the fork: **the fragment is the single source; a gloss is just a lens over it.** Edit the source once; every reading updates.

And the readers aren't two. An LLM reads for *meaning* like a person does; the deterministic toolchain — git, grep, CI — reads for *structure*. Past that it's open-ended: *n kinds of intelligence*, each one reading into the same source and making its own sense. glossdoc is built for that plurality rather than against it.

## Install

glossdoc is a Claude Code plugin (the `glossdoc` skill + a gloss catalog) plus a small shell CLI. It never invokes an LLM — only the skill it ships does.

```bash
git clone https://github.com/jyliang/glossdoc && cd glossdoc
make install      # registers the glossdoc plugin + puts the `glossdoc` CLI on PATH
make doctor       # verify
```

`make install` registers this repo as the `glossdoc@glossdoc` Claude Code plugin (so the skill is discoverable) and symlinks `bin/glossdoc` into the first writable bin dir on your `PATH`.

## Core concepts

| Term | Meaning |
|---|---|
| **source** | The canonical content, authored once as small fragments (`sections/*.md`, `diagrams/*.mermaid`). The single source of truth. |
| **gloss** | A reading of the source — which fragments, in what order, styled how, for which reader. A lens, not a copy. |
| **host** | The shell a gloss renders into (`index.html`): nav, layout, badges. Structure only — no prose. |
| **fragment** | One atomic piece of source — a section or a diagram. Readable on its own, in any markdown viewer. |
| **render** | Assembling host + fragments into a served artifact. No build step: the host fetches its fragments in the browser. |

## The gloss catalog

Glosses ship in [`glosses/`](glosses/). Each is a preset that tells the skill how to render a given kind of source.

| Gloss | For | Reads like |
|---|---|---|
| [`conviction`](glosses/conviction.md) | a product thesis | claims tagged Settled / Leaning / Open |
| [`findings`](glosses/findings.md) | a code review | a verdict, then findings tagged Critical / Suggestion / Nit |
| [`reference`](glosses/reference.md) | any structured doc | sectioned prose with a chip-nav and diagrams |
| [`plain`](glosses/plain.md) | the machine | the raw fragments, concatenated — no host |

Author your own: drop a `glosses/<name>.md` describing the host config (accent, badges, section set) and at least one worked example.

## Use it

**As a skill** (in Claude Code): hand the `glossdoc` skill some content and a gloss — *"gloss these findings as a `findings` doc"* — and it writes the composite and serves it.

**As a CLI** (mechanical scaffolding, no LLM):

```bash
glossdoc glosses                       # list available glosses
glossdoc new docs/review --gloss findings   # scaffold a composite skeleton
glossdoc serve docs/review                  # serve it over HTTP and print the URL
```

The CLI scaffolds and serves; the skill fills the fragments. Same split as flow: the tool never thinks, the skill does.

## License

MIT © Jason Liang
