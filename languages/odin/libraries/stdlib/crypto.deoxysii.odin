import "core:crypto/deoxysii"

// Use `import "core:crypto/deoxysii"` for deoxysii support. The module provides `init`, `is_hardware_accelerated`, `open` and `reset`.
package deoxysii

  // init initializes a Context with the provided key.
  init :: proc(ctx: ^Context, key: []byte, impl := aes.DEFAULT_IMPLEMENTATION)

  // is_hardware_accelerated returns true if and only if (⟺) hardware accelerated Deoxys-II is supported.
  is_hardware_accelerated :: proc() -> bool

  // open authenticates the aad and ciphertext, and decrypts the ciphertext, with the provided Context, iv, and tag, and stores the output in dst, returning true if and only if (⟺) the authentication was successful. If authentication fails, the destination buffer will be zeroed.
  open :: proc(ctx: ^Context, dst, iv, aad, ciphertext, tag: []byte) -> bool

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // seal encrypts the plaintext and authenticates the aad and ciphertext, with the provided Context and iv, stores the output in dst and tag.
  seal :: proc(ctx: ^Context, dst, tag, iv, aad, plaintext: []byte)
