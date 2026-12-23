import "core:crypto/legacy/sha1"

// Use `import "core:crypto/legacy/sha1"` for sha1 support. The module provides `clone`, `final`, `init` and `is_hardware_accelerated`.
package sha1

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^$T)

  // final finalizes the Context, writes the digest to hash, and calls reset on the Context.
  final :: proc(ctx: ^Context, hash: []byte, finalize_clone: bool = false)

  // init initializes a Context.
  init :: proc(ctx: ^Context)

  // is_hardware_accelerated returns true if and only if (⟺) hardware accelerated SHA-1 is supported.
  is_hardware_accelerated :: proc() -> bool

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^$T)

  // update adds more data to the Context.
  update :: proc(ctx: ^Context, data: []byte)
