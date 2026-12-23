import 'dart:io';

/// An exception that happens in the handshake phase of establishing a secure network connection, when looking up or verifying a certificate.
class CertificateException extends TlsException {

  /// Declared by `dart:io`. Use `CertificateException([ String message = "", OSError? osError ]);` on `CertificateException`.
  CertificateException([ String message = "", OSError? osError ]);

}
