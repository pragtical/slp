import 'dart:async';

/// An error and a stack trace.
///
/// Used when an error and stack trace need to be handled as a single value, for example when returned by Zone.errorCallback.
class AsyncError implements Error {

  /// Declared by `dart:async`. Use `AsyncError(Object error, StackTrace? stackTrace);` on `AsyncError`.
  AsyncError(Object error, StackTrace? stackTrace);

  /// A default stack trace for an error.
  ///
  /// If `error` is an Error and it has an Error.stackTrace, that stack trace is returned. If not, the StackTrace.empty default stack trace is returned.
  static StackTrace defaultStackTrace(Object error);

  /// Declared by `dart:async`. Use `Object error;` on `AsyncError`.
  Object error;

  /// The stack trace at the point where this error was first thrown.
  ///
  /// Classes which extend `Error` will automatically have a stack trace filled in the first time they are thrown by a `throw` expression.
  StackTrace stackTrace;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
