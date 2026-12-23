import "core:crypto/ecdh"


// A generic interface to Elliptic Curve Diffie-Hellman key exchange.
package ecdh

  // curve returns the Curve used by a Private_Key or Public_Key instance.
  curve :: proc(k: ^$T) -> Curve where (T == Private_Key || T == Public_Key)

  // ecdh performs an Elliptic Curve Diffie-Hellman key exchange betwween the Private_Key and Public_Key, writing the shared secret to dst.
  ecdh :: proc(priv_key: ^Private_Key, pub_key: ^Public_Key, dst: []byte) -> bool

  // key_size returns the key size of a Private_Key or Public_Key in bytes.
  key_size :: proc(k: ^$T) -> int where (T == Private_Key || T == Public_Key)

  // private_key_bytes sets dst to byte-encoding of priv_key.
  private_key_bytes :: proc(priv_key: ^Private_Key, dst: []byte)

  // private_key_clear clears priv_key to the uninitialized state.
  private_key_clear :: proc(priv_key: ^Private_Key)

  // private_key_equal returns true if and only if (⟺) the private keys are equal, in constant time.
  private_key_equal :: proc(p, q: ^Private_Key) -> bool

  // private_key_generate uses the system entropy source to generate a new Private_Key. This will only fail if and only if (⟺) the system entropy source is missing or broken.
  private_key_generate :: proc(priv_key: ^Private_Key, curve: Curve) -> bool

  // private_key_public_bytes sets dst to the byte-encoding of the public key corresponding to priv_key.
  private_key_public_bytes :: proc(priv_key: ^Private_Key, dst: []byte)

  // private_key_set sets priv_key to src.
  private_key_set :: proc(priv_key, src: ^Private_Key)

  // private_key_set_bytes decodes a byte-encoded private key, and returns true if and only if (⟺) the operation was successful.
  private_key_set_bytes :: proc(priv_key: ^Private_Key, curve: Curve, b: []byte) -> bool

  // public_key_bytes sets dst to byte-encoding of pub_key.
  public_key_bytes :: proc(pub_key: ^Public_Key, dst: []byte)

  // public_key_clear clears pub_key to the uninitialized state.
  public_key_clear :: proc(pub_key: ^Public_Key)

  // public_key_equal returns true if and only if (⟺) the public keys are equal, in constant time.
  public_key_equal :: proc(p, q: ^Public_Key) -> bool

  // public_key_set sets pub_key to src.
  public_key_set :: proc(pub_key, src: ^Public_Key)

  // public_key_set_bytes decodes a byte-encoded public key, and returns true if and only if (⟺) the operation was successful.
  public_key_set_bytes :: proc(pub_key: ^Public_Key, curve: Curve, b: []byte) -> bool

  // public_key_set_priv sets pub_key to the public component of priv_key.
  public_key_set_priv :: proc(pub_key: ^Public_Key, priv_key: ^Private_Key)

  // shared_secret_size returns the shared secret size of a key exchange in bytes.
  shared_secret_size :: proc(k: ^$T) -> int where (T == Private_Key || T == Public_Key)
