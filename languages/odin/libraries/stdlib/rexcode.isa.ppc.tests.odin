import "core:rexcode/isa/ppc/tests"

// Use `import "core:rexcode/isa/ppc/tests"` for tests support. The module provides `build_instruction`, `build_operand`, `check_print` and `main`.
package rexcode_ppc_tests

  // Build a canonical Instruction from the form's operand types using safe-fill values matching dump_verify_input.odin.
  build_instruction :: proc(mn: p.Mnemonic, fi: int, f: ^p.Encoding) -> (inst: p.Instruction, ok: bool)
  // Build operand for `rexcode.isa.ppc.tests`. When `enc == .OFFSET_BASE_X || enc == .OFFSET_VSX_X`, returns `p.op_mem(p.mem_x(p.R4, p.R5)), true`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tests/full_sweep.odin#L85)
  build_operand :: proc(ot: p.Operand_Type, enc: p.Operand_Encoding) -> (op: p.Operand, ok: bool)
  // Check print for `rexcode.isa.ppc.tests`. Usage: `rexcode_ppc_tests.check_print(name, inst, want_text)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tests/printer.odin#L13)
  check_print :: proc(name: string, inst: p.Instruction, want_text: string)
  // Entry point for the `rexcode.isa.ppc.tests` example. Run the package directly to exercise the sample.
  main :: proc()
  // Run the branch reloc case with the supplied test context. Inspect the recorded failures after the run.
  run_branch_reloc :: proc()
  // Run the decode sweep case with the supplied test context. Inspect the recorded failures after the run.
  run_decode_sweep :: proc()
  // Run the full sweep case with the supplied test context. Inspect the recorded failures after the run.
  run_full_sweep :: proc()
  // Run the printer case with the supplied test context. Inspect the recorded failures after the run.
  run_printer :: proc()
  // Run the roundtrip case with the supplied test context. Inspect the recorded failures after the run.
  run_roundtrip :: proc()
  // Run the smoke case with the supplied test context. Inspect the recorded failures after the run.
  run_smoke :: proc()
  // Safe fill for `rexcode.isa.ppc.tests`. Usage: `rexcode_ppc_tests.safe_fill(enc)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tests/decode_sweep.odin#L78)
  safe_fill :: proc(enc: p.Operand_Encoding) -> u32
  // Safe fpr for for `rexcode.isa.ppc.tests`. Possible results include `.F1`, `.F2` and `.F3`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tests/full_sweep.odin#L127)
  safe_fpr_for :: proc(enc: p.Operand_Encoding) -> p.Register
  // Safe gpr for for `rexcode.isa.ppc.tests`. Possible results include `.R3`, `.R4` and `.R5`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tests/full_sweep.odin#L118)
  safe_gpr_for :: proc(enc: p.Operand_Encoding) -> p.Register
  // Safe imm for for `rexcode.isa.ppc.tests`. Usage: `rexcode_ppc_tests.safe_imm_for(enc)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tests/full_sweep.odin#L154)
  safe_imm_for :: proc(enc: p.Operand_Encoding) -> i64
  // Safe vr for for `rexcode.isa.ppc.tests`. Possible results include `.V2`, `.V3` and `.V4`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tests/full_sweep.odin#L136)
  safe_vr_for :: proc(enc: p.Operand_Encoding) -> p.Register
  // Safe vsr for for `rexcode.isa.ppc.tests`. Usage: `rexcode_ppc_tests.safe_vsr_for(enc)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tests/full_sweep.odin#L145)
  safe_vsr_for :: proc(enc: p.Operand_Encoding) -> p.Register
  // Verify form using the test runner for `rexcode.isa.ppc.tests`. Failed expectations are reported through the test context.
  test_form :: proc(mn: p.Mnemonic, fi: int, f: ^p.Encoding, fails: ^[dynamic]string)
