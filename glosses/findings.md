# findings

A code review: the call up top, then findings sorted by severity. (This is the gloss a `review` step emits when it hands its content to glossdoc.)

## Preset

- **accent** — indigo: `--accent: #3b4aa0`, `--accent-soft: #ebedfa`, `--accent-border: #cdd4f2`
- **kind / mark** — `Review` / `Review`
- **counts strip** — keep the masthead `.counts` strip; fill `{{N_CRITICAL}}` / `{{N_SUGGESTION}}` / `{{N_NIT}}` from the tallies in the findings section.
- **badges**

  | Badge | Markdown | Means |
  |---|---|---|
  | Critical | `**Critical**{.badge .critical}` | Must be fixed before shipping. |
  | Suggestion | `**Suggestion**{.badge .suggestion}` | Better, but not blocking. |
  | Nit | `**Nit**{.badge .nit}` | Minor style or naming. |

- **legend** — *The verdict up top is the call; **Critical** must be fixed before shipping, **Suggestion** is better but not blocking, **Nit** is minor. Each finding leads with its impact, then the `file:line`, then the fix.*
- **sections**

  | # | Section | Layout |
  |---|---|---|
  | 00 | Verdict | `verdict` — `**Ship**{.ship}` / `**Ship with fixes**{.fixes}` / `**Hold**{.hold}` |
  | 10 | Changes | files table |
  | 20 | Walkthrough | diagram of the audience paths |
  | 30 | Risk | `hero` |
  | 40 | Findings | the heart — one severity badge per finding |
  | 50 | Verification | manual-check list |
  | 60 | Open | decisions needing a human, each with a `file:line` anchor |

Keep the verdict, the counts, and the findings consistent: the verdict is `Hold` if any Critical stands, else `Ship with fixes` if criticals are resolvable pre-merge, else `Ship`; the counts equal the tallies in §40.

## Example

~~~markdown
<!-- sections/00-verdict.md  (class="verdict") -->
**Hold**{.hold} — one critical blocker stands before this can ship.

Anonymous traffic bypasses the limiter entirely; fix that and the rest is polish.
~~~

~~~markdown
<!-- sections/40-findings.md -->
**Critical**{.badge .critical} · Unauthenticated requests bypass the limiter — `gateway/handler.go:42`.

`tenant` is empty for anon traffic, so every anon request shares one bucket that never throttles. Key the bucket on client IP when tenant is absent.
~~~
