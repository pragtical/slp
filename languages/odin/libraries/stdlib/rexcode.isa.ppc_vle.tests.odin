import "core:rexcode/isa/ppc_vle/tests"

// Use `import "core:rexcode/isa/ppc_vle/tests"` for tests support. The module provides `check_encode`, `check_print`, `main` and `run_cond_branch`.
package rexcode_ppc_vle_tests
  // Check encode for `rexcode.isa.ppc_vle.tests`. Usage: `rexcode_ppc_vle_tests.check_encode(name, inst, want_bytes)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc_vle/tests/roundtrip.odin#L10)
  check_encode :: proc(name: string, inst: v.Instruction, want_bytes: []u8)
  // Check print for `rexcode.isa.ppc_vle.tests`. Usage: `rexcode_ppc_vle_tests.check_print(name, inst, want_text)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc_vle/tests/printer.odin#L11)
  check_print :: proc(name: string, inst: v.Instruction, want_text: string)
  // Entry point for the `rexcode.isa.ppc_vle.tests` example. Run the package directly to exercise the sample.
  main :: proc()
  // Run the cond branch case with the supplied test context. Inspect the recorded failures after the run.
  run_cond_branch :: proc()
  // Run the e2e case with the supplied test context. Inspect the recorded failures after the run.
  run_e2e :: proc()
  // Run the extension case with the supplied test context. Inspect the recorded failures after the run.
  run_extension :: proc()
  // Run the full sweep case with the supplied test context. Inspect the recorded failures after the run.
  run_full_sweep :: proc()
  // Run the printer case with the supplied test context. Inspect the recorded failures after the run.
  run_printer :: proc()
  // Run the roundtrip case with the supplied test context. Inspect the recorded failures after the run.
  run_roundtrip :: proc()
  // Run the smoke case with the supplied test context. Inspect the recorded failures after the run.
  run_smoke :: proc()
  // Verify one using the test runner for `rexcode.isa.ppc_vle.tests`. Failed expectations are reported through the test context.
  test_one :: proc(mn: v.Mnemonic, fi: int, f: ^v.Encoding)
