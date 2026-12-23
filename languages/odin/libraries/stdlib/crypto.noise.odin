import "core:crypto/noise"


// An implementation of the Noise Protocol Framework (Revision 34).
package noise

  // If k is non-empty returns DECRYPT(k, n++, ad, ciphertext). Otherwise returns ciphertext. If an authentication failure occurs in DECRYPT() then n is not incremented and an error is signaled to the caller.
  cipherstate_decrypt_with_ad :: proc(self: ^Cipher_State, ad, ciphertext, dst: []byte) -> ([]byte, Status)

  // If k is non-empty returns ENCRYPT(k, n++, ad, plaintext). Otherwise returns plaintext.
  cipherstate_encrypt_with_ad :: proc(self: ^Cipher_State, ad, plaintext, dst: []byte) -> ([]byte, Status)

  // Returns true if k is non-empty, false otherwise.
  cipherstate_has_key :: proc(self: ^Cipher_State) -> bool

  // Sets k = key. Sets n = 0.
  cipherstate_initialize_key :: proc(self: ^Cipher_State, key: []byte, protocol: ^Protocol)

  // Sets k = REKEY(k).
  cipherstate_rekey :: proc(self: ^Cipher_State)
  // Cipherstate reset for `crypto.noise`. Usage: `noise.cipherstate_reset(self)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/noise/protocol.odin#L293)
  cipherstate_reset :: proc(self: ^Cipher_State)

  // cipherstates_n returns the interal counter used to generate the AEAD IV. This can be used to deal with out-of-order transport messages. See 11.4 of the specification.
  cipherstates_n :: proc(self: ^Cipher_States, seal_key: bool, n: u64) -> (u64, Status)

  // cipherstates_rekey updates the selected AEAD key, using a one way function. See 11.3 of the specification for examples of usage.
  cipherstates_rekey :: proc(self: ^Cipher_States, seal_key: bool) -> Status

  // cipherstates_reset sanitizes the Cipher_States.
  cipherstates_reset :: proc(self: ^Cipher_States)

  // cipherstates_set_n sets the interal counter used to generate the AEAD IV to an explicit value. This can be used to deal with out-of-order transport messages. See 11.4 of the specification.
  cipherstates_set_n :: proc(self: ^Cipher_States, seal_key: bool, n: u64) -> Status
  // Dh length for `crypto.noise`. Usage: `noise.dh_len(protocol)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/noise/protocol.odin#L42)
  dh_len :: proc(protocol: ^Protocol) -> int

  // Generates a new Diffie-Hellman key pair. A DH key pair consists of public_key and private_key elements. public_key represents an encoding of a DH public key into a byte sequence of length DHLEN. The public_key encoding details are specific to each set of DH functions.
  generate_keypair :: proc(protocol: ^Protocol, private_key: ^ecdh.Private_Key)

  // handshake_hash returns the handshake transcript hash of a completed handshake, for the purposes of channel binding. See 11.2 of the specification for details on usage.
  handshake_hash :: proc(self: ^Handshake_State) -> ([]byte, Status)

  // handshake_peer_identity returns the peer's static DH key used by a completed handshake.
  handshake_peer_identity :: proc(self: ^Handshake_State) -> (^ecdh.Public_Key, Status)

  // handshake_reset sanitizes the Handshake_State. It is both safe and recommended to call this as soon as practical (after any calls to handshake_peer_identity, handshake_hash, and handshake_split are complete).
  handshake_reset :: proc(self: ^Handshake_State)

  // handshake_split initializes a Cipher_States instance from a completed handshake. This can be called once and only once per Handshake_State instance.
  handshake_split :: proc(self: ^Handshake_State, cipher_states: ^Cipher_States) -> Status

  // Takes a byte sequence containing a Noise handshake message, and a payload_buffer to write the message's plaintext payload into. Performs the following steps, aborting if any DecryptAndHash() call returns an error: - Fetches and deletes the next message pattern from message_pattern, then sequentially processes each token from the message pattern: - For "e": Sets re (which must be empty) to the next DHLEN bytes from the message. Calls MixHash(re.public_key). - For "s": Sets temp to the next DHLEN + 16 bytes of the message if HasKey() == True, or to the next DHLEN bytes otherwise. Sets rs (which must be empty) to DecryptAndHash(temp). - For "ee": Calls MixKey(DH(e, re)). - For "es": Calls MixKey(DH(e, rs)) if initiator, MixKey(DH(s, re)) if responder. - For "se": Calls MixKey(DH(s, re)) if initiator, MixKey(DH(e, rs)) if responder. -For "ss": Calls MixKey(DH(s, rs)). - Calls DecryptAndHash() on the remaining bytes of the message and stores the output into payload_buffer. – (SKIPPED) If there are no more message patterns returns two new CipherState objects by calling Split().
  handshakestate_read_message :: proc(self: ^Handshake_State, message, dst: []byte, allocator := context.allocator) -> ([]byte, Status)
  // Handshakestate reset for `crypto.noise`. Usage: `noise.handshakestate_reset(self)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/noise/protocol.odin#L612)
  handshakestate_reset :: proc(self: ^Handshake_State)

  // Takes a payload byte sequence which may be zero-length, and a message_buffer to write the output into. Performs the following steps, aborting if any EncryptAndHash() call returns an error: - Fetches and deletes the next message pattern from message_pattern, then sequentially processes each token from the message pattern: - For "e": Sets e (which must be empty) to GENERATE_KEYPAIR(). Appends e.public_key to the buffer. Calls MixHash(e.public_key). - For "s": Appends EncryptAndHash(s.public_key) to the buffer. - For "ee": Calls MixKey(DH(e, re)). - For "es": Calls MixKey(DH(e, rs)) if initiator, MixKey(DH(s, re)) if responder. - For "se": Calls MixKey(DH(s, re)) if initiator, MixKey(DH(e, rs)) if responder. - For "ss": Calls MixKey(DH(s, rs)). - Appends EncryptAndHash(payload) to the buffer. – (SKIPPED) If there are no more message patterns returns two new CipherState objects by calling Split().
  handshakestate_write_message :: proc(self: ^Handshake_State, payload, dst: []byte, allocator := context.allocator) -> ([]byte, Status)
  // Hash length for `crypto.noise`. Usage: `noise.hash_len(protocol)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/noise/protocol.odin#L47)
  hash_len :: proc(protocol: ^Protocol) -> int

  // open_message authenticates the aad and ciphertext, decrypts the ciphertext and returns the resulting plaintext. The plaintext will ALWAYS be `len(ciphertext) - TAG_SIZE` bytes in length.
  open_message :: proc(self: ^Cipher_States, aad, ciphertext: []byte, dst: []byte = nil, allocator := context.allocator) -> ([]byte, Status)
  // Returns `HANDSHAKE_PATTERNS[pattern].is_one_way`.
  pattern_is_one_way :: proc(pattern: Handshake_Pattern) -> bool
  // Returns `HANDSHAKE_PATTERNS[pattern].is_psk`.
  pattern_is_psk :: proc(pattern: Handshake_Pattern) -> bool
  // Returns `len(HANDSHAKE_PATTERNS[pattern].messages)`.
  pattern_num_messages :: proc(pattern: Handshake_Pattern) -> int
  // Pattern requires initiator s for `crypto.noise`. Usage: `noise.pattern_requires_initiator_s(pattern)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/noise/patterns.odin#L104)
  pattern_requires_initiator_s :: proc(pattern: Handshake_Pattern) -> (pre: bool, hs: bool)
  // Pattern requires responder s for `crypto.noise`. Usage: `noise.pattern_requires_responder_s(pattern)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/noise/patterns.odin#L122)
  pattern_requires_responder_s :: proc(pattern: Handshake_Pattern) -> (pre: bool, hs: bool)
  // Protocol from string for `crypto.noise`. When `status != .Ok`, returns `status`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/noise/protocol.odin#L975)
  protocol_from_string :: proc(self: ^Protocol, protocol_name: string) -> Status

  // seal_message encrypts the provided data, authenticates the aad and ciphertext, and returns the resulting ciphertext. The ciphertext will ALWAYS be `len(plaintext) + TAG_SIZE` bytes in length.
  seal_message :: proc(self: ^Cipher_States, aad, plaintext: []byte, dst: []byte = nil, allocator := context.allocator) -> ([]byte, Status)

  // split_protocol_string splits a protocol string into individual components.
  split_protocol_string :: proc(protocol_name: string) -> (Handshake_Pattern, ecdh.Curve, aead.Algorithm, hash.Algorithm, Status)

  // Sets plaintext = DecryptWithAd(h, ciphertext), calls MixHash(ciphertext), and returns plaintext.
  symmetricstate_decrypt_and_hash :: proc(self: ^Symmetric_State, ciphertext, dst: []byte) -> ([]byte, Status)

  // Sets ciphertext = EncryptWithAd(h, plaintext), calls MixHash(ciphertext), and returns ciphertext.
  symmetricstate_encrypt_and_hash :: proc(self: ^Symmetric_State, plaintext, dst: []byte) -> ([]byte, Status)

  // Returns h. This function should only be called at the end of a handshake, i.e. after the Split() function has been called.
  symmetricstate_get_handshake_hash :: proc(self: ^Symmetric_State) -> []byte

  // Takes an arbitrary-length protocol_name byte sequence (see Section 8). Executes the following steps: - If protocol_name is less than or equal to HASHLEN bytes in length, sets h equal to protocol_name with zero bytes appended to make HASHLEN bytes. - Otherwise sets h = HASH(protocol_name). - Sets ck = h. - Calls InitializeKey(empty).
  symmetricstate_initialize :: proc(ss: ^Symmetric_State, protocol_name: string) -> Status

  // Sets h = HASH(h || data).
  symmetricstate_mix_hash :: proc(self: ^Symmetric_State, data: ..[]byte)

  // Executes the following steps: - Sets ck, temp_k = HKDF(ck, input_key_material, 2). - If HASHLEN is 64, then truncates temp_k to 32 bytes. - Calls InitializeKey(temp_k).
  symmetricstate_mix_key :: proc(self: ^Symmetric_State, input_key_material: []byte)

  // This function is used for handling pre-shared symmetric keys, as described in Section 9. It executes the following steps: - Sets ck, temp_h, temp_k = HKDF(ck, input_key_material, 3). - Calls MixHash(temp_h). - If HASHLEN is 64, then truncates temp_k to 32 bytes. - Calls InitializeKey(temp_k).
  symmetricstate_mix_key_and_hash :: proc(self: ^Symmetric_State, input_key_material: []byte)
  // Symmetricstate reset for `crypto.noise`. Usage: `noise.symmetricstate_reset(self)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/noise/protocol.odin#L438)
  symmetricstate_reset :: proc(self: ^Symmetric_State)

  // Returns a pair of CipherState objects for encrypting transport messages. Executes the following steps, where zerolen is a zero-length byte sequence: - Sets temp_k1, temp_k2 = HKDF(ck, zerolen, 2). - If HASHLEN is 64, then truncates temp_k1 and temp_k2 to 32 bytes. - Creates two new CipherState objects c1 and c2. - Calls c1.InitializeKey(temp_k1) and c2.InitializeKey(temp_k2). - Returns the pair (c1, c2).
  symmetricstate_split :: proc(self: ^Symmetric_State, cipher_states: ^Cipher_States)
