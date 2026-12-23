-doc """
Erlang/OTP crypto module. Call its exports as `crypto:Function(Args)`.
""".
-module(crypto).

  -doc """
  Convert binary representation, of an integer, to an Erlang integer.
  """.
  -spec bytes_to_integer(binary()) -> integer().

  -doc """
  Get information about a cipher algorithm.
  Types: `Type :: cipher(), Result :: #{key_length := integer(), iv_length := integer(), block_size := integer(), mode := CipherModes, type := undefined | integer(), prop_aead := boolean()}, CipherModes :: undefined | cbc_mode | ccm_mode | cfb_mode | ctr_mode | ecb_mode | gcm_mode | ige_mode | ocb_mode | ofb_mode | wrap_mode | xts_mode`.
  """.
  -spec cipher_info(Type) -> Result.

  -doc """
  Compute the shared secret from the private key and the other party's public key.
  Types: `Type :: dh | ecdh | eddh | srp, SharedSecret :: binary(), OthersPublicKey :: dh_public() | ecdh_public() | srp_public(), MyPrivateKey :: dh_private() | ecdh_private() | {srp_public(), srp_private()}, Params :: dh_params() | ecdh_params() | srp_comp_params()`.
  """.
  -spec compute_key(Type, OthersPublicKey, MyPrivateKey, Params) -> SharedSecret.

  -doc """
  Finalize a streaming encryptions or decryptions operation and delivers the final bytes of the final block.
  Types: `State :: crypto_state(), FinalResult :: binary()`.
  """.
  -spec crypto_final(State) -> FinalResult.

  -doc """
  Return information about a crypto_state/0.
  Types: `State :: crypto_state(), Result :: map()`.
  """.
  -spec crypto_get_data(State) -> Result.

  -doc """
  Initialize the state for a streaming encryption or decryption operation.
  Types: `Cipher :: cipher_no_iv(), Key :: iodata(), FlagOrOptions :: crypto_opts() | boolean(), State :: crypto_state()`.
  """.
  -spec crypto_init(Cipher, Key, FlagOrOptions) -> State.

  -doc """
  Initialize the state for a streaming encryptions or decryptions operation.
  Types: `Cipher :: cipher_iv(), Key :: iodata(), IV :: iodata(), FlagOrOptions :: crypto_opts(), State :: crypto_state()`.
  """.
  -spec crypto_init(Cipher, Key, IV, FlagOrOptions) -> State.

  -doc """
  Do a complete encrypt or decrypt of the full text.
  Types: `Cipher :: cipher_no_iv(), Key :: iodata(), Data :: iodata(), FlagOrOptions :: crypto_opts() | boolean(), Result :: binary()`.
  """.
  -spec crypto_one_time(Cipher, Key, Data, FlagOrOptions) -> Result.

  -doc """
  Do a complete encrypt or decrypt of the full text.
  Types: `Cipher :: cipher_iv(), Key :: iodata(), IV :: iodata(), Data :: iodata(), FlagOrOptions :: crypto_opts() | boolean(), Result :: binary()`.
  """.
  -spec crypto_one_time(Cipher, Key, IV, Data, FlagOrOptions) -> Result.

  -doc """
  Do a complete encrypt or decrypt with an AEAD cipher of the full text.
  Types: `State :: crypto_state(), IV :: iodata(), InText :: iodata(), AAD :: iodata(), Result :: EncryptResult | DecryptResult, EncryptResult :: binary(), DecryptResult :: binary() | error`.
  """.
  -spec crypto_one_time_aead(State, IV, InText, AAD) -> Result.

  -doc """
  Do a complete encrypt with an AEAD cipher of the full text with the default tag length.
  Types: `Cipher :: cipher_aead(), Key :: iodata(), IV :: iodata(), InText :: iodata(), AAD :: iodata(), Result :: EncryptResult, EncryptResult :: {OutCryptoText, OutTag}, OutCryptoText :: binary(), OutTag :: binary()`.
  """.
  -spec crypto_one_time_aead(Cipher, Key, IV, InText, AAD, EncFlag :: true) -> Result.

  -doc """
  Do a complete encrypt or decrypt with an AEAD cipher of the full text.
  Types: `Cipher :: cipher_aead(), Key :: iodata(), IV :: iodata(), InText :: iodata(), AAD :: iodata(), TagOrTagLength :: EncryptTagLength | DecryptTag, EncryptTagLength :: non_neg_integer(), DecryptTag :: iodata(), EncFlag :: boolean(), Result :: EncryptResult | DecryptResult, EncryptResult :: {OutCryptoText, OutTag}, DecryptResult :: OutPlainText | error, OutCryptoText :: binary(), OutTag :: binary(), OutPlainText :: binary()`.
  """.
  -spec crypto_one_time_aead(Cipher, Key, IV, InText, AAD, TagOrTagLength, EncFlag) -> Result.

  -doc """
  Initializes AEAD cipher.
  Types: `Cipher :: cipher_aead(), Key :: iodata(), TagLength :: non_neg_integer(), EncFlag :: boolean(), Result :: crypto_state()`.
  """.
  -spec crypto_one_time_aead_init(Cipher, Key, TagLength, EncFlag) -> Result.

  -doc """
  Add data to a streaming encryption or decryption operation.
  Types: `State :: crypto_state(), Data :: iodata(), Result :: binary()`.
  """.
  -spec crypto_update(State, Data) -> Result.

  -doc """
  Regenerate shared secret from encapsulated secret and private key.
  Types: `Type :: kem(), MyPrivKey :: binary(), EncapSecret :: binary(), Secret :: binary()`.
  """.
  -spec decapsulate_key(Type, MyPrivKey, EncapSecret) -> Secret.

  -doc """
  Return the defining parameters of a elliptic curve.
  Types: `CurveName :: ec_named_curve(), ExplicitCurve :: ec_explicit_curve()`.
  """.
  -spec ec_curve(CurveName) -> ExplicitCurve.

  -doc """
  Return all supported named elliptic curves.
  Types: `EllipticCurve :: ec_named_curve() | edwards_curve_dh() | edwards_curve_ed()`.
  """.
  -spec ec_curves() -> [EllipticCurve].

  -doc """
  Enable or disable FIPs mode.
  Types: `Enable :: boolean(), Result :: boolean()`.
  """.
  -spec enable_fips_mode(Enable) -> Result.

  -doc """
  Generate encapsulated shared secret from the other party's public key.
  Types: `Type :: kem(), OthersPublicKey :: binary(), Secret :: binary(), EncapSecret :: binary()`.
  """.
  -spec encapsulate_key(Type, OthersPublicKey) -> {Secret, EncapSecret}.

  -doc """
  Add the engine to OpenSSL's internal list.
  Types: `Engine :: engine_ref(), Result :: ok | {error, Reason :: term()}`.
  """.
  -spec engine_add(Engine) -> Result.

  -doc """
  Get a reference to an already loaded engine with EngineId. An error tuple is returned if the engine cannot be unloaded.
  Types: `EngineId :: unicode:chardata(), Result :: {ok, Engine :: engine_ref()} | {error, Reason :: term()}`.
  """.
  -spec engine_by_id(EngineId) -> Result.

  -doc """
  Send ctrl commands to an OpenSSL engine.
  Types: `Engine :: term(), CmdName :: unicode:chardata(), CmdArg :: unicode:chardata(), Result :: ok | {error, Reason :: term()}`.
  """.
  -spec engine_ctrl_cmd_string(Engine, CmdName, CmdArg) -> Result.

  -doc """
  Send ctrl commands to an OpenSSL engine.
  Types: `Engine :: term(), CmdName :: unicode:chardata(), CmdArg :: unicode:chardata(), Optional :: boolean(), Result :: ok | {error, Reason :: term()}`.
  """.
  -spec engine_ctrl_cmd_string(Engine, CmdName, CmdArg, Optional) -> Result.

  -doc """
  Return a list of all possible engine methods.
  Types: `Result :: [engine_method_type()]`.
  """.
  -spec engine_get_all_methods() -> Result.

  -doc """
  Return the ID for the engine, or an empty binary if there is no id set.
  Types: `Engine :: engine_ref(), EngineId :: unicode:chardata()`.
  """.
  -spec engine_get_id(Engine) -> EngineId.

  -doc """
  Return the name (eg a description) for the engine, or an empty binary if there is no name set.
  Types: `Engine :: engine_ref(), EngineName :: unicode:chardata()`.
  """.
  -spec engine_get_name(Engine) -> EngineName.

  -doc """
  List the id's of all engines in OpenSSL's internal list.
  Types: `Result :: [EngineId :: unicode:chardata()]`.
  """.
  -spec engine_list() -> Result.

  -doc """
  Load an OpenSSL engine.
  Types: `EngineId :: unicode:chardata(), PreCmds :: [engine_cmnd()], PostCmds :: [engine_cmnd()], Result :: {ok, Engine :: engine_ref()} | {error, Reason :: term()}`.
  """.
  -spec engine_load(EngineId, PreCmds, PostCmds) -> Result.

  -doc """
  Register engine to handle some type of methods, for example engine_method_digests.
  Types: `Engine :: engine_ref(), EngineMethods :: [engine_method_type()], Result :: ok | {error, Reason :: term()}`.
  """.
  -spec engine_register(Engine, EngineMethods) -> Result.

  -doc """
  Remove the engine from OpenSSL's internal list.
  Types: `Engine :: engine_ref(), Result :: ok | {error, Reason :: term()}`.
  """.
  -spec engine_remove(Engine) -> Result.

  -doc """
  Unload an OpenSSL engine.
  Types: `Engine :: engine_ref(), Result :: ok | {error, Reason :: term()}`.
  """.
  -spec engine_unload(Engine) -> Result.

  -doc """
  Unregister engine so it does not handle some type of methods.
  Types: `Engine :: engine_ref(), EngineMethods :: [engine_method_type()], Result :: ok | {error, Reason :: term()}`.
  """.
  -spec engine_unregister(Engine, EngineMethods) -> Result.

  -doc """
  Load a dynamic engine if not already done.
  Types: `EngineId :: unicode:chardata(), LibPath :: unicode:chardata(), Result :: {ok, Engine :: engine_ref()} | {error, Reason :: term()}`.
  """.
  -spec ensure_engine_loaded(EngineId, LibPath) -> Result.

  -doc """
  Perform bit-wise XOR (exclusive or) on the data supplied.
  """.
  -spec exor(iodata(), iodata()) -> binary().

  -doc """
  Equivalent to generate_key/3.
  Types: `Type :: dh | ecdh | eddh | eddsa | rsa | mldsa() | mlkem512 | mlkem768 | mlkem1024 | slh_dsa() | srp, PublicKey :: dh_public() | ecdh_public() | rsa_public() | mldsa_public() | srp_public(), PrivKeyOut :: dh_private() | ecdh_private() | rsa_private() | mldsa_expanded_key() | {srp_public(), srp_private()}, Params :: dh_params() | ecdh_params() | eddsa_params() | rsa_params() | srp_gen_params() | []`.
  """.
  -spec generate_key(Type, Params) -> {PublicKey, PrivKeyOut}.

  -doc """
  Generate a public key.
  Types: `Type :: dh | ecdh | eddh | eddsa | rsa | mldsa() | mlkem512 | mlkem768 | mlkem1024 | srp | slh_dsa(), PublicKey :: dh_public() | ecdh_public() | rsa_public() | mldsa_public() | srp_public(), PrivKeyIn :: undefined | dh_private() | ecdh_private() | rsa_private() | mldsa_keygen_private() | {srp_public(), srp_private()}, PrivKeyOut :: dh_private() | ecdh_private() | rsa_private() | mldsa_expanded_key() | {srp_public(), srp_private()}, Params :: dh_params() | ecdh_params() | eddsa_params() | rsa_params() | srp_comp_params() | []`.
  """.
  -spec generate_key(Type, Params, PrivKeyIn) -> {PublicKey, PrivKeyOut}.

  -doc """
  Compute a message digest.
  Types: `Type :: hash_algorithm(), Data :: iodata(), Digest :: binary()`.
  """.
  -spec hash(Type, Data) -> Digest.

  -doc """
  Compare two binaries in constant time, such as results of HMAC computations.
  Types: `BinA :: binary(), BinB :: binary(), Result :: boolean()`.
  """.
  -spec hash_equals(BinA, BinB) -> Result.

  -doc """
  Finalize a streaming hash calculation.
  Types: `State :: hash_state(), Digest :: binary()`.
  """.
  -spec hash_final(State) -> Digest.

  -doc """
  Get information about a hash algorithm.
  Types: `Type :: hash_algorithm(), Result :: #{size := integer(), block_size := integer(), type := integer()}`.
  """.
  -spec hash_info(Type) -> Result.

  -doc """
  Initialize the state for a streaming hash digest calculation.
  Types: `Type :: hash_algorithm(), State :: hash_state()`.
  """.
  -spec hash_init(Type) -> State.

  -doc """
  Add data to a streaming digest calculation.
  Types: `State :: hash_state(), NewState :: hash_state(), Data :: iodata()`.
  """.
  -spec hash_update(State, Data) -> NewState.

  -doc """
  Compute a message digest for an xof_algorithm.
  Types: `Type :: hash_xof_algorithm(), Data :: iodata(), Length :: non_neg_integer(), Digest :: binary()`.
  """.
  -spec hash_xof(Type, Data, Length) -> Digest.

  -doc """
  Get information about crypto and the OpenSSL backend.
  """.
  -spec info() -> #{compile_type := normal | debug | valgrind | asan, cryptolib_version_compiled := string() | undefined, cryptolib_version_linked := string(), link_type := dynamic | static, otp_crypto_version := string(), fips_provider_available => boolean(), fips_provider_buildinfo => string()}.

  -doc """
  Get information about the operating status of FIPS.
  """.
  -spec info_fips() -> not_supported | not_enabled | enabled.

  -doc """
  Get the name and version of the libraries used by crypto.
  Types: `Name :: binary(), VerNum :: integer(), VerStr :: binary()`.
  """.
  -spec info_lib() -> [{Name, VerNum, VerStr}].

  -doc """
  Compute a poly1305 MAC (Message Authentication Code).
  Types: `Key :: iodata(), Data :: iodata(), Mac :: binary()`.
  """.
  -spec mac(Type :: poly1305, Key, Data) -> Mac.

  -doc """
  Compute a MAC (Message Authentication Code).
  Types: `Type :: hmac | cmac | poly1305, SubType :: hmac_hash_algorithm() | cmac_cipher_algorithm() | undefined, Key :: iodata(), Data :: iodata(), Mac :: binary()`.
  """.
  -spec mac(Type, SubType, Key, Data) -> Mac.

  -doc """
  Finalize a streaming MAC operation.
  Types: `State :: mac_state(), Mac :: binary()`.
  """.
  -spec mac_final(State) -> Mac.

  -doc """
  Finalize a MAC operation with a custom length.
  Types: `State :: mac_state(), MacLength :: pos_integer(), Mac :: binary()`.
  """.
  -spec mac_finalN(State, MacLength) -> Mac.

  -doc """
  Initialize a state for streaming poly1305 MAC calculation.
  Types: `Key :: iodata(), State :: mac_state()`.
  """.
  -spec mac_init(Type :: poly1305, Key) -> State.

  -doc """
  Initialize the state for streaming MAC calculation.
  Types: `Type :: hmac | cmac | poly1305, SubType :: hmac_hash_algorithm() | cmac_cipher_algorithm() | undefined, Key :: iodata(), State :: mac_state()`.
  """.
  -spec mac_init(Type, SubType, Key) -> State.

  -doc """
  Add data to a streaming MAC calculation.
  Types: `Data :: iodata(), State0 :: mac_state(), State :: mac_state()`.
  """.
  -spec mac_update(State0, Data) -> State.

  -doc """
  Compute a poly1305 MAC (Message Authentication Code) with a limited length.
  Types: `Key :: iodata(), Data :: iodata(), Mac :: binary(), MacLength :: pos_integer()`.
  """.
  -spec macN(Type :: poly1305, Key, Data, MacLength) -> Mac.

  -doc """
  Compute a MAC (Message Authentication Code) with a limited length.
  Types: `Type :: hmac | cmac | poly1305, SubType :: hmac_hash_algorithm() | cmac_cipher_algorithm() | undefined, Key :: iodata(), Data :: iodata(), Mac :: binary(), MacLength :: pos_integer()`.
  """.
  -spec macN(Type, SubType, Key, Data, MacLength) -> Mac.

  -doc """
  Compute the function N^P mod M.
  Types: `N :: binary() | integer(), P :: binary() | integer(), M :: binary() | integer(), Result :: binary() | error`.
  """.
  -spec mod_pow(N, P, M) -> Result.

  -doc """
  PKCS #5 PBKDF2 (Password-Based Key Derivation Function 2) in combination with HMAC.
  Types: `Digest :: sha | sha224 | sha256 | sha384 | sha512 | sha512_224 | sha512_256, Pass :: binary(), Salt :: binary(), Iter :: pos_integer(), KeyLen :: pos_integer(), Result :: binary()`.
  """.
  -spec pbkdf2_hmac(Digest, Pass, Salt, Iter, KeyLen) -> Result.

  -doc """
  Decrypt using a private key.
  Types: `Algorithm :: pk_encrypt_decrypt_algs(), CipherText :: binary(), PrivateKey :: rsa_private() | engine_key_ref(), Options :: pk_encrypt_decrypt_opts(), PlainText :: binary()`.
  """.
  -spec private_decrypt(Algorithm, CipherText, PrivateKey, Options) -> PlainText.

  -doc """
  Encrypt using a private key.
  Types: `Algorithm :: pk_encrypt_decrypt_algs(), PlainText :: binary(), PrivateKey :: rsa_private() | engine_key_ref(), Options :: pk_encrypt_decrypt_opts(), CipherText :: binary()`.
  """.
  -spec private_encrypt(Algorithm, PlainText, PrivateKey, Options) -> CipherText.

  -doc """
  Fetch public key from a private key stored in an Engine.
  Types: `Type :: rsa | dss, EnginePrivateKeyRef :: engine_key_ref(), PublicKey :: rsa_public() | dss_public()`.
  """.
  -spec privkey_to_pubkey(Type, EnginePrivateKeyRef) -> PublicKey.

  -doc """
  Decrypt using a public key.
  Types: `Algorithm :: pk_encrypt_decrypt_algs(), CipherText :: binary(), PublicKey :: rsa_public() | engine_key_ref(), Options :: pk_encrypt_decrypt_opts(), PlainText :: binary()`.
  """.
  -spec public_decrypt(Algorithm, CipherText, PublicKey, Options) -> PlainText.

  -doc """
  Encrypt using a public key.
  Types: `Algorithm :: pk_encrypt_decrypt_algs(), PlainText :: binary(), PublicKey :: rsa_public() | engine_key_ref(), Options :: pk_encrypt_decrypt_opts(), CipherText :: binary()`.
  """.
  -spec public_encrypt(Algorithm, PlainText, PublicKey, Options) -> CipherText.

  -doc """
  Create a generator for rand and save it in the process dictionary.
  """.
  -spec rand_seed() -> {rand:alg_handler(crypto), rand_plugin_state()}.

  -doc """
  Mixes in the bytes of the given binary into the internal state of OpenSSL's random number generator.
  """.
  -spec rand_seed(binary()) -> ok.

  -doc """
  Create a generator for rand with specified algorithm, and save it in the process dictionary.
  Types: `State :: {rand:alg_handler(crypto), rand_plugin_state()} | {rand:alg_handler(crypto_cache), rand_cache_state()} | {rand:alg_handler(crypto_aes), rand_plugin_aes_state()} | {rand:alg_handler(crypto_prng1), rand_plugin_prng1_state()}`.
  """.
  -spec rand_seed_alg(Alg :: crypto) -> {rand:alg_handler(crypto), rand_plugin_state()}; (Alg :: crypto_cache) -> {rand:alg_handler(crypto_cache), rand_cache_state()}; (ExportState :: {crypto, rand_plugin_state()}) -> {rand:alg_handler(crypto), rand_plugin_state()}; (ExportState :: {crypto_cache, rand_cache_state()}) -> {rand:alg_handler(crypto_cache), rand_cache_state()}; (ExportState :: {crypto_aes, rand_plugin_aes_state()}) -> {rand:alg_handler(crypto_aes), rand_plugin_aes_state()}; (ExportState :: {crypto_prng1, rand_plugin_prng1_init_state()}) -> {rand:alg_handler(crypto_prng1), rand_plugin_prng1_init_state()}; (State) -> State.

  -doc """
  Create and seed a generator for rand with specified algorithm, and save it in the process dictionary.
  """.
  -spec rand_seed_alg(Alg :: crypto_aes, Seed :: iodata()) -> {rand:alg_handler(crypto_aes), rand_plugin_aes_state()}; (Alg :: crypto_prng1, Seed :: iodata()) -> {rand:alg_handler(crypto_prng1), rand_plugin_prng1_state()}.

  -doc """
  Create a generator for rand with specified algorithm.
  Types: `State :: {rand:alg_handler(crypto), rand_plugin_state()} | {rand:alg_handler(crypto_cache), rand_cache_state()} | {rand:alg_handler(crypto_aes), rand_plugin_aes_state()} | {rand:alg_handler(crypto_prng1), rand_plugin_prng1_state()}`.
  """.
  -spec rand_seed_alg_s(Alg :: crypto) -> {rand:alg_handler(crypto), rand_plugin_state()}; (Alg :: crypto_cache) -> {rand:alg_handler(crypto_cache), rand_cache_state()}; (ExportState :: {crypto, rand_plugin_state()}) -> {rand:alg_handler(crypto), rand_plugin_state()}; (ExportState :: {crypto_cache, rand_cache_state()}) -> {rand:alg_handler(crypto_cache), rand_cache_state()}; (ExportState :: {crypto_aes, rand_plugin_aes_state()}) -> {rand:alg_handler(crypto_aes), rand_plugin_aes_state()}; (ExportState :: {crypto_prng1, rand_plugin_prng1_init_state()}) -> {rand:alg_handler(crypto_prng1), rand_plugin_prng1_init_state()}; (State) -> State.

  -doc """
  Create and seed a generator for rand with specified algorithm.
  """.
  -spec rand_seed_alg_s(Alg :: crypto_aes, Seed :: iodata()) -> {rand:alg_handler(crypto_aes), rand_plugin_aes_state()}; (Alg :: crypto_prng1, Seed :: iodata()) -> {rand:alg_handler(crypto_prng1), rand_plugin_prng1_state()}.

  -doc """
  Create a generator for rand.
  """.
  -spec rand_seed_s() -> {rand:alg_handler(crypto), rand_plugin_state()}.

  -doc """
  Generate a random integer number.
  """.
  -spec rand_uniform(crypto_integer(), crypto_integer()) -> crypto_integer().

  -doc """
  Equivalent to sign/5.
  Types: `Algorithm :: pk_sign_verify_algs(), DigestType :: rsa_digest_type() | dss_digest_type() | ecdsa_digest_type() | none, Msg :: iodata() | {digest, iodata()}, Key :: rsa_private() | dss_private() | [ecdsa_private() | ecdsa_params()] | [eddsa_private() | eddsa_params()] | mldsa_private() | slh_dsa_private() | engine_key_ref(), Signature :: binary()`.
  """.
  -spec sign(Algorithm, DigestType, Msg, Key) -> Signature.

  -doc """
  Create a digital signature.
  Types: `Algorithm :: pk_sign_verify_algs(), DigestType :: rsa_digest_type() | dss_digest_type() | ecdsa_digest_type() | none, Msg :: iodata() | {digest, iodata()}, Key :: rsa_private() | dss_private() | [ecdsa_private() | ecdsa_params()] | [eddsa_private() | eddsa_params()] | mldsa_private() | slh_dsa_private() | engine_key_ref(), Options :: pk_sign_verify_opts(), Signature :: binary()`.
  """.
  -spec sign(Algorithm, DigestType, Msg, Key, Options) -> Signature.

  -doc """
  Use application:start(crypto) instead.
  """.
  -spec start() -> ok | {error, Reason :: term()}.

  -doc """
  Use application:stop(crypto) instead.
  """.
  -spec stop() -> ok | {error, Reason :: term()}.

  -doc """
  Generate bytes with randomly uniform values 0..255.
  """.
  -spec strong_rand_bytes(N :: non_neg_integer()) -> binary().

  -doc """
  Generate a random integer in a specified range.
  """.
  -spec strong_rand_range(Range :: pos_integer()) -> N :: non_neg_integer(); (Range :: binary()) -> N :: binary().

  -doc """
  Get which crypto algorithms that are supported by the underlying libcrypto library.
  Types: `Type :: hashs | ciphers | kems | public_keys | macs | curves | rsa_opts, Support :: Hashs | Ciphers | KEMs | PKs | Macs | Curves | RSAopts, Hashs :: [sha1() | sha2() | sha3() | sha3_xof() | blake2() | ripemd160 | compatibility_only_hash()], Ciphers :: [cipher()], KEMs :: [kem()], PKs :: [rsa | dss | ecdsa | dh | ecdh | eddh | ec_gf2m], Macs :: [hmac | cmac | poly1305], Curves :: [ec_named_curve() | edwards_curve_dh() | edwards_curve_ed()], RSAopts :: [rsa_sign_verify_opt() | rsa_opt()]`.
  """.
  -spec supports(Type) -> Support.

  -doc """
  Equivalent to verify/6.
  Types: `Algorithm :: pk_sign_verify_algs(), DigestType :: rsa_digest_type() | dss_digest_type() | ecdsa_digest_type() | none, Msg :: iodata() | {digest, iodata()}, Signature :: binary(), Key :: rsa_public() | dss_public() | [ecdsa_public() | ecdsa_params()] | [eddsa_public() | eddsa_params()] | mldsa_public() | slh_dsa_public() | engine_key_ref(), Result :: boolean()`.
  """.
  -spec verify(Algorithm, DigestType, Msg, Signature, Key) -> Result.

  -doc """
  Verify a digital signature.
  Types: `Algorithm :: pk_sign_verify_algs(), DigestType :: rsa_digest_type() | dss_digest_type() | ecdsa_digest_type() | none, Msg :: iodata() | {digest, iodata()}, Signature :: binary(), Key :: rsa_public() | dss_public() | [ecdsa_public() | ecdsa_params()] | [eddsa_public() | eddsa_params()] | mldsa_public() | slh_dsa_public() | engine_key_ref(), Options :: pk_sign_verify_opts(), Result :: boolean()`.
  """.
  -spec verify(Algorithm, DigestType, Msg, Signature, Key, Options) -> Result.
