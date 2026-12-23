## A cryptographic key (RSA or elliptic-curve).
class CryptoKey extends Resource:

  ## Returns `true` if this CryptoKey only has the public part, and not the private one.
  func is_public_only() -> bool: pass

  ## Loads a key from `path`. If `public_only` is `true`, only the public key will be loaded.
  func load(path: String, public_only: bool = false) -> int: pass

  ## Loads a key from the given `string_key`. If `public_only` is `true`, only the public key will be loaded.
  func load_from_string(string_key: String, public_only: bool = false) -> int: pass

  ## Saves a key to the given `path`. If `public_only` is `true`, only the public key will be saved.
  func save(path: String, public_only: bool = false) -> int: pass

  ## Returns a string containing the key in PEM format. If `public_only` is `true`, only the public key will be included.
  func save_to_string(public_only: bool = false) -> String: pass
