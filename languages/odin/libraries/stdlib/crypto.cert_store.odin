import "core:crypto/cert_store"


// Trusted root certificates for verifying TLS servers.
package cert_store

  // append_der adds a DER-encoded certificate as a trusted root. The bytes are copied. A certificate already in the store is ignored, and on error the store is unchanged.
  append_der :: proc(store: ^Store, der: []byte) -> (err: Error)

  // append_pem adds every CERTIFICATE block in `data` as a trusted root, in order, skipping other blocks and the text between them. It stops at the first block that fails to decode or parse; the roots added before it stay in the store.
  append_pem :: proc(store: ^Store, data: []byte) -> Error

  // destroy frees every certificate in the store and resets it.
  destroy :: proc(store: ^Store)

  // init prepares an empty store that allocates with `allocator`.
  init :: proc(store: ^Store, allocator := context.allocator)
