import 'dart:async';

/// A source of asynchronous data events.
///
/// A Stream provides a way to receive a sequence of events. Each event is either a data event, also called an element of the stream, or an error event, which is a notification that something has failed. When a stream has emitted all its events, a single "done" event notifies the listener that the end has been reached.
///
/// Available since Dart 3.2.
class Stream {

  /// Creates an empty broadcast stream.
  ///
  /// This is a stream which does nothing except sending a done event when it's listened to.
  ///
  /// Available since Dart 3.2.
  Stream.empty({ @Since.new("3.2") bool broadcast, });

  /// Creates a stream which emits a single error event before completing.
  ///
  /// This stream emits a single error event of `error` and `stackTrace` and then completes with a done event.
  Stream.error(Object error, [ StackTrace? stackTrace ]);

  /// Creates a stream where all events of an existing stream are piped through a sink-transformation.
  ///
  /// The given `mapSink` closure is invoked when the returned stream is listened to. All events from the `source` are added into the event sink that is returned from the invocation. The transformation puts all transformed events into the sink the `mapSink` closure received during its invocation. Conceptually the `mapSink` creates a transformation pipe with the input sink being the returned EventSink and the output sink being the sink it received.
  Stream.eventTransformed(Stream source, EventSink mapSink( EventSink<T> sink ));

  /// Creates a new single-subscription stream from the future.
  ///
  /// When the future completes, the stream will fire one event, either data or error, and then close with a done-event.
  Stream.fromFuture(Future<T> future);

  /// Create a single-subscription stream from a group of futures.
  ///
  /// The stream reports the results of the futures on the stream in the order in which the futures complete. Each future provides either a data event or an error event, depending on how the future completes.
  Stream.fromFutures(Iterable<Future<T>> futures);

  /// Creates a stream that gets its data from `elements`.
  ///
  /// The iterable is iterated when the stream receives a listener, and stops iterating if the listener cancels the subscription, or if the Iterator.moveNext method returns `false` or throws. Iteration is suspended while the stream subscription is paused.
  Stream.fromIterable(Iterable<T> elements);

  /// Creates a multi-subscription stream.
  ///
  /// Each time the created stream is listened to, the `onListen` callback is invoked with a new MultiStreamController, which forwards events to the StreamSubscription returned by that listen call.
  Stream.multi(void onListen( MultiStreamController<T> ), { bool isBroadcast = false, });

  /// Declared by `dart:async`. Use `Stream();` on `Stream`.
  Stream();

  /// Creates a stream that repeatedly emits events at `period` intervals.
  ///
  /// The event values are computed by invoking `computation`. The argument to this callback is an integer that starts with 0 and is incremented for every event.
  Stream.periodic(Duration period, [ T computation( int computationCount )? ]);

  /// Creates a stream which emits a single data event before closing.
  ///
  /// This stream emits a single data event of `value` and then closes with a done event.
  Stream.value(T value);

  /// Checks whether `test` accepts any element provided by this stream.
  ///
  /// Calls `test` on each element of this stream. If the call returns `true`, the returned future is completed with `true` and processing stops.
  Future<bool> any(bool test( T element ));

  /// Returns a multi-subscription stream that produces the same events as this.
  ///
  /// The returned stream will subscribe to this stream when its first subscriber is added, and will stay subscribed until this stream ends, or a callback cancels the subscription.
  Stream<T> asBroadcastStream({ void onListen( StreamSubscription<T> subscription )?, void onCancel( StreamSubscription<T> subscription )?, });

  /// Transforms each element into a sequence of asynchronous events.
  ///
  /// Returns a new stream and for each event of this stream, do the following:
  Stream<E> asyncExpand<E>(Stream<E>? convert( T event ));

  /// Creates a new stream with each data event of this stream asynchronously mapped to a new event.
  ///
  /// This acts like map, in that `convert` function is called once per data event, but here `convert` may be asynchronous and return a Future. If that happens, this stream waits for that future to complete before continuing with further events.
  Stream<E> asyncMap<E>(FutureOr<E> convert( T event ));

