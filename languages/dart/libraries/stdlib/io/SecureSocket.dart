import 'dart:io';

/// A TCP socket using TLS and SSL.
///
/// See Socket for more information.
class SecureSocket implements Socket {

  /// Constructs a new secure client socket and connects it to the given `host` on port `port`.
  ///
  /// The returned Future will complete with a SecureSocket that is connected and ready for subscription.
  static Future<SecureSocket> connect(dynamic host, int port, { SecurityContext? context, bool onBadCertificate( X509Certificate certificate )?, void keyLog( String )?, List<String>? supportedProtocols, Duration? timeout, });

  /// The peer certificate for a connected SecureSocket.
  ///
  /// If this SecureSocket is the server end of a secure socket connection, peerCertificate will return the client certificate, or `null` if no client certificate was received. If this socket is the client end, peerCertificate will return the server's certificate.
  X509Certificate? peerCertificate;

  /// Does nothing.
  ///
  /// The original intent was to allow TLS renegotiation of existing secure connections.
  void renegotiate({ bool useSessionCache = true, bool requestClientCertificate = false, bool requireClientCertificate = false, });

  /// Initiates TLS on an existing connection.
  ///
  /// Takes an already connected `socket` and starts client side TLS handshake to make the communication secure. When the returned future completes the SecureSocket has completed the TLS handshake. Using this function requires that the other end of the connection is prepared for TLS handshake.
  static Future<SecureSocket> secure(Socket socket, { dynamic host, SecurityContext? context, bool onBadCertificate( X509Certificate certificate )?, void keyLog( String )?, List<String>? supportedProtocols, });

  /// Initiates TLS on an existing server connection.
  ///
  /// Takes an already connected `socket` and starts server side TLS handshake to make the communication secure. When the returned future completes the SecureSocket has completed the TLS handshake. Using this function requires that the other end of the connection is going to start the TLS handshake.
  static Future<SecureSocket> secureServer(Socket socket, SecurityContext? context, { List<int>? bufferedData, bool requestClientCertificate = false, bool requireClientCertificate = false, List<String>? supportedProtocols, });

  /// The protocol which was selected during ALPN protocol negotiation.
  ///
  /// Returns `null` if one of the peers does not have support for ALPN, did not specify a list of supported ALPN protocols or there was no common protocol between client and server.
  String? selectedProtocol;

  /// Like connect, but returns a Future that completes with a ConnectionTask that can be cancelled if the SecureSocket is no longer needed.
  static Future<ConnectionTask<SecureSocket>> startConnect(dynamic host, int port, { SecurityContext? context, bool onBadCertificate( X509Certificate certificate )?, void keyLog( String )?, List<String>? supportedProtocols, });

}
