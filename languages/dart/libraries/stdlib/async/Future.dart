import 'dart:async';

/// The result of an asynchronous computation.
///
/// An asynchronous computation cannot provide a result immediately when it is started, unlike a synchronous computation which does compute a result immediately by either returning a value or by throwing. An asynchronous computation may need to wait for something external to the program (reading a file, querying a database, fetching a web page) which takes time. Instead of blocking all computation until the result is available, the asynchronous computation immediately returns a `Future` which will eventually "complete" with the result.
class Future {

  /// Creates a future that runs its computation after a delay.
  ///
  /// The `computation` will be executed after the given `duration` has passed, and the future is completed with the result of the computation.
  Future.delayed(Duration duration, [ FutureOr<T> computation()? ]);

  /// Creates a future that completes with an error.
  ///
  /// The created future will be completed with an error in a future microtask. This allows enough time for someone to add an error handler on the future. If an error handler isn't added before the future completes, the error will be considered unhandled.
  Future.error(Object error, [ StackTrace? stackTrace ]);

  /// Creates a future containing the result of calling `computation` asynchronously with scheduleMicrotask.
  ///
  /// If executing `computation` throws, the returned future is completed with the thrown error.
  Future.microtask(FutureOr<T> computation());

  /// Creates a future containing the result of calling `computation` asynchronously with Timer.run.
  ///
  /// If the result of executing `computation` throws, the returned future is completed with the error.
  Future(FutureOr<T> computation());

  /// The result of calling `computation` as a future.
  ///
  /// Mainly used when working with functions returning a `FutureOr<T>`, or non-async functions in a non-`async` asynchronous function, where you want to capture any error in a future.
  Future.sync(FutureOr<T> computation());

  /// Creates a future completed with `value`.
  ///
  /// The future is guaranteed to not have an error.
  ///
  /// Available since Dart 3.10.
  Future.syncValue(T value);

  /// Creates a future completed with `value`.
  ///
  /// If `value` is a future, the created future waits for the `value` future to complete, and then completes with the same result. Since a `value` future can complete with an error, so can the future created by Future.value, even if the name suggests otherwise.
  Future.value([ FutureOr<T>? value ]);

  /// Returns the result of the first future in `futures` to complete.
  ///
  /// The returned future is completed with the result of the first future in `futures` to report that it is complete, whether it's with a value or an error. The results of all the other futures are discarded.
  static Future<T> any<T>(Iterable<Future<T>> futures);

  /// Creates a Stream containing the result of this future.
  ///
  /// The stream will produce single data or error event containing the completion result of this future, and then it will close with a done event.
  Stream<T> asStream();

  /// Handles errors emitted by this Future.
  ///
  /// This is the asynchronous equivalent of a "catch" block.
  Future<T> catchError(Function onError, { bool test( Object error )?, });

  /// Performs an operation repeatedly until it returns `false`.
  ///
  /// The operation, `action`, may be either synchronous or asynchronous.
  static Future<void> doWhile(FutureOr<bool> action());

  /// Performs an action for each element of the iterable, in turn.
  ///
  /// The `action` may be either synchronous or asynchronous.
  static Future<void> forEach<T>(Iterable<T> elements, FutureOr action( T element ));

  /// Creates a Future that completes with no result after `duration`.
  ///
  /// Like Future.delayed, but does not perform any action, and cannot complete with an error.
  ///
  /// Available since Dart 3.13.
  static Future<void> pause([ Duration duration = Duration.zero ]);

  /// Register callbacks to be called when this future completes.
  ///
  /// When this future completes with a value, the `onValue` callback will be called with that value. If this future is already completed, the callback will not be called immediately, but will be scheduled in a later microtask.
  Future<R> then<R>(FutureOr<R> onValue( T value ), { Function? onError, });

  /// Stop waiting for this future after `timeLimit` has passed.
  ///
  /// Creates a new timeout future that completes with the same result as this future, the source future, if the source future completes in time.
  Future<T> timeout(Duration timeLimit, { FutureOr<T> onTimeout()?, });

  /// Waits for multiple futures to complete and collects their results.
  ///
  /// Returns a future which will complete once all the provided futures have completed, either with their results, or with an error if any of the provided futures fail.
  static Future<List<T>> wait<T>(Iterable<Future<T>> futures, { bool eagerError = false, void cleanUp( T successValue )?, });

  /// Registers a function to be called when this future completes.
  ///
  /// The `action` function is called when this future completes, whether it does so with a value or with an error.
  Future<T> whenComplete(FutureOr<void> action());

}
