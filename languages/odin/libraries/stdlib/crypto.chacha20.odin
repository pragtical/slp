import "core:crypto/chacha20"

// Use `import "core:crypto/chacha20"` for chacha20 support. The module provides `init`, `keystream_bytes`, `reset` and `seek`.
package chacha20

  // init inititializes a Context for ChaCha20 or XChaCha20 with the provided key and iv.
  init :: proc(ctx: ^Context, key, iv: []byte, impl := DEFAULT_IMPLEMENTATION)

  // keystream_bytes fills dst with the raw (X)ChaCha20 keystream output.
  keystream_bytes :: proc(ctx: ^Context, dst: []byte)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // seek seeks the (X)ChaCha20 stream counter to the specified block.
  seek :: proc(ctx: ^Context, block_nr: u64)

  // xor_bytes XORs each byte in src with bytes taken from the (X)ChaCha20 keystream, and writes the resulting output to dst. Dst and src MUST alias exactly or not at all.
  xor_bytes :: proc(ctx: ^Context, dst, src: []byte)
