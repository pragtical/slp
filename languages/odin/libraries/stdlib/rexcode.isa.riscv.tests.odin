import "core:rexcode/isa/riscv/tests"

// Use `import "core:rexcode/isa/riscv/tests"` for tests support. The module provides `main` and `run_pipeline_tests`.
package rexcode_riscv_tests
  // Entry point for the `rexcode.isa.riscv.tests` example. Run the package directly to exercise the sample.
  main :: proc()
  // Run the pipeline tests case with the supplied test context. Inspect the recorded failures after the run.
  run_pipeline_tests :: proc()
