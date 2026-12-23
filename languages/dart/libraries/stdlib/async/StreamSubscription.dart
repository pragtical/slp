import 'dart:async';

/// A subscription on events from a Stream.
///
/// When you listen on a Stream using Stream.listen, a StreamSubscription object is returned.
class StreamSubscription {

  /// Returns a future that handles the onDone and onError callbacks.
  ///
  /// This method overwrites the existing onDone and onError callbacks with new ones that complete the returned future.
  Future<E> asFuture<E>([ E? futureValue ]);

  /// Cancels this subscription.
  ///
  /// After this call, the subscription no longer receives events.
  Future<void> cancel();

  /// Whether the StreamSubscription is currently paused.
  ///
  /// If there have been more calls to pause than to resume on this stream subscription, the subscription is paused, and this getter returns `true`.
  bool isPaused;

  /// Replaces the data event handler of this subscription.
  ///
  /// The `handleData` function is called for each data event of the stream after this function is called. If `handleData` is `null`, data events are ignored.
  void onData(void handleData( T data )?);

  /// Replaces the done event handler of this subscription.
  ///
  /// The `handleDone` function is called when the stream closes. The value may be `null`, in which case no function is called.
  void onDone(void handleDone()?);

  /// Replaces the error event handler of this subscription.
  ///
  /// The `handleError` function must be able to be called with either one positional argument, or with two positional arguments where the seconds is always a StackTrace.
  void onError(Function? handleError);

  /// Requests that the stream pauses events until further notice.
  ///
  /// While paused, the subscription will not fire any events. If it receives events from its source, they will be buffered until the subscription is resumed. For non-broadcast streams, the underlying source is usually informed about the pause, so it can stop generating events until the subscription is resumed.
  void pause([ Future<void>? resumeSignal ]);

  /// Resumes after a pause.
  ///
  /// This undoes one previous call to pause. When all previously calls to pause have been matched by a calls to resume, possibly through a `resumeSignal` passed to pause, the stream subscription may emit events again.
  void resume();

}
