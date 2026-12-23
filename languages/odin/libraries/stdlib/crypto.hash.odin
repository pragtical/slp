import "core:crypto/hash"


// A generic interface to the supported hash algorithms.
package crypto_hash

  // algorithm returns the Algorithm used by a Context instance.
  algorithm :: proc(ctx: ^Context) -> Algorithm

  // block_size returns the block size of a Context instance in bytes.
  block_size :: proc(ctx: ^Context) -> int

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^Context)

  // digest_size returns the digest size of a Context instance in bytes.
  digest_size :: proc(ctx: ^Context) -> int

  // final finalizes the Context, writes the digest to hash, and calls reset on the Context.
  final :: proc(ctx: ^Context, hash: []byte, finalize_clone: bool = false)

  // hash_bytes will hash the given input and return the computed digest in a newly allocated slice.
  hash_bytes :: proc(algorithm: Algorithm, data: []byte, allocator := context.allocator) -> []byte

  // hash_bytes_to_buffer will hash the given input and write the computed digest into the third parameter. It requires that the destination buffer is at least as big as the digest size. The provided destination buffer is returned to match the behavior of `hash_bytes`.
  hash_bytes_to_buffer :: proc(algorithm: Algorithm, data, hash: []byte) -> []byte

  // hash_bytes will hash the given input and return the computed digest in a newly allocated slice.
  hash_string :: proc(algorithm: Algorithm, data: string, allocator := context.allocator) -> []byte

  // hash_string_to_buffer will hash the given input and assign the computed digest to the third parameter. It requires that the destination buffer is at least as big as the digest size. The provided destination buffer is returned to match the behavior of `hash_string`.
  hash_string_to_buffer :: proc(algorithm: Algorithm, data: string, hash: []byte) -> []byte

  // init initializes a Context with a specific hash Algorithm.
  init :: proc(ctx: ^Context, algorithm: Algorithm)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // update adds more data to the Context.
  update :: proc(ctx: ^Context, data: []byte)
