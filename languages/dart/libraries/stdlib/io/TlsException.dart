import 'dart:io';

/// A secure networking exception caused by a failure in the TLS/SSL protocol.
class TlsException implements IOException {

  /// Declared by `dart:io`. Use `TlsException([ String message = "", OSError? osError ]);` on `TlsException`.
  TlsException([ String message = "", OSError? osError ]);

  /// Declared by `dart:io`. Use `String message;` on `TlsException`.
  String message;

  /// Declared by `dart:io`. Use `OSError? osError;` on `TlsException`.
  OSError? osError;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:io`. Use `String type;` on `TlsException`.
  String type;

}
