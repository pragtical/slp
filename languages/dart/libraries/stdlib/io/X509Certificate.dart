import 'dart:io';

/// X509Certificate represents an SSL certificate, with accessors to get the fields of the certificate.
class X509Certificate {

  /// The DER encoded bytes of the certificate.
  Uint8List der;

  /// Declared by `dart:io`. Use `DateTime endValidity;` on `X509Certificate`.
  DateTime endValidity;

  /// Declared by `dart:io`. Use `String issuer;` on `X509Certificate`.
  String issuer;

  /// The PEM encoded String of the certificate.
  String pem;

  /// The SHA1 hash of the certificate.
  Uint8List sha1;

  /// Declared by `dart:io`. Use `DateTime startValidity;` on `X509Certificate`.
  DateTime startValidity;

  /// Declared by `dart:io`. Use `String subject;` on `X509Certificate`.
  String subject;

}
