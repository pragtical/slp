/// Error objects thrown in the case of a program failure.
///
/// An `Error` object represents a program failure that the programmer should have avoided.
class Error {

  /// Declared by `dart:core`. Use `Error();` on `Error`.
  Error();

  /// Safely convert a value to a String description.
  ///
  /// The conversion is guaranteed to not throw, so it won't use the object's toString method except for specific known and trusted types.
  static String safeToString(Object? object);

  /// The stack trace at the point where this error was first thrown.
  ///
  /// Classes which extend `Error` will automatically have a stack trace filled in the first time they are thrown by a `throw` expression.
  StackTrace? stackTrace;

  /// Throws `error` with associated stack trace `stackTrace`.
  ///
  /// Behaves like `throw error` would if the StackTrace.current was `stackTrace` at the time of the `throw`.
  ///
  /// Available since Dart 2.16.
  static Never throwWithStackTrace(Object error, StackTrace stackTrace);

}
