import "core:crypto/chacha20poly1305"

// Use `import "core:crypto/chacha20poly1305"` for chacha20poly1305 support. The module provides `init`, `init_xchacha`, `open` and `reset`.
package chacha20poly1305

  // init initializes a Context with the provided key, for AEAD_CHACHA20_POLY1305.
  init :: proc(ctx: ^Context, key: []byte, impl := chacha20.DEFAULT_IMPLEMENTATION)

  // init_xchacha initializes a Context with the provided key, for AEAD_XChaCha20_Poly1305.
  init_xchacha :: proc(ctx: ^Context, key: []byte, impl := chacha20.DEFAULT_IMPLEMENTATION)

  // open authenticates the aad and ciphertext, and decrypts the ciphertext, with the provided Context, iv, and tag, and stores the output in dst, returning true if and only if (⟺) the authentication was successful. If authentication fails, the destination buffer will be zeroed.
  open :: proc(ctx: ^Context, dst, iv, aad, ciphertext, tag: []byte) -> bool

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // seal encrypts the plaintext and authenticates the aad and ciphertext, with the provided Context and iv, stores the output in dst and tag.
  seal :: proc(ctx: ^Context, dst, tag, iv, aad, plaintext: []byte)
