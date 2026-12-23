import "core:crypto/x25519"

// Use `import "core:crypto/x25519"` for x25519 support. The module provides `scalarmult` and `scalarmult_basepoint`.
package x25519

  // scalarmult "multiplies" the provided scalar and point, and writes the resulting point to dst.
  scalarmult :: proc(dst, scalar, point: []byte)

  // scalarmult_basepoint "multiplies" the provided scalar with the X25519 base point and writes the resulting point to dst.
  scalarmult_basepoint :: proc(dst, scalar: []byte)
