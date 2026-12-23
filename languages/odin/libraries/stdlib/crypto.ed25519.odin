import "core:crypto/ed25519"

// Use `import "core:crypto/ed25519"` for ed25519 support. The module provides `private_key_bytes`, `private_key_clear`, `private_key_generate` and `private_key_public_bytes`.
package ed25519

  // private_key_bytes sets dst to byte-encoding of priv_key.
  private_key_bytes :: proc(priv_key: ^Private_Key, dst: []byte)

  // private_key_clear clears priv_key to the uninitialized state.
  private_key_clear :: proc(priv_key: ^Private_Key)

  // private_key_generate uses the system entropy source to generate a new Private_Key. This will only fail if and only if (⟺) the system entropy source is missing or broken.
  private_key_generate :: proc(priv_key: ^Private_Key) -> bool

  // private_key_public_bytes sets dst to the byte-encoding of the public key corresponding to priv_key.
  private_key_public_bytes :: proc(priv_key: ^Private_Key, dst: []byte)

  // private_key_set sets priv_key to src.
  private_key_set :: proc(priv_key, src: ^Private_Key)

  // private_key_set_bytes decodes a byte-encoded private key, and returns true if and only if (⟺) the operation was successful.
  private_key_set_bytes :: proc(priv_key: ^Private_Key, b: []byte) -> bool

  // public_key_bytes sets dst to byte-encoding of pub_key.
  public_key_bytes :: proc(pub_key: ^Public_Key, dst: []byte)

  // public_key_clear clears pub_key to the uninitialized state.
  public_key_clear :: proc(pub_key: ^Public_Key)

  // public_key_equal returns true if and only if (⟺) pub_key is equal to other.
  public_key_equal :: proc(pub_key, other: ^Public_Key) -> bool

  // public_key_set sets pub_key to src.
  public_key_set :: proc(pub_key, src: ^Public_Key)

  // public_key_set_bytes decodes a byte-encoded public key, and returns true if and only if (⟺) the operation was successful.
  public_key_set_bytes :: proc(pub_key: ^Public_Key, b: []byte) -> bool

  // public_key_set_priv sets pub_key to the public component of priv_key.
  public_key_set_priv :: proc(pub_key: ^Public_Key, priv_key: ^Private_Key)

  // sign writes the signature by priv_key over msg to sig.
  sign :: proc(priv_key: ^Private_Key, msg, sig: []byte)

  // verify returns true if and only if (⟺) sig is a valid signature by pub_key over msg.
  verify :: proc(pub_key: ^Public_Key, msg, sig: []byte, allow_small_order_A := false) -> bool
