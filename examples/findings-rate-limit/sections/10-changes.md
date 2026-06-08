Adds `RateLimiter` to the gateway and wires it into the request path.

| File | Change |
|---|---|
| `gateway/limiter.go` | New token-bucket limiter, per-tenant buckets. |
| `gateway/handler.go` | Calls `limiter.Allow(tenant)` before forwarding. |
