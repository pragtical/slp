import "core:rexcode/ir/wasm/tests"

// Use `import "core:rexcode/ir/wasm/tests"` for tests support. The module provides `test_builder_emits_wasm_3_immediates`, `test_encoder_rejects_bad_operands`, `test_encoding_and_decoding_tables_agree` and `test_errors_name_their_offset`.
package rexcode_wasm_tests
  // Verify builder emits wasm 3 immediates using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_builder_emits_wasm_3_immediates :: proc(t: ^testing.T)
  // Verify encoder rejects bad operands using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_encoder_rejects_bad_operands :: proc(t: ^testing.T)
  // Verify encoding and decoding tables agree using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_encoding_and_decoding_tables_agree :: proc(t: ^testing.T)
  // Verify errors name their offset using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_errors_name_their_offset :: proc(t: ^testing.T)
  // Verify every opcode round trips using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_every_opcode_round_trips :: proc(t: ^testing.T)
  // Verify function bodies must be well nested using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_function_bodies_must_be_well_nested :: proc(t: ^testing.T)
  // Verify gc module prints and round trips using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_gc_module_prints_and_round_trips :: proc(t: ^testing.T)
  // Verify instructions decode print and reencode using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_instructions_decode_print_and_reencode :: proc(t: ^testing.T)
  // Verify leb against reference using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_leb_against_reference :: proc(t: ^testing.T)
  // Verify leb width limits using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_leb_width_limits :: proc(t: ^testing.T)
  // Verify malformed instructions are rejected using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_malformed_instructions_are_rejected :: proc(t: ^testing.T)
  // Verify malformed modules are rejected using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_malformed_modules_are_rejected :: proc(t: ^testing.T)
  // Verify module prints wat using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_module_prints_wat :: proc(t: ^testing.T)
  // Verify module round trips using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_module_round_trips :: proc(t: ^testing.T)
  // Verify mutated modules do not crash using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_mutated_modules_do_not_crash :: proc(t: ^testing.T)
  // Verify relocations attach to code using the test runner for `rexcode.ir.wasm.tests`. Failed expectations are reported through the test context.
  test_relocations_attach_to_code :: proc(t: ^testing.T)
