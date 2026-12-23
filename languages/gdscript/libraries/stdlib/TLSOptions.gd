## TLS configuration for clients and servers.
class TLSOptions extends RefCounted:

  ## Creates a TLS client configuration which validates certificates and their common names (fully qualified domain names).
  static func client(trusted_chain: X509Certificate = null, common_name_override: String = "") -> TLSOptions: pass

  ## Creates an unsafe TLS client configuration where certificate validation is optional. You can optionally provide a valid `trusted_chain`, but the common name of the certificates will never be checked. Using this configuration for purposes other than testing is not recommended.
  static func client_unsafe(trusted_chain: X509Certificate = null) -> TLSOptions: pass

  ## Returns the common name (domain name) override specified when creating with `TLSOptions.client`.
  func get_common_name_override() -> String: pass

  ## Returns the `X509Certificate` specified when creating with `TLSOptions.server`.
  func get_own_certificate() -> X509Certificate: pass

  ## Returns the `CryptoKey` specified when creating with `TLSOptions.server`.
  func get_private_key() -> CryptoKey: pass

  ## Returns the CA `X509Certificate` chain specified when creating with `TLSOptions.client` or `TLSOptions.client_unsafe`.
  func get_trusted_ca_chain() -> X509Certificate: pass

  ## Returns `true` if created with `TLSOptions.server`, `false` otherwise.
  func is_server() -> bool: pass

  ## Returns `true` if created with `TLSOptions.client_unsafe`, `false` otherwise.
  func is_unsafe_client() -> bool: pass

  ## Creates a TLS server configuration using the provided `key` and `certificate`.
  static func server(key: CryptoKey, certificate: X509Certificate) -> TLSOptions: pass
