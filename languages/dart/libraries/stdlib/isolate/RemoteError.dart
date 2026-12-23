import 'dart:isolate';

/// Description of an error from another isolate.
///
/// This error has the same `toString()` and `stackTrace.toString()` behavior as the original error, but has no other features of the original error.
class RemoteError implements Error {

  /// Declared by `dart:isolate`. Use `RemoteError(String description, String stackDescription);` on `RemoteError`.
  RemoteError(String description, String stackDescription);

  /// The stack trace at the point where this error was first thrown.
  ///
  /// Classes which extend `Error` will automatically have a stack trace filled in the first time they are thrown by a `throw` expression.
  StackTrace stackTrace;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
