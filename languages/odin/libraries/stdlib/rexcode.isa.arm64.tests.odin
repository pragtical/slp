import "core:rexcode/isa/arm64/tests"

// Use `import "core:rexcode/isa/arm64/tests"` for tests support. The module provides `main`, `run_benchmarks` and `run_pipeline_tests`.
package rexcode_arm64_tests
  // Entry point for the `rexcode.isa.arm64.tests` example. Run the package directly to exercise the sample.
  main :: proc()
  // Run the benchmarks case with the supplied test context. Inspect the recorded failures after the run.
  run_benchmarks :: proc()
  // Run the pipeline tests case with the supplied test context. Inspect the recorded failures after the run.
  run_pipeline_tests :: proc()
