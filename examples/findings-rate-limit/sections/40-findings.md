**Critical**{.badge .critical} · Unauthenticated requests bypass the limiter entirely — `gateway/handler.go:42`.

`tenant` is empty for anon traffic, so every anon request shares one bucket that never throttles. Key the bucket on client IP when tenant is absent.

**Suggestion**{.badge .suggestion} · Bucket refill uses wall-clock, not a monotonic clock — `gateway/limiter.go:31`.

A clock skew backwards stalls refills. Use `time.Since` on a monotonic start.

**Nit**{.badge .nit} · `Allow` returns a bare bool; an enum would read clearer at call sites — `gateway/limiter.go:18`.
