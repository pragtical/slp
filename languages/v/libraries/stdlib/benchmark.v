// `benchmark` provides tools for measuring and reporting on the performance of code.
module benchmark
  // B fail in `benchmark`, defined as `term.fail_message('FAIL')`.
  pub const b_fail
  // B ok in `benchmark`, defined as `term.ok_message('OK ')`.
  pub const b_ok
  // B skip in `benchmark`, defined as `term.warn_message('SKIP')`.
  pub const b_skip
  // B spent in `benchmark`, defined as `term.ok_message('SPENT')`.
  pub const b_spent

  // all_recorded_measures returns a string, that contains all the recorded measure messages, done by individual calls to `b.record_measure`.
  pub fn (s Benchmark) all_recorded_measures() string

  // fail increases the fail count by 1 and stops the internal timer.
  pub fn (s Benchmark) fail()

  // fail_many increases the fail count by `n` and stops the internal timer.
  pub fn (s Benchmark) fail_many(n int)

  // measure prints the current time spent doing `label`, since the benchmark was started, or since its last call.
  pub fn (s Benchmark) measure(label string) i64

  // neither_fail_nor_ok stops the internal timer.
  pub fn (s Benchmark) neither_fail_nor_ok()

  // ok increases the ok count by 1 and stops the internal timer.
  pub fn (s Benchmark) ok()

  // ok_many increases the ok count by `n` and stops the internal timer.
  pub fn (s Benchmark) ok_many(n int)

  // record_measure stores the current time doing `label`, since the benchmark was started, or since the last call to `b.record_measure`.
  // It is similar to `b.measure`, but unlike it, will not print the measurement
  // immediately, just record it for later. You can call `b.all_recorded_measures`
  // to retrieve all measures stored by `b.record_measure` calls.
  pub fn (s Benchmark) record_measure(label string) i64

  // set_total_expected_steps sets the total amount of steps the benchmark is expected to take.
  pub fn (s Benchmark) set_total_expected_steps(n int)

  // skip increases the skip count by 1 and stops the internal timer.
  pub fn (s Benchmark) skip()

  // step increases the step count by 1 and restarts the internal timer.
  pub fn (s Benchmark) step()

  // step_message returns a string describing the current step.
  pub fn (s Benchmark) step_message(msg string, opts MessageOptions) string

  // step_message_fail returns a string describing the current step with an standard "FAIL" label.
  pub fn (s Benchmark) step_message_fail(msg string, opts MessageOptions) string

  // step_message_ok returns a string describing the current step with an standard "OK" label.
  pub fn (s Benchmark) step_message_ok(msg string, opts MessageOptions) string

  // step_message_skip returns a string describing the current step with an standard "SKIP" label.
  pub fn (s Benchmark) step_message_skip(msg string, opts MessageOptions) string

  // step_message_with_label returns a string describing the current step using current time as duration.
  pub fn (s Benchmark) step_message_with_label(label string, msg string, opts MessageOptions) string

  // step_message_with_label_and_duration returns a string describing the current step.
  pub fn (s Benchmark) step_message_with_label_and_duration(label string, msg string, sduration time.Duration, opts MessageOptions) string

  // step_restart will restart the internal step timer.
  // Note that the step count will *stay the same*.
  // This method is useful, when you want to do some optional preparation
  // after you have called .step(), so that the time for that optional
  // preparation will *not* be added to the duration of the step.
  pub fn (s Benchmark) step_restart()

  // stop stops the internal benchmark timer.
  pub fn (s Benchmark) stop()

  // total_duration returns the duration in ms.
  pub fn (s Benchmark) total_duration() i64

  // total_message returns a string with total summary of the benchmark run.
  pub fn (s Benchmark) total_message(msg string) string

  // new_benchmark returns a `Benchmark` instance on the stack.
  pub fn new_benchmark() Benchmark

  // new_benchmark_no_cstep returns a new `Benchmark` instance with step counting disabled.
  pub fn new_benchmark_no_cstep() Benchmark

  // new_benchmark_pointer returns a new `Benchmark` instance allocated on the heap.
  // This is useful for long-lived use of `Benchmark` instances.
  pub fn new_benchmark_pointer() &Benchmark

  // start returns a new, running, instance of `Benchmark`.
  // This is a shorthand for calling `new_benchmark().step()`.
  pub fn start() Benchmark
  // Represents benchmark in `benchmark`. Returned by `benchmark.new_benchmark()` and `benchmark.new_benchmark_no_cstep()`.
  pub struct Benchmark {
  pub:
    // Bench timer of `Benchmark`. Used by `stop()` and `total_message()`.
    bench_timer time.StopWatch
    // Bfail of `Benchmark`. Returned by `benchmark.new_benchmark()` and `benchmark.new_benchmark_no_cstep()`.
    bfail string
    // Bok of `Benchmark`. Returned by `benchmark.new_benchmark()` and `benchmark.new_benchmark_no_cstep()`.
    bok string
    // Cstep of `Benchmark`. Used by `step()`.
    cstep int
    // Measured steps of `Benchmark`. Used by `record_measure()` and `all_recorded_measures()`.
    measured_steps []string
    // Nexpected steps of `Benchmark`. Used by `set_total_expected_steps()`.
    nexpected_steps int
    // Nfail of `Benchmark`. Used by `fail()` and `fail_many()`.
    nfail int
    // Njobs of `Benchmark`. Used by `total_message()`.
    njobs int
    // Flag indicating no cstep for `Benchmark`. Example initializer: `no_cstep: true`. Used by `step()`.
    no_cstep bool
    // Nok of `Benchmark`. Used by `ok()` and `ok_many()`.
    nok int
    // Nskip of `Benchmark`. Used by `skip()` and `total_message()`.
    nskip int
    // Ntotal of `Benchmark`. Used by `fail()` and `ok()`.
    ntotal int
    // Step data of `Benchmark`. Used by `record_measure()` and `total_message()`.
    step_data map[string][]f64
    // Step timer of `Benchmark`. Used by `step()` and `step_restart()`.
    step_timer time.StopWatch
    // Flag indicating verbose for `Benchmark`. Example initializer: `verbose: true`.
    verbose bool
  }

  // MessageOptions allows passing an optional preparation time too to each label method.
  // If it is set, the preparation time (compile time) will be shown before the measured runtime.
  pub struct MessageOptions {
  pub:

    // the duration of the preparation time for the step
    preparation time.Duration
  }
