import "core:rexcode/isa/x86/tests"

// Use `import "core:rexcode/isa/x86/tests"` for tests support. The module provides `alloc_exec`, `format_result`, `free_exec` and `i386_bytes_eq`.
package rexcode_x86_tests
  // Alloc exec for `rexcode.isa.x86.tests`. Usage: `rexcode_x86_tests.alloc_exec(size)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L62)
  alloc_exec :: proc(size: uint) -> []u8
  // Format result for `rexcode.isa.x86.tests`. Usage: `rexcode_x86_tests.format_result(r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L266)
  format_result :: proc(r: Result) -> string
  // Free exec for `rexcode.isa.x86.tests`. Usage: `rexcode_x86_tests.free_exec(buf)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L69)
  free_exec :: proc(buf: []u8)
  // I386 bytes eq for `rexcode.isa.x86.tests`. Usage: `rexcode_x86_tests.i386_bytes_eq(a, b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L3464)
  i386_bytes_eq :: proc(a, b: []u8) -> bool
  // I386 expect decode for `rexcode.isa.x86.tests`. Usage: `rexcode_x86_tests.i386_expect_decode(name, bytes, want_mnemonic, want_ops, want_reg0)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L3501)
  i386_expect_decode :: proc(name: string, bytes: []u8, want_mnemonic: x86.Mnemonic, want_ops: int, want_reg0: x86.Register = x86.NONE)
  // I386 expect encode for `rexcode.isa.x86.tests`. Usage: `rexcode_x86_tests.i386_expect_encode(name, insts, want)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L3470)
  i386_expect_encode :: proc(name: string, insts: []x86.Instruction, want: []u8)
  // I386 expect encode fails for `rexcode.isa.x86.tests`. Usage: `rexcode_x86_tests.i386_expect_encode_fails(name, insts)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L3488)
  i386_expect_encode_fails :: proc(name: string, insts: []x86.Instruction)
  // Log header for `rexcode.isa.x86.tests`. Usage: `rexcode_x86_tests.log_header(title)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L52)
  log_header :: proc(title: string)
  // Log section for `rexcode.isa.x86.tests`. Delegates to `fmt.printf("\n%s--- %s ---%s\n", YELLOW, title, RESET)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L48)
  log_section :: proc(title: string)
  // Entry point for the `rexcode.isa.x86.tests` example. Run the package directly to exercise the sample.
  main :: proc()

  // Several x86 mnemonics name ONE encoding -- SHL and SAL are both /4 in the shift group, JE and JZ are both 0x74. Which name a decode returns is declared by x86.MNEMONIC_ALIASES and enforced by the generator, which drops the aliased spelling before the decode tables are written; so encoding SAL and decoding it back yields SHL, and a round-trip compares canonical forms.
  mnemonics_eq :: proc(a, b: x86.Mnemonic) -> bool

  // print_highlighted: Print disassembly with ANSI color codes based on token metadata
  print_highlighted :: proc(text: string, tokens: []x86.Token)
  // Print summary for `rexcode.isa.x86.tests`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L3309)
  print_summary :: proc()
  // Read i32 le from the input. Returns `i32(u32(b[off]) | (u32(b[off+1]) << 8) | (u32(b[off+2]) << 16) | (u32(b[off+3]) << 24))`.
  read_i32_le :: proc(b: []u8, off: int) -> i32
  // Results equal for `rexcode.isa.x86.tests`. When `!ok`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tests/test.odin#L214)
  results_equal :: proc(a, b: Result, epsilon: f64) -> bool

  // 0xE3 is one opcode whose MNEMONIC is chosen by address size -- which counter register it tests -- and address size is the 67h axis, not REX.W. Modelling JRCXZ as `force_rex_w` made its encoding `48 E3 cb` (llvm-mc emits a bare `E3 cb`, and REX.W does not affect address size at all), gave JECXZ the bare encoding that is really JRCXZ in long mode, and left the decoder with three indistinguishable entries to guess between.
  run_addr_size_tests :: proc()

  // No encoding may be spelled by two mnemonics that both survive into the decode tables -- because the decoder would then have to choose between them with nothing to choose on, which is the defect x86.MNEMONIC_ALIASES exists to remove. Two entries are indistinguishable exactly when they agree on every field the decoder can read, so the property is computable from the tables themselves, and this recomputes it.
  run_alias_table_test :: proc()
  // Run the arithmetic tests case with the supplied test context. Inspect the recorded failures after the run.
  run_arithmetic_tests :: proc()
  // Run the avx tests case with the supplied test context. Inspect the recorded failures after the run.
  run_avx_tests :: proc()
  // Run the benchmarks case with the supplied test context. Inspect the recorded failures after the run.
  run_benchmarks :: proc()

  // Bubble sort on stack array - ~100 instructions
  run_bubble_sort_test :: proc()

  // THE BUILDERS AND THE TABLES MUST BE THE SAME GENERATION.
  run_builder_generation_test :: proc()
  // Run the compare tests case with the supplied test context. Inspect the recorded failures after the run.
  run_compare_tests :: proc()
  // Run the control tests case with the supplied test context. Inspect the recorded failures after the run.
  run_control_tests :: proc()
  // Run the decode only tests case with the supplied test context. Inspect the recorded failures after the run.
  run_decode_only_tests :: proc()

  // i386 encode/decode paths: short-form INC/DEC (0x40-0x4F), operand-size 66h, and rejection of 64-bit-only operands (R8-R15, XMM8+, SPL/BPL/SIL/DIL, REX.W).
  run_i386_tests :: proc()
  // Run the label addressing tests case with the supplied test context. Inspect the recorded failures after the run.
  run_label_addressing_tests :: proc()
  // Run the label map tests case with the supplied test context. Inspect the recorded failures after the run.
  run_label_map_tests :: proc()
  // Run the large tests case with the supplied test context. Inspect the recorded failures after the run.
  run_large_tests :: proc()
  // Run the match cache regression tests case with the supplied test context. Inspect the recorded failures after the run.
  run_match_cache_regression_tests :: proc()

  // 4x4 matrix multiply - 100+ instructions with actual matrix operations
  run_matrix_multiply_test :: proc()
  // Run the memory tests case with the supplied test context. Inspect the recorded failures after the run.
  run_memory_tests :: proc()
  // Run the mov tests case with the supplied test context. Inspect the recorded failures after the run.
  run_mov_tests :: proc()
  // Run the narrow width encoding tests case with the supplied test context. Inspect the recorded failures after the run.
  run_narrow_width_encoding_tests :: proc()

  // End-to-end proof: a 16-bit signed division. This is exactly what the sigil backend reported broken -- it needs CWD to sign-extend AX into DX:AX before `idiv r/m16`, then MOVSX to widen the quotient for the 64-bit return. With the pre-fix encoder, CWD emitted as CDQ (sign-extending the wrong width) and `movsx rax, ax` picked up a stray 66h, so the results were wrong. If either fix regresses, these cases fail (or fault).
  run_narrow_width_exec_tests :: proc()
  // Run the narrow width roundtrip tests case with the supplied test context. Inspect the recorded failures after the run.
  run_narrow_width_roundtrip_tests :: proc()

  // Prime sieve - counts primes up to 64 using Sieve of Eratosthenes
  run_prime_sieve_test :: proc()
  // Run the sse float tests case with the supplied test context. Inspect the recorded failures after the run.
  run_sse_float_tests :: proc()
  // Run the sse vector tests case with the supplied test context. Inspect the recorded failures after the run.
  run_sse_vector_tests :: proc()
  // Run the stack tests case with the supplied test context. Inspect the recorded failures after the run.
  run_stack_tests :: proc()
  // Run the test case with the supplied test context. Inspect the recorded failures after the run.
  run_test :: proc(t: Test) -> bool
  // Run the typed builder tests case with the supplied test context. Inspect the recorded failures after the run.
  run_typed_builder_tests :: proc()
