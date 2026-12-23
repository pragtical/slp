## Provides access to advanced cryptographic functionalities.
class Crypto extends RefCounted:

  ## Compares two `PackedByteArray`s for equality without leaking timing information in order to prevent timing attacks.
  func constant_time_compare(trusted: PackedByteArray, received: PackedByteArray) -> bool: pass

  ## Decrypt the given `ciphertext` with the provided private `key`.
  func decrypt(key: CryptoKey, ciphertext: PackedByteArray) -> PackedByteArray: pass

  ## Encrypt the given `plaintext` with the provided public `key`.
  func encrypt(key: CryptoKey, plaintext: PackedByteArray) -> PackedByteArray: pass

  ## Generates a `PackedByteArray` of cryptographically secure random bytes with given `size`.
  func generate_random_bytes(size: int) -> PackedByteArray: pass

  ## Generates an RSA `CryptoKey` that can be used for creating self-signed certificates and passed to `StreamPeerTLS.accept_stream`.
  func generate_rsa(size: int) -> CryptoKey: pass

  ## Generates a self-signed `X509Certificate` from the given `CryptoKey` and `issuer_name`. The certificate validity will be defined by `not_before` and `not_after` (first valid date and last valid date). The `issuer_name` must contain at least "CN=" (common name, i.e. the domain name), "O=" (organization, i.e. your company name), "C=" (country, i.e. 2 lettered ISO-3166 code of the country the organization is based in).
  func generate_self_signed_certificate(key: CryptoKey, issuer_name: String = "CN=myserver,O=myorganisation,C=IT", not_before: String = "20140101000000", not_after: String = "20340101000000") -> X509Certificate: pass

  ## Generates an [url=https://en.wikipedia.org/wiki/HMAC]HMAC[/url] digest of `msg` using `key`. The `hash_type` parameter is the hashing algorithm that is used for the inner and outer hashes.
  func hmac_digest(hash_type: int, key: PackedByteArray, msg: PackedByteArray) -> PackedByteArray: pass

  ## Sign a given `hash` of type `hash_type` with the provided private `key`.
  func sign(hash_type: int, hash: PackedByteArray, key: CryptoKey) -> PackedByteArray: pass

  ## Verify that a given `signature` for `hash` of type `hash_type` against the provided public `key`.
  func verify(hash_type: int, hash: PackedByteArray, signature: PackedByteArray, key: CryptoKey) -> bool: pass
