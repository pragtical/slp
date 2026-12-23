import "core:crypto/mlkem"


// ML-KEM Module-Lattice-Based Key-Encapsulation Mechanism.
package mlkem

  // decaps uses the decapsulation key to generate a shared secret from a ciphertext. Due to ML-KEM's implicit rejection mechanism, this function will only return false if and only if (⟺) the lengths of the inputs are invalid or the decapsulation key is uninitialized.
  decaps :: proc(dk: ^Decapsulation_Key, ciphertext, shared_secret: []byte) -> bool

  // decapsulation_key_bytes sets dst to byte-encoding of dk in the (d, z) "seed" format.
  decapsulation_key_bytes :: proc(dk: ^Decapsulation_Key, dst: []byte)

  // decapsulation_key_clear clears dk to the uninitialized state.
  decapsulation_key_clear :: proc(dk: ^Decapsulation_Key)

  // decapsulation_key_encaps_bytes sets dst to the byte-encoding of the encasulation key corresponding to dk.
  decapsulation_key_encaps_bytes :: proc(dk: ^Decapsulation_Key, dst: []byte)

  // decapsulation_key_expanded_bytes sets dst to the byte-encoding of dk. in the expanded FIPS 203 format. This primarily exists for export purposes.
  decapsulation_key_expanded_bytes :: proc(dk: ^Decapsulation_Key, dst: []byte)

  // decapsulation_key_generate uses the system entropy source to generate a decapsulation key. This will only fail if and only if (⟺) the system entropy source is missing or broken.
  decapsulation_key_generate :: proc(dk: ^Decapsulation_Key, params: Parameters) -> bool

  // decapsulation_key_set_bytes decodes a byte-encoded decapsulation key in (d, z) "seed" format, and returns true if and only if (⟺) the operation was successful.
  decapsulation_key_set_bytes :: proc(dk: ^Decapsulation_Key, params: Parameters, seed: []byte) -> bool

  // encaps_ek uses the encapsulation key to generate a shared secret and an associated ciphertext. This routine will fail if the system entropy source is unavailable.
  encaps_ek :: proc(ek: ^Encapsulation_Key, shared_secret, ciphertext: []byte) -> bool

  // encaps_raw_ek_bytes uses the byte encoded encapsulation key to generate a shared secret and an associated ciphertext. This routine will fail if the system entropy source is unavailable, or of the encapsulation key is invalid.
  encaps_ek_raw_bytes :: proc(params: Parameters, raw_ek, shared_secret, ciphertext: []byte) -> bool

  // encapsulation_key_encaps_bytes sets dst to the byte-encoding of ek.
  encapsulation_key_bytes :: proc(ek: ^Encapsulation_Key, dst: []byte)

  // encapsulation_key_clear clears ek to the uninitialized state.
  encapsulation_key_clear :: proc(ek: ^Encapsulation_Key)

  // encapsulation_key_set_bytes decodes a byte-encoded encapsulation key, and returns true if and only if (⟺) the operation was successful.
  encapsulation_key_set_bytes :: proc(ek: ^Encapsulation_Key, params: Parameters, b: []byte) -> bool

  // encapsulation_key_set_decaps sets ek to the encapsulation key corresponding to dk.
  encapsulation_key_set_decaps :: proc(ek: ^Encapsulation_Key, dk: ^Decapsulation_Key)

  // key_size returns the key size of a Decapsulation_Key or Encapsulation_Key in bytes.
  key_size :: proc(k: ^$T) -> int where (T == Encapsulation_Key || T == Decapsulation_Key)

  // params returns the Parameters used by a Decapsulation_Key or Encapsulation_Key instance.
  params :: proc(k: ^$T) -> Parameters where (T == Encapsulation_Key || T == Decapsulation_Key)
