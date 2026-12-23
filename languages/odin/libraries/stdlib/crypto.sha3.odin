import "core:crypto/sha3"

// Use `import "core:crypto/sha3"` for sha3 support. The module provides `clone`, `final`, `init_224` and `init_256`.
package sha3

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^Context)

  // final finalizes the Context, writes the digest to hash, and calls reset on the Context.
  final :: proc(ctx: ^Context, hash: []byte, finalize_clone: bool = false)

  // init_224 initializes a Context for SHA3-224.
  init_224 :: proc(ctx: ^Context)

  // init_256 initializes a Context for SHA3-256.
  init_256 :: proc(ctx: ^Context)

  // init_384 initializes a Context for SHA3-384.
  init_384 :: proc(ctx: ^Context)

  // init_512 initializes a Context for SHA3-512.
  init_512 :: proc(ctx: ^Context)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // update adds more data to the Context.
  update :: proc(ctx: ^Context, data: []byte)
