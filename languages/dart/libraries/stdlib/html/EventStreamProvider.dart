import 'dart:html';

/// A factory to expose DOM events as Streams.
class EventStreamProvider {

  /// Declared by `dart:html`. Use `EventStreamProvider(String _eventType);` on `EventStreamProvider`.
  EventStreamProvider(String _eventType);

  /// Gets a Stream for this event type, on the specified element.
  ///
  /// This will always return a broadcast stream so multiple listeners can be used simultaneously.
  ElementStream<T> forElement(Element e, { bool useCapture = false, });

  /// Gets a Stream for this event type, on the specified target.
  ///
  /// This will always return a broadcast stream so multiple listeners can be used simultaneously.
  Stream<T> forTarget(EventTarget? e, { bool useCapture = false, });

  /// Gets the type of the event which this would listen for on the specified event target.
  ///
  /// The target is necessary because some browsers may use different event names for the same purpose and the target allows differentiating browser support.
  String getEventType(EventTarget target);

}
