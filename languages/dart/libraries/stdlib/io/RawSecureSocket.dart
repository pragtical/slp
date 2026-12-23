import 'dart:io';

/// `RawSecureSocket` provides a secure (SSL or TLS) network connection.
///
/// Client connections to a server are provided by calling RawSecureSocket.connect. A secure server, created with RawSecureServerSocket, also returns `RawSecureSocket` objects representing the server end of a secure connection. The certificate provided by the server is checked using the trusted certificates set in the SecurityContext object. The default SecurityContext object contains a built-in set of trusted root certificates for well-known certificate authorities.
class RawSecureSocket implements RawSocket {

  /// Constructs a new secure client socket and connect it to the given host on the given port.
  ///
  /// The returned Future is completed with the RawSecureSocket when it is connected and ready for subscription.
  static Future<RawSecureSocket> connect(dynamic host, int port, { SecurityContext? context, bool onBadCertificate( X509Certificate certificate )?, void keyLog( String )?, List<String>? supportedProtocols, Duration? timeout, });

  /// Get the peer certificate for a connected RawSecureSocket. If this RawSecureSocket is the server end of a secure socket connection, peerCertificate will return the client certificate, or null, if no client certificate was received. If it is the client end, peerCertificate will return the server's certificate.
  X509Certificate? peerCertificate;

  /// Does nothing.
  ///
  /// The original intent was to allow TLS renegotiation of existing secure connections.
  void renegotiate({ bool useSessionCache = true, bool requestClientCertificate = false, bool requireClientCertificate = false, });

  /// Initiates TLS on an existing connection.
  ///
  /// Takes an already connected `socket` and starts client side TLS handshake to make the communication secure. When the returned future completes the RawSecureSocket has completed the TLS handshake. Using this function requires that the other end of the connection is prepared for TLS handshake.
  static Future<RawSecureSocket> secure(RawSocket socket, { StreamSubscription<RawSocketEvent>? subscription, dynamic host, SecurityContext? context, bool onBadCertificate( X509Certificate certificate )?, void keyLog( String )?, List<String>? supportedProtocols, });

  /// Initiates TLS on an existing server connection.
  ///
  /// Takes an already connected `socket` and starts server side TLS handshake to make the communication secure. When the returned future completes the RawSecureSocket has completed the TLS handshake. Using this function requires that the other end of the connection is going to start the TLS handshake.
  static Future<RawSecureSocket> secureServer(RawSocket socket, SecurityContext? context, { StreamSubscription<RawSocketEvent>? subscription, List<int>? bufferedData, bool requestClientCertificate = false, bool requireClientCertificate = false, List<String>? supportedProtocols, });

  /// The protocol which was selected during protocol negotiation.
  ///
  /// Returns null if one of the peers does not have support for ALPN, did not specify a list of supported ALPN protocols or there was no common protocol between client and server.
  String? selectedProtocol;

  /// Like connect, but returns a Future that completes with a ConnectionTask that can be cancelled if the RawSecureSocket is no longer needed.
  static Future<ConnectionTask<RawSecureSocket>> startConnect(dynamic host, int port, { SecurityContext? context, bool onBadCertificate( X509Certificate certificate )?, void keyLog( String )?, List<String>? supportedProtocols, });

}
