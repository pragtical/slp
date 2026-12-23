// `trace` records manual spans using the monotonic clock. Create a tracer with `new_tracer()`, open a span with `tracer.span(name)`, and call `span.end()` when the operation finishes. The same span instance ignores repeated `end()` calls; copies have independent completion state and should not both be ended. A span records the thread where it started, even if ended elsewhere.
module trace

  // end closes the measurement, attributing the elapsed time to its name.
  pub fn (s Span) end()

  // event_count returns the number of recorded trace events.
  pub fn (s Tracer) event_count() int

  // report returns per-name aggregates sorted by total time descending.
  pub fn (s Tracer) report() []SpanReport

  // reset drops all aggregates and events.
  pub fn (s Tracer) reset()

  // span opens a measurement with the monotonic clock.
  pub fn (s Tracer) span(name string) Span

  // to_chrome_trace renders the event log in Chrome trace-event JSON:
  // {"traceEvents": [{"name":...,"ph":"X","ts":us,"dur":us,"tid":..}, ...]}.
  pub fn (s Tracer) to_chrome_trace() string

  // new_tracer creates an empty Tracer.
  pub fn new_tracer() &Tracer

  // Span is one open measurement. End each instance exactly once; repeating end on
  // the same instance is a safe no-op. Copies have independent completion state.
  // Spans are values, so nesting is the caller's structure and needs
  // no thread-local stack: concurrent spans from any threads aggregate by
  // name under the tracer mutex.
  pub struct Span {
  }

  // SpanReport is one row of Tracer.report, sorted by total time descending.
  pub struct SpanReport {
  pub:
    // Avg for `SpanReport` in nanoseconds. Returned by `trace.Tracer.report()`.
    avg_ns f64
    // Number of units tracked by `SpanReport`. Use this count when iterating over the corresponding data. Returned by `trace.Tracer.report()`.
    count u64
    // Maximum for `SpanReport` in nanoseconds. Returned by `trace.Tracer.report()`.
    max_ns u64
    // Name identifying the `SpanReport` entry in `trace`. Returned by `trace.Tracer.report()`.
    name string
    // Total of `SpanReport`. Returned by `trace.Tracer.report()`.
    total u64
  }

  // SpanStats aggregates one span name: how often it ran and how long it took,
  // in nanoseconds of the monotonic clock.
  pub struct SpanStats {
  }

  // Tracer collects explicitly instrumented spans (Tracy-zones style) across
  // threads: name aggregates plus a Chrome-trace event log viewable in
  // Perfetto or chrome://tracing. It answers "where is my server spending
  // time" at function granularity. Kernel-level sampling is deliberately out
  // of scope here (it needs a signal/sampler design of its own).
  pub struct Tracer {
  }
