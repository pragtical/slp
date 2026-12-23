import 'dart:async';

/// Error thrown when waiting for multiple futures, when some have errors.
///
/// The `V` and `E` types will have the same basic shape as the original collection of futures that was waited on.
///
/// Available since Dart 3.0.
class ParallelWaitError extends Error {

  /// Creates error with the provided `values` and `errors`.
  ///
  /// If `defaultError` is provided, its AsyncError.error is used in the toString of this parallel error, and its AsyncError.stackTrace is returned by stackTrace.
  ///
  /// Available since Dart 3.4.
  ParallelWaitError(V values, E errors, { @Since.new("3.4") int? errorCount, @Since.new("3.4") AsyncError? defaultError, });

  /// Errors of failing futures.
  ///
  /// Has the same shape as the original collection of futures, with errors, typically AsyncError, for each failing future and `null` values for each successful future.
  E errors;

  /// The stack trace at the point where this error was first thrown.
  ///
  /// Classes which extend `Error` will automatically have a stack trace filled in the first time they are thrown by a `throw` expression.
  StackTrace? stackTrace;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Values of successful futures.
  ///
  /// Has the same shape as the original collection of futures, with values for each successful future and `null` values for each failing future.
  V values;

}
