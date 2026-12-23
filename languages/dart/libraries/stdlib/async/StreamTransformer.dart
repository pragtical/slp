import 'dart:async';

/// Transforms a Stream.
///
/// When a stream's Stream.transform method is invoked with a StreamTransformer, the stream calls the bind method on the provided transformer. The resulting stream is then returned from the Stream.transform method.
class StreamTransformer {

  /// Creates a StreamTransformer based on a `bind` callback.
  ///
  /// The returned stream transformer uses the `bind` argument to implement the StreamTransformer.bind API and can be used when the transformation is available as a stream-to-stream function.
  StreamTransformer.fromBind(Stream<T> bind( Stream<S> ));

  /// Creates a StreamTransformer that delegates events to the given functions.
  ///
  /// Example use of a duplicating transformer:
  StreamTransformer.fromHandlers({ void handleData( S data, EventSink<T> sink )?, void handleError( Object error, StackTrace stackTrace, EventSink<T> sink )?, void handleDone( EventSink<T> sink )?, });

  /// Creates a StreamTransformer based on the given `onListen` callback.
  ///
  /// The returned stream transformer uses the provided `onListen` callback when a transformed stream is listened to. At that time, the callback receives the input stream (the one passed to bind) and a boolean flag `cancelOnError` to create a StreamSubscription.
  StreamTransformer(StreamSubscription<T> onListen( Stream<S> stream, bool cancelOnError ));

  /// Transforms the provided `stream`.
  ///
  /// Returns a new stream with events that are computed from events of the provided `stream`.
  Stream<T> bind(Stream<S> stream);

  /// Provides a `StreamTransformer<RS, RT>` view of this stream transformer.
  ///
  /// The resulting transformer will check at run-time that all data events of the stream it transforms are actually instances of `S`, and it will check that all data events produced by this transformer are actually instances of `RT`.
  StreamTransformer<RS, RT> cast<RS, RT>();

  /// Adapts `source` to be a `StreamTransformer<TS, TT>`.
  ///
  /// This allows `source` to be used at the new type, but at run-time it must satisfy the requirements of both the new type and its original type.
  static StreamTransformer<TS, TT> castFrom<SS, ST, TS, TT>(StreamTransformer<SS, ST> source);

}
