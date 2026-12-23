import 'dart:async';

/// A controller with the stream it controls.
///
/// This controller allows sending data, error and done events on its stream.
class StreamController implements StreamSink {

  /// A controller where stream can be listened to more than once.
  ///
  /// The Stream returned by stream is a broadcast stream. It can be listened to more than once.
  StreamController.broadcast({ void onListen()?, void onCancel()?, bool sync = false, });

  /// A controller with a stream that supports only one single subscriber.
  ///
  /// If `sync` is true, the returned stream controller is a SynchronousStreamController, and must be used with the care and attention necessary to not break the Stream contract. If in doubt, use the non-sync version.
  StreamController({ void onListen()?, void onPause()?, void onResume()?, FutureOr<void> onCancel()?, bool sync = false, });

  /// Sends a data `event`.
  ///
  /// Listeners receive this event in a later microtask.
  void add(T event);

  /// Sends or enqueues an error event.
  ///
  /// Listeners receive this event at a later microtask. This behavior can be overridden by using `sync` controllers. Note, however, that sync controllers have to satisfy the preconditions mentioned in the documentation of the constructors.
  void addError(Object error, [ StackTrace? stackTrace ]);

  /// Receives events from `source` and puts them into this controller's stream.
  ///
  /// Returns a future which completes when the source stream is done.
  Future addStream(Stream<T> source, { bool? cancelOnError, });

  /// Closes the stream.
  ///
  /// No further events can be added to a closed stream.
  Future close();

  /// A future which is completed when the stream controller is done sending events.
  ///
  /// This happens either when the done event has been sent, or if the subscriber on a single-subscription stream is canceled.
  Future done;

  /// Whether there is a subscriber on the Stream.
  bool hasListener;

  /// Whether the stream controller is closed for adding more events.
  ///
  /// The controller becomes closed by calling the close method. New events cannot be added, by calling add or addError, to a closed controller.
  bool isClosed;

  /// Whether the subscription would need to buffer events.
  ///
  /// This is the case if the controller's stream has a listener and it is paused, or if it has not received a listener yet. In that case, the controller is considered paused as well.
  bool isPaused;

  /// The callback which is called when the stream is canceled.
  ///
  /// May be set to `null`, in which case no callback will happen.
  FutureOr<void> Function()? onCancel;

  /// The callback which is called when the stream is listened to.
  ///
  /// May be set to `null`, in which case no callback will happen.
  void Function()? onListen;

  /// The callback which is called when the stream is paused.
  ///
  /// May be set to `null`, in which case no callback will happen.
  void Function()? onPause;

  /// The callback which is called when the stream is resumed.
  ///
  /// May be set to `null`, in which case no callback will happen.
  void Function()? onResume;

  /// Returns a view of this object that only exposes the StreamSink interface.
  StreamSink<T> sink;

  /// The stream that this controller is controlling.
  Stream<T> stream;

}
