# Glosses

A *gloss* is a reading of a source. The content is fixed; the gloss decides **which fragments, in what order, styled how, for which reader**. One source can carry many glosses, and the reader picks — or is served — the one they need.

## The axes a gloss varies

A gloss is a point chosen along a few axes. Naming them makes it obvious when you need a new gloss versus a tweak to an old one.

| Axis | One end | The other end |
|---|---|---|
| **Depth** | skim — verdict, counts, headlines | study — full evidence, sources, every claim |
| **Reader** | a mind reading for meaning (human, LLM) | machinery reading for structure (git, grep, CI) |
| **Order** | by narrative / reading order | by file, by severity, chronological |
| **Medium** | rendered host in a browser | raw Markdown, or terminal plaintext |
| **Fluency** | novice — expanded, glossary, defined terms | expert — terse, assumes the vocabulary |

`conviction` and `findings` are both *deep, meaning-first, narrative, rendered* glosses that differ mainly in badge vocabulary and section shape. `plain` is the *machinery, raw* gloss. Most new glosses you'll want are a move along one axis.

## What a gloss preset declares

Each `glosses/<name>.md` is a preset — descriptive, nothing to execute — fixing:

- **accent** — the three `--accent*` values the host uses.
- **badges** — which badge classes the fragments open claims with, and what each means.
- **sections** — the section shape: the ordered list, which are heroes/verdicts, where diagrams go.
- **meta + legend** — the masthead `{{META}}` line and the `{{KEY_LEGEND}}` "how to read" box.

The skill reads the preset, scaffolds the host, fills the fragments, and serves. The preset is the contract between "a kind of document" and "how it renders."

## Authoring a new gloss

1. Decide where it sits on the axes above — if it's within a tweak of an existing gloss, extend that one instead.
2. Drop `glosses/<name>.md`: the four declarations above plus at least one worked example (a filled masthead and one badged section).
3. Pick an accent that distinguishes it at a glance from its neighbors (conviction is rose, findings is indigo).
4. Reuse the shared badge classes where you can; only add a new badge class to `templates/host.html` if the meaning is genuinely new.

A gloss is cheap on purpose. The expensive thing — the source — is written once; a gloss is just another way to read it.
