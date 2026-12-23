// Use `import arrays.parallel` for parallel support. The module provides `amap`, `run` and `Params`.
module parallel

  // amap lets the user run an array of input with a user provided function in parallel.
  // It limits the number of worker threads to max number of cpus.
  // The worker function can return a value. The returning array maintains the input order.
  // Any error handling should have happened within the worker function.
  // Example: squares := parallel.amap([1, 2, 3, 4, 5], |i| i * i); assert squares == [1, 4, 9, 16, 25]
  pub fn amap(input []T, worker fn (T) R, opt Params) []R

  // run lets the user run an array of input with a user provided function in parallel.
  // It limits the number of worker threads to min(num_workers, num_cpu).
  // The function aborts if an error is encountered.
  // Example: parallel.run([1, 2, 3, 4, 5], |i| println(i))
  pub fn run(input []T, worker fn (T), opt Params)

  // Params contains the optional parameters that can be passed to `run` and `amap`.
  pub struct Params {
  pub:

    // 0 by default, so that VJOBS will be used, through runtime.nr_jobs()
    workers int
  }
