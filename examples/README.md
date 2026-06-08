# Examples

## `findings-rate-limit/`

A code review of a (fictional) rate-limiter change, rendered through the [`findings`](../glosses/findings.md) gloss: a **Hold** verdict up top, a counts strip, a Walkthrough diagram of the audience paths, Risk as a hero, and findings tagged Critical / Suggestion / Nit.

```bash
glossdoc serve examples/findings-rate-limit      # then open the printed URL
```

It's the thesis in one directory: the seven `sections/*.md` are the **single source**. The `findings` gloss renders them as the composite you see in the browser — but those same fragments *are* the [`plain`](../glosses/plain.md) gloss. A human reads the rendered page; a tool greps `sections/40-findings.md`; an agent parses the fragments. One source, read every way. Nothing is generated twice.
