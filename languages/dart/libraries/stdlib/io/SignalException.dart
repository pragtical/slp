import 'dart:io';

/// Use `SignalException` from `dart:io` as a class type.
class SignalException implements IOException {

  /// Declared by `dart:io`. Use `SignalException(String message, [ dynamic osError ]);` on `SignalException`.
  SignalException(String message, [ dynamic osError ]);

  /// Declared by `dart:io`. Use `String message;` on `SignalException`.
  String message;

  /// Declared by `dart:io`. Use `dynamic osError;` on `SignalException`.
  dynamic osError;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
