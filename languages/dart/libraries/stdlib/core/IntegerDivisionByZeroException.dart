/// Use `IntegerDivisionByZeroException` from `dart:core` as a class type.
class IntegerDivisionByZeroException implements Exception, UnsupportedError {

  /// Declared by `dart:core`. Use `IntegerDivisionByZeroException();` on `IntegerDivisionByZeroException`.
  IntegerDivisionByZeroException();

  /// Declared by `dart:core`. Use `String? message;` on `IntegerDivisionByZeroException`.
  String? message;

  /// The stack trace at the point where this error was first thrown.
  ///
  /// Classes which extend `Error` will automatically have a stack trace filled in the first time they are thrown by a `throw` expression.
  StackTrace? stackTrace;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
