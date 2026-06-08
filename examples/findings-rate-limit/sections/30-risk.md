**medium** — one hot file on the request path, but trivially revertable.

The limiter sits on every request, so a logic bug degrades all traffic; the change is isolated to two files and gated behind a flag.
