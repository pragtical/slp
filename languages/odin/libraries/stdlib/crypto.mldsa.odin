import "core:crypto/mldsa"


// Module-Lattice-Based Digital Signature Algorithm.
package mldsa

  // key_size returns the key size of a Private_Key or Public_Key in bytes.
  key_size :: proc(k: ^$T) -> int where (T == Private_Key || T == Public_Key)

  // params returns the Parameters used by a Private_Key or Public_Key instance.
  params :: proc(k: ^$T) -> Parameters where (T == Private_Key || T == Public_Key)

  // private_key_bytes sets dst to byte-encoding of priv_key in the "seed" format.
  private_key_bytes :: proc(priv_key: ^Private_Key, dst: []byte)

  // private_key_clear clears priv_key to the uninitialized state.
  private_key_clear :: proc(priv_key: ^Private_Key)

  // private_key_equal returns true if and only if (⟺) the private keys are equal, in constant time.
  private_key_equal :: proc(p, q: ^Private_Key) -> bool

  // private_key_generate uses the system entropy source to generate a new Private_Key. This will only fail if and only if (⟺) the system entropy source is missing or broken.
  private_key_generate :: proc(priv_key: ^Private_Key, params: Parameters) -> bool

  // private_key_public_bytes sets dst to the byte-encoding of the public key corresponding to priv_key.
  private_key_public_bytes :: proc(priv_key: ^Private_Key, dst: []byte)

  // private_key_set sets priv_key to src.
  private_key_set :: proc(priv_key, src: ^Private_Key)

  // private_key_set_bytes decodes a byte-encoded private key in "seed" format, and returns true if and only if (⟺) the operation was successful.
  private_key_set_bytes :: proc(priv_key: ^Private_Key, params: Parameters, b: []byte) -> bool

  // public_key_bytes sets dst to byte-encoding of pub_key.
  public_key_bytes :: proc(pub_key: ^Public_Key, dst: []byte)

  // public_key_clear clears pub_key to the uninitialized state.
  public_key_clear :: proc(pub_key: ^Public_Key)

  // public_key_equal returns true if and only if (⟺) the public keys are equal, in constant time.
  public_key_equal :: proc(p, q: ^Public_Key) -> bool

  // public_key_set sets pub_key to src.
  public_key_set :: proc(pub_key, src: ^Public_Key)

  // public_key_set_bytes decodes a byte-encoded public key, and returns true if and only if (⟺) the operation was successful.
  public_key_set_bytes :: proc(pub_key: ^Public_Key, params: Parameters, b: []byte) -> bool

  // public_key_set_priv sets pub_key to the public component of priv_key.
  public_key_set_priv :: proc(pub_key: ^Public_Key, priv_key: ^Private_Key)

  // sign writes the signature by priv_key over (ctx, msg) to sig and returns true if and only if (⟺) the signing succeeded.
  sign :: proc(priv_key: ^Private_Key, ctx, msg, sig: []byte, deterministic := !crypto.HAS_RAND_BYTES) -> bool

  // signature_size returns the key size of a signature in bytes.
  signature_size :: proc(k: ^$T) -> int where (T == Private_Key || T == Public_Key)

  // verify returns true if and only if (⟺) sig is a valid signature by pub_key over (ctx, msg).
  verify :: proc(pub_key: ^Public_Key, ctx, msg, sig: []byte) -> bool
