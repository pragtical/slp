import 'dart:io';

/// The object containing the certificates to trust when making a secure client connection, and the certificate chain and private key to serve from a secure server.
///
/// The SecureSocket and SecureServerSocket classes take a SecurityContext as an argument to their connect and bind methods.
class SecurityContext {

  /// Creates a new SecurityContext.
  ///
  /// By default, the created SecurityContext contains no keys or certificates. These can be added by calling the methods of this class.
  SecurityContext({ bool withTrustedRoots = false, });

  /// If `true`, the SecurityContext will allow TLS renegotiation. Renegotiation is only supported as a client and the HelloRequest must be received at a quiet point in the application protocol. This is sufficient to support the legacy use case of requesting a new client certificate between an HTTP request and response in (unpipelined) HTTP/1.1. NOTE: Renegotiation is an extremely problematic protocol feature and should only be used to communicate with legacy servers in environments where it is known to be safe.
  bool allowLegacyUnsafeRenegotiation;

  /// Whether the platform supports ALPN. This always returns true and will be removed in a future release.
  bool alpnSupported;

  /// The default security context used by most operation requiring one.
  ///
  /// Secure networking classes with an optional `context` parameter use the defaultContext object if the parameter is omitted. This object can also be accessed, and modified, directly. Each isolate has a different defaultContext object. The defaultContext object uses a list of well-known trusted certificate authorities as its trusted roots. On Linux and Windows, this list is taken from Mozilla, who maintains it as part of Firefox. On, MacOS, iOS, and Android, this list comes from the trusted certificates stores built into the platforms.
  SecurityContext defaultContext;

  /// The minimum TLS version to use when establishing a secure connection.
  ///
  /// If the peer does not support `minimumTlsProtocolVersion` or later then SecureSocket.connect will throw a TlsException.
  TlsProtocolVersion minimumTlsProtocolVersion;

  /// Sets the list of application-level protocols supported by a client connection or server connection. The ALPN (application level protocol negotiation) extension to TLS allows a client to send a list of protocols in the TLS client hello message, and the server to pick one and send the selected one back in its server hello message.
  ///
  /// Separate lists of protocols can be sent for client connections and for server connections, using the same SecurityContext. The `isServer` boolean argument specifies whether to set the list for server connections or client connections.
  void setAlpnProtocols(List<String> protocols, bool isServer);

  /// Sets the list of authority names that a SecureServerSocket will advertise as accepted when requesting a client certificate from a connecting client.
  ///
  /// The `file` is a PEM or PKCS12 file containing the accepted signing authority certificates - the authority names are extracted from the certificates. For PKCS12 files, `password` is the password for the file. For PEM files, `password` is ignored. Assuming it is well-formatted, all other contents of `file` are ignored.
  void setClientAuthorities(String file, { String? password, });

  /// Sets the list of authority names that a SecureServerSocket will advertise as accepted, when requesting a client certificate from a connecting client.
  ///
  /// Like setClientAuthorities but takes the contents of the file.
  void setClientAuthoritiesBytes(List<int> authCertBytes, { String? password, });

  /// Add a certificate to the set of trusted X509 certificates used by SecureSocket client connections.
  ///
  /// `file` is the path to a PEM or PKCS12 file containing X509 certificates, usually root certificates from certificate authorities. For PKCS12 files, `password` is the password for the file. For PEM files, `password` is ignored. Assuming it is well-formatted, all other contents of `file` are ignored.
  void setTrustedCertificates(String file, { String? password, });

  /// Add a certificate to the set of trusted X509 certificates used by SecureSocket client connections.
  ///
  /// Like setTrustedCertificates but takes the contents of the file.
  void setTrustedCertificatesBytes(List<int> certBytes, { String? password, });

  /// Sets the chain of X509 certificates served by SecureServerSocket when making secure connections, including the server certificate.
  ///
  /// `file` is a PEM or PKCS12 file containing X509 certificates, starting with the root authority and intermediate authorities forming the signed chain to the server certificate, and ending with the server certificate. The private key for the server certificate is set by usePrivateKey. For PKCS12 files, `password` is the password for the file. For PEM files, `password` is ignored. Assuming it is well-formatted, all other contents of `file` are ignored.
  void useCertificateChain(String file, { String? password, });

  /// Sets the chain of X509 certificates served by SecureServerSocket when making secure connections, including the server certificate.
  ///
  /// Like useCertificateChain but takes the contents of the file.
  void useCertificateChainBytes(List<int> chainBytes, { String? password, });

  /// Sets the private key for a server certificate or client certificate.
  ///
  /// A secure connection using this SecurityContext will use this key with the server or client certificate to sign and decrypt messages. `file` is the path to a PEM or PKCS12 file containing an encrypted private key, encrypted with `password`. Assuming it is well-formatted, all other contents of `file` are ignored. An unencrypted file can be used, but this is not usual.
  void usePrivateKey(String file, { String? password, });

  /// Sets the private key for a server certificate or client certificate.
  ///
  /// Like usePrivateKey, but takes the contents of the file as a list of bytes.
  void usePrivateKeyBytes(List<int> keyBytes, { String? password, });

}
