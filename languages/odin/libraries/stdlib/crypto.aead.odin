import "core:crypto/aead"


// A generic interface to Authenticated Encryption with Associated Data (`AEAD`) algorithms.
package aead

  // algorithm returns the Algorithm used by a Context instance.
  algorithm :: proc(ctx: ^Context) -> Algorithm

  // init initializes a Context with a specific AEAD Algorithm.
  init :: proc(ctx: ^Context, algorithm: Algorithm, key: []byte, impl: Implementation = nil)

  // iv_size returns the IV size of a Context instance in bytes.
  iv_size :: proc(ctx: ^Context) -> int

  // open_ctx authenticates the aad and ciphertext, and decrypts the ciphertext, with the provided Context, iv, and tag, and stores the output in dst, returning true if and only if (⟺) the authentication was successful. If authentication fails, the destination buffer will be zeroed.
  open_ctx :: proc(ctx: ^Context, dst, iv, aad, ciphertext, tag: []byte) -> bool

  // open authenticates the aad and ciphertext, and decrypts the ciphertext, with the provided algorithm, key, iv, and tag, and stores the output in dst, returning true if and only if (⟺) the authentication was successful. If authentication fails, the destination buffer will be zeroed.
  open_oneshot :: proc(algo: Algorithm, dst, key, iv, aad, ciphertext, tag: []byte, impl: Implementation = nil) -> bool

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // seal_ctx encrypts the plaintext and authenticates the aad and ciphertext, with the provided Context and iv, stores the output in dst and tag.
  seal_ctx :: proc(ctx: ^Context, dst, tag, iv, aad, plaintext: []byte)

  // seal_oneshot encrypts the plaintext and authenticates the aad and ciphertext, with the provided algorithm, key, and iv, stores the output in dst and tag.
  seal_oneshot :: proc(algo: Algorithm, dst, tag, key, iv, aad, plaintext: []byte, impl: Implementation = nil)

  // tag_size returns the tag size of a Context instance in bytes.
  tag_size :: proc(ctx: ^Context) -> int
