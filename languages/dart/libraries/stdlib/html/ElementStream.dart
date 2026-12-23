import 'dart:html';

/// A specialized Stream available to Elements to enable event delegation.
class ElementStream implements Stream {

  /// Declared by `dart:html`. Use `ElementStream();` on `ElementStream`.
  ElementStream();

  /// Adds a capturing subscription to this stream.
  ///
  /// If the target of the event is a descendant of the element from which this stream derives then `onData` is called before the event propagates down to the target. This is the opposite of bubbling behavior, where the event is first processed for the event target and then bubbles upward.
  StreamSubscription<T> capture(void onData( T event ));

  /// Return a stream that only fires when the particular event fires for elements matching the specified CSS selector.
  ///
  /// This is the Dart equivalent to jQuery's delegate.
  Stream<T> matches(String selector);

}
