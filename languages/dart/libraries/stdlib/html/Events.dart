import 'dart:html';

/// Base class that supports listening for and dispatching browser events.
///
/// Normally events are accessed via the Stream getter:
class Events {

  /// Declared by `dart:html`. Use `Events(EventTarget _ptr);` on `Events`.
  Events(EventTarget _ptr);

  /// Declared by `dart:html`. Use `Stream<Event> operator [](String type);` on `Events`.
  Stream<Event> operator [](String type);

}
