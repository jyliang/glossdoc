# reference

The neutral default: any structured document that deserves a real layout — sectioned prose, a chip-nav, diagrams — but no badge vocabulary. Use it for specs, manuals, design notes, runbooks.

## Preset

- **accent** — slate: `--accent: #3f6b7d`, `--accent-soft: #e7eef1`, `--accent-border: #cddde3`
- **kind / mark** — `Reference` (or the document's own kind) / a short mark
- **badges** — none. (If you find yourself wanting one, you probably want `conviction` or `findings`.)
- **legend** — optional; use the `{{KEY_LEGEND}}` box for a one-line "what this is / how to read it", or drop it.
- **sections** — whatever the document needs. `00-overview` first; then one section per topic, numbered with gaps. Put each diagram in the section it belongs to. Use a `hero` for a single defining statement if there is one.

## Example

~~~markdown
<!-- sections/00-overview.md -->
The ingest service fans events from three sources into per-tenant queues.

Tenants opt in from the admin console; opt-out is reversible within 30 days.
~~~

~~~
%% diagrams/architecture.mermaid
flowchart LR
  A[Source] --> B{Router}
  B --> C[Queue A]
  B --> D[Queue B]
~~~
