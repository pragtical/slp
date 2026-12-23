import 'dart:async';

/// Stream wrapper that only exposes the Stream interface.
class StreamView extends Stream {

  /// Declared by `dart:async`. Use `StreamView(Stream<T> stream);` on `StreamView`.
  StreamView(Stream<T> stream);

  /// Returns a multi-subscription stream that produces the same events as this.
  ///
  /// The returned stream will subscribe to this stream when its first subscriber is added, and will stay subscribed until this stream ends, or a callback cancels the subscription.
  Stream<T> asBroadcastStream({ void onListen( StreamSubscription<T> subscription )?, void onCancel( StreamSubscription<T> subscription )?, });

  /// Whether this stream is a broadcast stream.
  bool isBroadcast;

  /// Adds a subscription to this stream.
  ///
  /// Returns a StreamSubscription which handles events from this stream using the provided `onData`, `onError` and `onDone` handlers. The handlers can be changed on the subscription, but they start out as the provided functions.
  StreamSubscription<T> listen(void onData( T value )?, { Function? onError, void onDone()?, bool? cancelOnError, });

}