  /// Adapt this stream to be a `Stream<R>`.
  ///
  /// This stream is wrapped as a `Stream<R>` which checks at run-time that each data event emitted by this stream is also an instance of `R`.
  Stream<R> cast<R>();

  /// Adapts `source` to be a `Stream<T>`.
  ///
  /// This allows `source` to be used at the new type, but at run-time it must satisfy the requirements of both the new type and its original type.
  static Stream<T> castFrom<S, T>(Stream<S> source);

  /// Returns whether `needle` occurs in the elements provided by this stream.
  ///
  /// Compares each element of this stream to `needle` using Object.==. If an equal element is found, the returned future is completed with `true`. If this stream ends without finding a match, the future is completed with `false`.
  Future<bool> contains(Object? needle);

  /// Skips data events if they are equal to the previous data event.
  ///
  /// The returned stream provides the same events as this stream, except that it never provides two consecutive data events that are equal. That is, errors are passed through to the returned stream, and data events are passed through if they are distinct from the most recently emitted data event.
  Stream<T> distinct([ bool equals( T previous, T next )? ]);

  /// Discards all data on this stream, but signals when it is done or an error occurred.
  ///
  /// When subscribing using drain, cancelOnError will be true. This means that the future will complete with the first error on this stream and then cancel the subscription.
  Future<E> drain<E>([ E? futureValue ]);

  /// Returns the value of the `index`th data event of this stream.
  ///
  /// Stops listening to this stream after the `index`th data event has been received.
  Future<T> elementAt(int index);

  /// Checks whether `test` accepts all elements provided by this stream.
  ///
  /// Calls `test` on each element of this stream. If the call returns `false`, the returned future is completed with `false` and processing stops.
  Future<bool> every(bool test( T element ));

  /// Transforms each element of this stream into a sequence of elements.
  ///
  /// Returns a new stream where each element of this stream is replaced by zero or more data events. The event values are provided as an Iterable by a call to `convert` with the element as argument, and the elements of that iterable is emitted in iteration order. If calling `convert` throws, or if the iteration of the returned values throws, the error is emitted on the returned stream and iteration ends for that element of this stream.
  Stream<S> expand<S>(Iterable<S> convert( T element ));

  /// The first element of this stream.
  ///
  /// Stops listening to this stream after the first element has been received.
  Future<T> first;

  /// Finds the first element of this stream matching `test`.
  ///
  /// Returns a future that is completed with the first element of this stream for which `test` returns `true`.
  Future<T> firstWhere(bool test( T element ), { T orElse()?, });

  /// Combines a sequence of values by repeatedly applying `combine`.
  ///
  /// Similar to Iterable.fold, this function maintains a value, starting with `initialValue` and updated for each element of this stream. For each element, the value is updated to the result of calling `combine` with the previous value and the element.
  Future<S> fold<S>(S initialValue, S combine( S previous, T element ));

  /// Executes `action` on each element of this stream.
  ///
  /// Completes the returned Future when all elements of this stream have been processed.
  Future<void> forEach(void action( T element ));

  /// Creates a wrapper Stream that intercepts some errors from this stream.
  ///
  /// If this stream sends an error that matches `test`, then it is intercepted by the `onError` function.
  Stream<T> handleError(Function onError, { bool test( dynamic error )?, });

  /// Whether this stream is a broadcast stream.
  bool isBroadcast;

  /// Whether this stream contains any elements.
  ///
  /// Waits for the first element of this stream, then completes the returned future with `false`. If this stream ends without emitting any elements, the returned future is completed with `true`.
  Future<bool> isEmpty;

  /// Combines the string representation of elements into a single string.
  ///
  /// Each element is converted to a string using its Object.toString method. If `separator` is provided, it is inserted between element string representations.
  Future<String> join([ String separator = "" ]);

  /// The last element of this stream.
  ///
  /// If this stream emits an error event, the returned future is completed with that error and processing stops.
  Future<T> last;

  /// Finds the last element in this stream matching `test`.
  ///
  /// Returns a future that is completed with the last element of this stream for which `test` returns `true`.
  Future<T> lastWhere(bool test( T element ), { T orElse()?, });

  /// The number of elements in this stream.
  ///
  /// Waits for all elements of this stream. When this stream ends, the returned future is completed with the number of elements.
  Future<int> length;

