import "core:crypto/poly1305"

// Use `import "core:crypto/poly1305"` for poly1305 support. The module provides `final`, `init`, `reset` and `sum`.
package poly1305

  // final finalizes the Context, writes the tag to dst, and calls reset on the Context.
  final :: proc(ctx: ^Context, dst: []byte)

  // init initializes a Context with the specified key. The key SHOULD be unique and MUST be unpredictable for each invocation.
  init :: proc(ctx: ^Context, key: []byte)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // sum will compute the Poly1305 MAC with the key over msg, and write the computed tag to dst. It requires that the dst buffer is the tag size.
  sum :: proc(dst, msg, key: []byte)

  // update adds more data to the Context.
  update :: proc(ctx: ^Context, data: []byte)

  // verify will verify the Poly1305 tag computed with the key over msg and return true if and only if (⟺) the tag is valid. It requires that the tag is correctly sized.
  verify :: proc(tag, msg, key: []byte) -> bool
