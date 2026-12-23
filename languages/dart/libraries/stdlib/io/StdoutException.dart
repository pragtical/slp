import 'dart:io';

/// Exception thrown by some operations of Stdout
class StdoutException implements IOException {

  /// Declared by `dart:io`. Use `StdoutException(String message, [ OSError? osError ]);` on `StdoutException`.
  StdoutException(String message, [ OSError? osError ]);

  /// Message describing cause of the exception.
  String message;

  /// The underlying OS error, if available.
  OSError? osError;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
