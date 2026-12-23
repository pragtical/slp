import 'dart:async';

/// Convenience methods on futures.
///
/// Adds functionality to futures which makes it easier to write well-typed asynchronous code.
extension FutureExtensions {

  /// Completely ignores this future and its result.
  ///
  /// Not all futures are important, not even if they contain errors, for example if a request was made, but the response is no longer needed. Simply ignoring a future can result in uncaught asynchronous errors. This method instead handles (and ignores) any values or errors coming from this future, making it safe to otherwise ignore the future.
  ///
  /// Available since Dart 2.14.
  void ignore();

  /// Handles errors on this future.
  ///
  /// Catches errors of type `E` that this future complete with. If `test` is supplied, only catches errors of type `E` where `test` returns `true`. If `E` is Object, then all errors are potentially caught, depending only on a supplied `test`.
  Future<T> onError<E extends Object>(FutureOr<T> handleError( E error, StackTrace stackTrace ), { bool test( E error )?, });

}