  /// Adds a subscription to this stream.
  ///
  /// Returns a StreamSubscription which handles events from this stream using the provided `onData`, `onError` and `onDone` handlers. The handlers can be changed on the subscription, but they start out as the provided functions.
  StreamSubscription<T> listen(void onData( T event )?, { Function? onError, void onDone()?, bool? cancelOnError, });

  /// Transforms each element of this stream into a new stream event.
  ///
  /// Creates a new stream that converts each element of this stream to a new value using the `convert` function, and emits the result.
  Stream<S> map<S>(S convert( T event ));

  /// Pipes the events of this stream into `streamConsumer`.
  ///
  /// All events of this stream are added to `streamConsumer` using StreamConsumer.addStream. The `streamConsumer` is closed when this stream has been successfully added to it - when the future returned by `addStream` completes without an error.
  Future pipe(StreamConsumer<T> streamConsumer);

  /// Combines a sequence of values by repeatedly applying `combine`.
  ///
  /// Similar to Iterable.reduce, this function maintains a value, starting with the first element of this stream and updated for each further element of this stream. For each element after the first, the value is updated to the result of calling `combine` with the previous value and the element.
  Future<T> reduce(T combine( T previous, T element ));

  /// The single element of this stream.
  ///
  /// If this stream emits an error event, the returned future is completed with that error and processing stops.
  Future<T> single;

  /// Finds the single element in this stream matching `test`.
  ///
  /// Returns a future that is completed with the single element of this stream for which `test` returns `true`.
  Future<T> singleWhere(bool test( T element ), { T orElse()?, });

  /// Skips the first `count` data events from this stream.
  ///
  /// Returns a stream that emits the same events as this stream would if listened to at the same time, except that the first `count` data events are not emitted. The returned stream is done when this stream is.
  Stream<T> skip(int count);

  /// Skip data events from this stream while they are matched by `test`.
  ///
  /// Returns a stream that emits the same events as this stream, except that data events are not emitted until a data event fails `test`. The test fails when called with a data event if it returns a non-`true` value or if the call to `test` throws. If the call throws, the error is emitted as an error event on the returned stream instead of the data event, otherwise the event that made `test` return non-true is emitted as the first data event.
  Stream<T> skipWhile(bool test( T element ));

  /// Provides at most the first `count` data events of this stream.
  ///
  /// Returns a stream that emits the same events that this stream would if listened to at the same time, until either this stream ends or it has emitted `count` data events, at which point the returned stream is done.
  Stream<T> take(int count);

  /// Forwards data events while `test` is successful.
  ///
  /// Returns a stream that provides the same events as this stream until `test` fails for a data event. The returned stream is done when either this stream is done, or when this stream first emits a data event that fails `test`.
  Stream<T> takeWhile(bool test( T element ));

  /// Creates a new stream with the same events as this stream.
  ///
  /// When someone is listening on the returned stream and more than `timeLimit` passes without any event being emitted by this stream, the `onTimeout` function is called, which can then emit further events on the returned stream.
  Stream<T> timeout(Duration timeLimit, { void onTimeout( EventSink<T> sink )?, });

  /// Collects all elements of this stream in a List.
  ///
  /// Creates a `List<T>` and adds all elements of this stream to the list in the order they arrive. When this stream ends, the returned future is completed with that list.
  Future<List<T>> toList();

  /// Collects the data of this stream in a Set.
  ///
  /// Creates a `Set<T>` and adds all elements of this stream to the set. in the order they arrive. When this stream ends, the returned future is completed with that set.
  Future<Set<T>> toSet();

  /// Applies `streamTransformer` to this stream.
  ///
  /// Returns the transformed stream, that is, the result of `streamTransformer.bind(this)`. This method simply allows writing the call to `streamTransformer.bind` in a chained fashion, like
  Stream<S> transform<S>(StreamTransformer<T, S> streamTransformer);

  /// Creates a new stream from this stream that discards some elements.
  ///
  /// The new stream sends the same error and done events as this stream, but it only sends the data events that satisfy the `test`.
  Stream<T> where(bool test( T element ));

}
