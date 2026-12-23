import "core:crypto/sm3"

// Use `import "core:crypto/sm3"` for sm3 support. The module provides `clone`, `final`, `init` and `reset`.
package sm3

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^Context)

  // final finalizes the Context, writes the digest to hash, and calls reset on the Context.
  final :: proc(ctx: ^Context, hash: []byte, finalize_clone: bool = false)

  // init initializes a Context.
  init :: proc(ctx: ^Context)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // update adds more data to the Context.
  update :: proc(ctx: ^Context, data: []byte)
