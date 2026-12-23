import "core:crypto/hmac"

// Use `import "core:crypto/hmac"` for hmac support. The module provides `algorithm`, `clone`, `final` and `init`.
package hmac

  // algorithm returns the Algorithm used by a Context instance.
  algorithm :: proc(ctx: ^Context) -> hash.Algorithm

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^Context)

  // final finalizes the Context, writes the tag to dst, and calls reset on the Context.
  final :: proc(ctx: ^Context, dst: []byte)

  // init initializes a Context with a specific hash Algorithm and key.
  init :: proc(ctx: ^Context, algorithm: hash.Algorithm, key: []byte)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // sum will compute the HMAC with the specified algorithm and key over msg, and write the computed tag to dst. It requires that the dst buffer is the tag size.
  sum :: proc(algorithm: hash.Algorithm, dst, msg, key: []byte)

  // tag_size returns the tag size of a Context instance in bytes.
  tag_size :: proc(ctx: ^Context) -> int

  // update adds more data to the Context.
  update :: proc(ctx: ^Context, data: []byte)

  // verify will verify the HMAC tag computed with the specified algorithm and key over msg and return true if and only if (⟺) the tag is valid. It requires that the tag is correctly sized.
  verify :: proc(algorithm: hash.Algorithm, tag, msg, key: []byte) -> bool
