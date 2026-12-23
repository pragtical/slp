import "core:rexcode/isa/rsp/tests"

// Use `import "core:rexcode/isa/rsp/tests"` for tests support. The module provides `check`, `main` and `run_rsp_pipeline_tests`.
package rexcode_rsp_tests
  // Check for `rexcode.isa.rsp.tests`. Usage: `rexcode_rsp_tests.check(name, m, want_bits, want_mask)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/rsp/tests/smoke.odin#L17)
  check :: proc(name: string, m: rsp.Mnemonic, want_bits, want_mask: u32)
  // Entry point for the `rexcode.isa.rsp.tests` example. Run the package directly to exercise the sample.
  main :: proc()
  // Run the rsp pipeline tests case with the supplied test context. Inspect the recorded failures after the run.
  run_rsp_pipeline_tests :: proc()
