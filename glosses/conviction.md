# conviction

A product thesis written **for sharpening, not announcing** — every load-bearing claim carries a badge saying how settled it is, so a reader knows in one glance where to push. (This is the gloss the `founding-doc` skill emits.)

## Preset

- **accent** — rose: `--accent: #b0306a`, `--accent-soft: #fbe8f0`, `--accent-border: #f0cfdd`
- **kind / mark** — `Conviction Doc` / the product name
- **badges**

  | Badge | Markdown | Means |
  |---|---|---|
  | Settled | `**Settled**{.badge .settled}` | Load-bearing. Don't touch without a strong reason. |
  | Leaning | `**Leaning**{.badge .leaning}` | The chosen-for-now answer. Fine to challenge. |
  | Open | `**Open**{.badge .open}` | Active debate. Push here. |

- **legend** — *Claims tagged **Settled** are load-bearing, don't touch; **Leaning** is the chosen-for-now answer, fine to challenge; **Open** means active debate, push there.*
- **sections** (numbered; adapt the middle to the product, keep the bookends)

  | # | Section | Layout |
  |---|---|---|
  | 00 | The Bet | `hero` |
  | 10 | The Problem | — |
  | 20 | The Principle | `hero` |
  | 30 | What It Is | — |
  | 40–50 | Domain model | one+ sections; put a diagram here |
  | 60 | What It's Not | — |
  | 70 | Decision Log | dated table |
  | 80 | Open Questions — Push Here | — |
  | 90 | First Moves | — |

A brand-new product is mostly Leaning and Open with a few Settled. If everything is Settled, it's announcing, not sharpening — re-tag honestly.

## Example

~~~markdown
<!-- sections/00-the-bet.md -->
Agents will leave behind more documents than code, and they'll need to be read.

**Settled**{.badge .settled} · The artifact, not the transcript, is the unit of work.

What survives a run is the document; the chat is scaffolding. Build for the doc.
~~~
