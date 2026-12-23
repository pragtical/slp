## An X509 certificate (e.g. for TLS).
class X509Certificate extends Resource:

  ## Loads a certificate from `path` ("*.crt" file).
  func load(path: String) -> int: pass

  ## Loads a certificate from the given `string`.
  func load_from_string(string: String) -> int: pass

  ## Saves a certificate to the given `path` (should be a "*.crt" file).
  func save(path: String) -> int: pass

  ## Returns a string representation of the certificate, or an empty string if the certificate is invalid.
  func save_to_string() -> String: pass
