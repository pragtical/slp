import "core:rexcode/ir/spirv/tests"

// Use `import "core:rexcode/ir/spirv/tests"` for tests support. The module provides `test_encode_out_of_range_indices`.
package rexcode_spirv_tests
  // Verify encode out of range indices using the test runner for `rexcode.ir.spirv.tests`. Failed expectations are reported through the test context.
  test_encode_out_of_range_indices :: proc(t: ^testing.T)
