import "core:rexcode/isa/mips/tests"

// Use `import "core:rexcode/isa/mips/tests"` for tests support. The module provides `check`, `main`, `run_decoder_tests` and `run_encoder_tests`.
package rexcode_mips_tests
  // Check for `rexcode.isa.mips.tests`. Usage: `rexcode_mips_tests.check(name, m, want_bits, want_mask)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/mips/tests/smoke.odin#L18)
  check :: proc(name: string, m: mips.Mnemonic, want_bits, want_mask: u32)
  // Entry point for the `rexcode.isa.mips.tests` example. Run the package directly to exercise the sample.
  main :: proc()
  // Run the decoder tests case with the supplied test context. Inspect the recorded failures after the run.
  run_decoder_tests :: proc()
  // Run the encoder tests case with the supplied test context. Inspect the recorded failures after the run.
  run_encoder_tests :: proc()
  // Run the printer tests case with the supplied test context. Inspect the recorded failures after the run.
  run_printer_tests :: proc()
