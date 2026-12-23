import "core:crypto/rsa"


// RSA (Rivest–Shamir–Adleman) cryptosystem.
package rsa
  // Factor copyout for `crypto.rsa`. Usage: `rsa.factor_copyout(n, dst)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/rsa/rsa_int.odin#L99)
  factor_copyout :: proc(n: ^Factor, dst: []byte) -> (n_len: int)
  // Factor set for `crypto.rsa`. Updates `n.v_len`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/rsa/rsa_int.odin#L82)
  factor_set :: proc(n, other: ^Factor)
  // Factor set bytes for `crypto.rsa`. When `b_len > size_of(n.v) || b_len == 0`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/rsa/rsa_int.odin#L68)
  factor_set_bytes :: proc(n: ^Factor, b: []byte) -> bool
  // Modulus copyout for `crypto.rsa`. Usage: `rsa.modulus_copyout(n, dst)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/rsa/rsa_int.odin#L46)
  modulus_copyout :: proc(n: ^Modulus, dst: []byte) -> (n_len: int)
  // Modulus is odd for `crypto.rsa`. When `n.v_len == 0 || n.v[n.v_len-1] & 1 == 0`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/rsa/rsa_int.odin#L60)
  modulus_is_odd :: proc(n: ^Modulus) -> bool
  // Modulus set for `crypto.rsa`. Updates `n.v_len`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/rsa/rsa_int.odin#L29)
  modulus_set :: proc(n, other: ^Modulus)
  // Modulus set bytes for `crypto.rsa`. When `b_len > size_of(n.v) || b_len == 0`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/rsa/rsa_int.odin#L15)
  modulus_set_bytes :: proc(n: ^Modulus, b: []byte) -> bool

  // private_key_clear clears priv_key to the uninitialized state.
  private_key_clear :: proc(priv_key: ^Private_Key)

  // private_key_d copies the private key's private exponent `d` to dst if dst is non-nil and of sufficient size, and returns the number of bytes copied/would be copied (ie: calling with `dst = nil` gets the required size).
  private_key_d :: proc(priv_key: ^Private_Key, dst: []byte) -> (n_len: int)

  // private_key_dp copies the private key's first reduced exponent `d % (p-1)` to dst if dst is non-nil and of sufficient size, and returns the number of bytes copied/would be copied (ie: calling with `dst = nil` gets the required size).
  private_key_dp :: proc(priv_key: ^Private_Key, dst: []byte) -> (n_len: int)

  // private_key_dq copies the private key's second reduced exponent `d % (q-1)` to dst if dst is non-nil and of sufficient size, and returns the number of bytes copied/would be copied (ie: calling with `dst = nil` gets the required size).
  private_key_dq :: proc(priv_key: ^Private_Key, dst: []byte) -> (n_len: int)

  // private_key_e returns the private key's public exponent as a u32.
  private_key_e :: proc(priv_key: ^Private_Key) -> u32

  // private_key_equal returns true if and only if (⟺) priv_key is equal to other.
  private_key_equal :: proc(priv_key, other: ^Private_Key) -> bool

  // private_key_generate uses the system entropy source to generate a new Private_Key. The key size is specified in bits, and must be a multiple of 8.
  private_key_generate :: proc(priv_key: ^Private_Key, key_size := DEFAULT_MODULUS_SIZE) -> bool

  // private_key_iq copies the private key's CRT coefficient `iq` to dst if dst is non-nil and of sufficient size, and returns the number of bytes copied/would be copied (ie: calling with`dst = nil` gets the required size).
  private_key_iq :: proc(priv_key: ^Private_Key, dst: []byte) -> (n_len: int)

  // private_key_n copies the private key's public modulus to dst if dst is non-nil and of sufficient size, and returns the number of bytes copied/would be copied (ie: calling with `dst = nil` gets the required size).
  private_key_n :: proc(priv_key: ^Private_Key, dst: []byte) -> (n_len: int)

  // private_key_p copies the private key's first prime factor `p` to dst if dst is non-nil and of sufficient size, and returns the number of bytes copied/would be copied (ie: calling with `dst = nil` gets the required size).
  private_key_p :: proc(priv_key: ^Private_Key, dst: []byte) -> (n_len: int)

  // private_key_q copies the private key's second prime factor `q` to dst if dst is non-nil and of sufficient size, and returns the number of bytes copied/would be copied (ie: calling with `dst = nil` gets the required size).
  private_key_q :: proc(priv_key: ^Private_Key, dst: []byte) -> (n_len: int)

  // private_key_set sets priv_key to src.
  private_key_set :: proc(priv_key, src: ^Private_Key)

  // private_key_size returns the size of the private key's public modulus in bytes. All ciphertexts and signatures will also be this size.
  private_key_size :: proc(priv_key: ^Private_Key) -> int

  // public_key_clear clears pub_key to the uninitialized state.
  public_key_clear :: proc(pub_key: ^Public_Key)

  // public_key_e returns the public key's exponent `e` as a u32.
  public_key_e :: proc(pub_key: ^Public_Key) -> u32

  // public_key_equal returns true if and only if (⟺) pub_key is equal to other.
  public_key_equal :: proc(pub_key, other: ^Public_Key) -> bool

  // public_key_n copies the public key's modulus `n` to dst if dst is non-nil and of sufficient size, and returns the number of bytes copied/would be copied (ie: calling with `dst = nil` gets the required size).
  public_key_n :: proc(pub_key: ^Public_Key, dst: []byte) -> (n_len: int)

  // public_key_set sets pub_key to src.
  public_key_set :: proc(pub_key, src: ^Public_Key)

  // public_key_set_bytes sets a public key from byte-encoded components, and returns true if and only if (⟺) the operation was successful.
  public_key_set_bytes :: proc(pub_key: ^Public_Key, n, e: []byte) -> bool

  // public_key_set_priv sets pub_key to the public component of priv_key.
  public_key_set_priv :: proc(pub_key: ^Public_Key, priv_key: ^Private_Key)

  // public_key_size returns the size of the public key's modulus in bytes. All ciphertexts and signatures will also be this size.
  public_key_size :: proc(pub_key: ^Public_Key) -> int

  // sign_pkcs1 returns true if and only if (⟺) it successfully writes the PKCS#1 signature by priv_key over msg, hashed using hash_algo. If pre_hashed is set to true, it is assumed that msg is already hashed.
  sign_pkcs1 :: proc(priv_key: ^Private_Key, hash_algo: hash.Algorithm, msg, sig: []byte, is_prehashed := false) -> bool

  // size returns the size of the key's public modulus in bytes. All ciphertexts and signatures will also be this size.
  size :: proc(key: ^$T) -> int where T == Private_Key || T == Private_Key

  // unsafe_decrypt_tls_pms decrypts a TLS RSA-Encrypted Premaster Secret Message, unconditionally moves the decrypted plaintext to `data[:48]`, and returns 1 if and only if (⟺) the operation was successful.
  unsafe_decrypt_tls_pms :: proc(priv_key: ^Private_Key, data: []byte) -> u32

  // verify_pkcs1 returns true if and only if (⟺) sig is a valid PKCS#1 signature by pub_key over msg, hased using hash_algo. If pre_hashed is set to true, it is assumed that msg is already hashed.
  verify_pkcs1 :: proc(pub_key: ^Public_Key, hash_algo: hash.Algorithm, msg, sig: []byte, is_prehashed := false) -> bool
