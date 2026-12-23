import "core:crypto/sha2"

// Use `import "core:crypto/sha2"` for sha2 support. The module provides `clone`, `final`, `init_224` and `init_256`.
package sha2

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^$T)

  // final finalizes the Context, writes the digest to hash, and calls reset on the Context.
  final :: proc(ctx: ^$T, hash: []byte, finalize_clone: bool = false)

  // init_224 initializes a Context_256 for SHA-224.
  init_224 :: proc(ctx: ^Context_256)

  // init_256 initializes a Context_256 for SHA-256.
  init_256 :: proc(ctx: ^Context_256)

  // init_384 initializes a Context_512 for SHA-384.
  init_384 :: proc(ctx: ^Context_512)

  // init_512 initializes a Context_512 for SHA-512.
  init_512 :: proc(ctx: ^Context_512)

  // init_512_256 initializes a Context_512 for SHA-512/256.
  init_512_256 :: proc(ctx: ^Context_512)

  // is_hardware_accelerated_256 returns true if and only if (⟺) hardware accelerated SHA-224/SHA-256 is supported.
  is_hardware_accelerated_256 :: proc() -> bool

  // is_hardware_accelerated_512 returns true if and only if (⟺) hardware accelerated SHA-384, SHA-512, and SHA-512/256 are supported.
  is_hardware_accelerated_512 :: proc() -> bool

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^$T)

  // update adds more data to the Context.
  update :: proc(ctx: ^$T, data: []byte)
