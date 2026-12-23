import 'dart:io';

/// An exception that happens in the handshake phase of establishing a secure network connection.
class HandshakeException extends TlsException {

  /// Declared by `dart:io`. Use `HandshakeException([ String message = "", OSError? osError ]);` on `HandshakeException`.
  HandshakeException([ String message = "", OSError? osError ]);

}
