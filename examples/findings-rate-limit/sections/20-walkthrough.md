Traced both audiences end to end; the paid path matches the goal, the anon path does not.

- **Paid tenant, steady traffic:** request → `Allow()` true → forwarded. Correct.
- **Anon burst:** empty tenant → shared bucket → never throttles. **Critical.**
