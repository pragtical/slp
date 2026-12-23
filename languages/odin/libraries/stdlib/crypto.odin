import "core:crypto"

// Use `import "core:crypto"` for crypto support. The module provides `compare_byte_ptrs_constant_time`, `compare_constant_time`, `is_zero_constant_time` and `rand_bytes`.
package crypto

  // compare_byte_ptrs_constant_time returns 1 if and only if (⟺) the bytes pointed to by a and b are equal, 0 otherwise.
  compare_byte_ptrs_constant_time :: proc(a, b: ^byte, n: int) -> int

  // compare_constant_time returns 1 if and only if (⟺) a and b are equal, 0 otherwise.
  compare_constant_time :: proc(a, b: []byte) -> int

  // is_zero_constant_time returns 1 if and only if (⟺) b is all 0s, 0 otherwise.
  is_zero_constant_time :: proc(b: []byte) -> int

  // rand_bytes fills the dst buffer with cryptographic entropy taken from the system entropy source. This routine will block if the system entropy source is not ready yet. All system entropy source failures are treated as catastrophic, resulting in a panic.
  rand_bytes :: proc(dst: []byte)

  // random_generator returns a `runtime.Random_Generator` backed by the system entropy source.
  random_generator :: proc() -> runtime.Random_Generator

  // Set each byte of a memory range to zero.
  zero_explicit :: proc(data: rawptr, len: int) -> rawptr
