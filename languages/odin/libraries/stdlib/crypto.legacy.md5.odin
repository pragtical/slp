import "core:crypto/legacy/md5"

// Use `import "core:crypto/legacy/md5"` for md5 support. The module provides `clone`, `final`, `init` and `reset`.
package md5

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^$T)

  // final finalizes the Context, writes the digest to hash, and calls reset on the Context.
  final :: proc(ctx: ^Context, hash: []byte, finalize_clone: bool = false)

  // init initializes a Context.
  init :: proc(ctx: ^Context)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^$T)

  // update adds more data to the Context.
  update :: proc(ctx: ^Context, data: []byte)
