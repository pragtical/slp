import "core:crypto/x448"

// Use `import "core:crypto/x448"` for x448 support. The module provides `scalarmult` and `scalarmult_basepoint`.
package x448

  // scalarmult "multiplies" the provided scalar and point, and writes the resulting point to dst.
  scalarmult :: proc(dst, scalar, point: []byte)

  // scalarmult_basepoint "multiplies" the provided scalar with the X448 base point and writes the resulting point to dst.
  scalarmult_basepoint :: proc(dst, scalar: []byte)
