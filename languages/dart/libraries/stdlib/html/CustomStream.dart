import 'dart:html';

/// A stream of custom events, which enables the user to "fire" (add) their own custom events to a stream.
class CustomStream implements Stream {

  /// Declared by `dart:html`. Use `CustomStream();` on `CustomStream`.
  CustomStream();

  /// Add the following custom event to the stream for dispatching to interested listeners.
  void add(T event);

}
