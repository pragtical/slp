import "core:rexcode/isa/arm32/tests"

// Use `import "core:rexcode/isa/arm32/tests"` for tests support. The module provides `check_decodes_to`, `main`, `run_pipeline_tests` and `run_smoke`.
package rexcode_arm32_tests

  // Decode one word and compare what it prints against the text an assembler accepts for it.
  check_decodes_to :: proc(word: u32, want: string)
  // Entry point for the `rexcode.isa.arm32.tests` example. Run the package directly to exercise the sample.
  main :: proc()
  // Run the pipeline tests case with the supplied test context. Inspect the recorded failures after the run.
  run_pipeline_tests :: proc()
  // Run the smoke case with the supplied test context. Inspect the recorded failures after the run.
  run_smoke :: proc()
  // Run the sweep tests case with the supplied test context. Inspect the recorded failures after the run.
  run_sweep_tests :: proc()
