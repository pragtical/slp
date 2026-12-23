import "core:crypto/aes"

// Use `import "core:crypto/aes"` for aes support. The module provides `decrypt_ecb`, `encrypt_ecb`, `init_ctr` and `init_ctr_le64`.
package aes

  // decrypt_ecb decrypts the BLOCK_SIZE buffer src, and writes the result to dst.
  decrypt_ecb :: proc(ctx: ^Context_ECB, dst, src: []byte)

  // encrypt_ecb encrypts the BLOCK_SIZE buffer src, and writes the result to dst.
  encrypt_ecb :: proc(ctx: ^Context_ECB, dst, src: []byte)

  // init_ctr initializes a Context_CTR with the provided key and IV.
  init_ctr :: proc(ctx: ^Context_CTR, key, iv: []byte, impl := DEFAULT_IMPLEMENTATION)

  // init_ctr_le64 initializes a Context_CTR with the provided key and IV, using the first 8 bytes of the IV as a 64-bit little-endian counter that wraps at 2^64, with the last 8 bytes left as they are. This is a special case for WinZip AES (AE-1 and AE-2) as used by zip archives.
  init_ctr_le64 :: proc(ctx: ^Context_CTR, key, iv: []byte, impl := DEFAULT_IMPLEMENTATION)

  // init_ecb initializes a Context_ECB with the provided key.
  init_ecb :: proc(ctx: ^Context_ECB, key: []byte, impl := DEFAULT_IMPLEMENTATION)

  // init_gcm initializes a Context_GCM with the provided key.
  init_gcm :: proc(ctx: ^Context_GCM, key: []byte, impl := DEFAULT_IMPLEMENTATION)

  // is_hardware_accelerated returns true if and only if (⟺) hardware accelerated AES is supported.
  is_hardware_accelerated :: proc() -> bool

  // keystream_bytes_ctr fills dst with the raw AES-CTR keystream output.
  keystream_bytes_ctr :: proc(ctx: ^Context_CTR, dst: []byte)

  // open_gcm authenticates the aad and ciphertext, and decrypts the ciphertext, with the provided Context_GCM, iv, and tag, and stores the output in dst, returning true if and only if (⟺) the authentication was successful. If authentication fails, the destination buffer will be zeroed.
  open_gcm :: proc(ctx: ^Context_GCM, dst, iv, aad, ciphertext, tag: []byte) -> bool

  // reset_ctr sanitizes the Context_CTR. The Context_CTR must be re-initialized to be used again.
  reset_ctr :: proc(ctx: ^Context_CTR)

  // reset_ecb sanitizes the Context_ECB. The Context_ECB must be re-initialized to be used again.
  reset_ecb :: proc(ctx: ^Context_ECB)

  // reset_gcm sanitizes the Context_GCM. The Context_GCM must be re-initialized to be used again.
  reset_gcm :: proc(ctx: ^Context_GCM)

  // seal_gcm encrypts the plaintext and authenticates the aad and ciphertext, with the provided Context_GCM and iv, stores the output in dst and tag.
  seal_gcm :: proc(ctx: ^Context_GCM, dst, tag, iv, aad, plaintext: []byte)

  // xor_bytes_ctr XORs each byte in src with bytes taken from the AES-CTR keystream, and writes the resulting output to dst. dst and src MUST alias exactly or not at all.
  xor_bytes_ctr :: proc(ctx: ^Context_CTR, dst, src: []byte)
