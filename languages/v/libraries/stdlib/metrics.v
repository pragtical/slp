// `metrics.new_registry()` owns named counters, gauges, and histograms. Create instruments with `counter(name)`, `gauge(name)`, or `histogram(name, bounds)`. `Counter.add` accepts nonnegative increments; gauges support `set` and signed `inc`. Invalid names, negative or NaN counter increments, conflicting instrument types or histogram sample names, and invalid histogram bounds panic. Names use ASCII letters, underscores, and noninitial digits; metric names may also contain colons.
module metrics

  // add increments the labeled series by v. Negative or NaN increments panic;
  // use a gauge for values that decrease.
  pub fn (s Counter) add(v f64, labels map[string]string)

  // get returns the current value of the labeled series (0 if absent).
  pub fn (s Counter) get(labels map[string]string) f64

  // get returns the current value of the labeled series (0 if absent).
  pub fn (s Gauge) get(labels map[string]string) f64

  // inc adds v to the labeled series.
  pub fn (s Gauge) inc(v f64, labels map[string]string)

  // set assigns the labeled series.
  pub fn (s Gauge) set(v f64, labels map[string]string)

  // bucket_counts returns the cumulative per-bucket counts of the labeled
  // series, plus one trailing +Inf entry.
  pub fn (s Histogram) bucket_counts(labels map[string]string) []u64

  // count returns the number of observations of the labeled series.
  pub fn (s Histogram) count(labels map[string]string) u64

  // record adds one observation to the labeled series' buckets, sum and count.
  pub fn (s Histogram) record(v f64, labels map[string]string)

  // sum returns the sum of observations of the labeled series.
  pub fn (s Histogram) sum(labels map[string]string) f64

  // counter returns the named counter, creating it on first use.
  pub fn (s Registry) counter(name string) &Counter

  // gauge returns the named gauge, creating it on first use.
  pub fn (s Registry) gauge(name string) &Gauge

  // histogram returns the named histogram with the given bucket upper bounds
  // (must be finite and strictly ascending), creating it on first use.
  // Reusing a name requires the same bounds. Invalid configuration panics.
  pub fn (s Registry) histogram(name string, bounds []f64) &Histogram

  // to_prometheus renders all series in Prometheus text exposition format:
  // one HELP/TYPE header pair per instrument plus one line per labeled series.
  pub fn (s Registry) to_prometheus() string

  // new_registry creates an empty Registry.
  pub fn new_registry() &Registry

  // Counter is a monotonically increasing cumulative counter.
  pub struct Counter {
  }

  // Gauge is a point-in-time value that goes up and down.
  pub struct Gauge {
  }

  // Histogram accumulates observations into fixed buckets plus sum and count,
  // in the Prometheus exposition model.
  pub struct Histogram {
  }

  // Registry owns the instruments; create instruments through it so names stay
  // namespaced in one place.
  pub struct Registry {
  }
