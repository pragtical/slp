import "core:crypto/ecdsa"


// Elliptic Curve Digital Signature Algorithm per SEC 2.0 section 4.1.
package ecdsa

  // curve returns the Curve used by a Private_Key or Public_Key instance.
  curve :: proc(k: ^$T) -> Curve where (T == Private_Key || T == Public_Key)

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

  // sign_asn1 returns the signature by priv_key over msg hased using hash_algo using the signing procedure as specified in SEC 1, Version 2.0, Section 4.1.3. ASN.1 DER requires minimal encoding, and the format is clunky and variable-length so for simplicity we allocate the signature.
  sign_asn1 :: proc(priv_key: ^Private_Key, hash_algo: hash.Algorithm, msg: []byte, allocator: runtime.Allocator, deterministic := !crypto.HAS_RAND_BYTES) -> ([]byte, bool)

  // sign_raw writes the signature by priv_key over msg hased using hash_algo to sig, using the signing procedure as specified in SEC 1, Version 2.0, Section 4.1.3.
  sign_raw :: proc(priv_key: ^Private_Key, hash_algo: hash.Algorithm, msg, sig: []byte, deterministic := !crypto.HAS_RAND_BYTES) -> bool

  // verify_asn1 returns true if and only if (⟺) sig is a valid signature by pub_key over msg, hased using hash_algo, per the verification procedure specifed in SEC 1, Version 2.0, Section 4.1.4.
  verify_asn1 :: proc(pub_key: ^Public_Key, hash_algo: hash.Algorithm, msg, sig: []byte) -> bool

  // verify_raw returns true if and only if (⟺) sig is a valid signature by pub_key over msg, hased using hash_algo, per the verification procedure specifed in SEC 1, Version 2.0, Section 4.1.4.
  verify_raw :: proc(pub_key: ^Public_Key, hash_algo: hash.Algorithm, msg, sig: []byte) -> bool
