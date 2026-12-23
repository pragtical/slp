import "core:simd"

// Use `import "core:simd"` for SIMD support. The module provides `from_slice`.
package simd

  // Convert slice to SIMD vector.
  from_slice :: proc($T: typeid/#simd[$LANES]$E, slice: []E) -> T
