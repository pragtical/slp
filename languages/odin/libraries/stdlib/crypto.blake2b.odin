import "core:crypto/blake2b"

// Use `import "core:crypto/blake2b"` for blake2b support. The module provides `clone`, `final`, `init` and `init_mac`.
package blake2b

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^Context)

  // final finalizes the Context, writes the digest to hash, and calls reset on the Context.
  final :: proc(ctx: ^Context, hash: []byte, finalize_clone: bool = false)

  // init initializes a Context with the default BLAKE2b config.
  init :: proc(ctx: ^Context, digest_size := DIGEST_SIZE)

  // init_mac initializes a Context with a user provided key.
  init_mac :: proc(ctx: ^Context, key: []byte, digest_size := DIGEST_SIZE)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // update adds more data to the Context.
  update :: proc(ctx: ^Context, data: []byte)
