import 'dart:io';

/// Use `ProcessException` from `dart:io` as a class type.
class ProcessException implements IOException {

  /// Declared by `dart:io`. Use `ProcessException(String executable, List<String> arguments, [ String message = "", int errorCode = 0, ]);` on `ProcessException`.
  ProcessException(String executable, List<String> arguments, [ String message = "", int errorCode = 0, ]);

  /// The arguments provided for the process.
  List<String> arguments;

  /// The OS error code for the process exception, if any.
  ///
  /// The value is zero if no OS error code was available.
  int errorCode;

  /// The executable provided for the process.
  String executable;

  /// The system message for the process exception, if any.
  ///
  /// The empty string if no message was available.
  String message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
