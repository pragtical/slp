import "core:crypto/kmac"

// Use `import "core:crypto/kmac"` for kmac support. The module provides `clone`, `final`, `init_128` and `init_256`.
package kmac

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^Context)

  // final finalizes the Context, writes the tag to dst, and calls reset on the Context. This routine will panic if the dst length is less than MIN_TAG_SIZE.
  final :: proc(ctx: ^Context, dst: []byte)

  // init_128 initializes a Context for KMAC28. This routine will panic if the key length is less than MIN_KEY_SIZE_128.
  init_128 :: proc(ctx: ^Context, key, domain_sep: []byte)

  // init_256 initializes a Context for KMAC256. This routine will panic if the key length is less than MIN_KEY_SIZE_256.
  init_256 :: proc(ctx: ^Context, key, domain_sep: []byte)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // sum will compute the KMAC with the specified security strength, key, and domain separator over msg, and write the computed digest to dst.
  sum :: proc(sec_strength: int, dst, msg, key, domain_sep: []byte)

  // update adds more data to the Context.
  update :: proc(ctx: ^Context, data: []byte)

  // verify will verify the KMAC tag computed with the specified security strength, key and domain separator over msg and return true if and only if (⟺) the tag is valid.
  verify :: proc(sec_strength: int, tag, msg, key, domain_sep: []byte, allocator := context.temp_allocator) -> bool
