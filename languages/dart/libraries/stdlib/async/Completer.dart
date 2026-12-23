import 'dart:async';

/// A way to produce Future objects and to complete them later with a value or error.
///
/// Most of the time, the simplest way to create a future is to just use one of the Future constructors to capture the result of a single asynchronous computation:
class Completer {

  /// Creates a new completer.
  ///
  /// The general workflow for creating a new future is to 1) create a new completer, 2) hand out its future, and, at a later point, 3) invoke either complete or completeError.
  Completer();

  /// Completes the future synchronously.
  ///
  /// This constructor should be avoided unless the completion of the future is known to be the final result of another asynchronous operation. If in doubt use the default Completer constructor.
  Completer.sync();

  /// Completes future with the supplied values.
  ///
  /// The value must be either a value of type `T` or a future of type `Future<T>`. If the value is omitted or `null`, and `T` is not nullable, the call to `complete` throws.
  void complete([ FutureOr<T>? value ]);

  /// Complete future with an error.
  ///
  /// Calling complete or completeError must be done at most once.
  void completeError(Object error, [ StackTrace? stackTrace ]);

  /// The future that is completed by this completer.
  ///
  /// The future that is completed when complete or completeError is called.
  Future<T> future;

  /// Whether the future has been completed.
  ///
  /// Reflects whether complete or completeError has been called. A `true` value doesn't necessarily mean that listeners of this future have been invoked yet, either because the completer usually waits until a later microtask to propagate the result, or because complete was called with a future that hasn't completed yet.
  bool isCompleted;

}
