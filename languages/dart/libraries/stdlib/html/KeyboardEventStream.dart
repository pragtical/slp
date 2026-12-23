import 'dart:html';

/// Records KeyboardEvents that occur on a particular element, and provides a stream of outgoing KeyEvents with cross-browser consistent keyCode and charCode values despite the fact that a multitude of browsers that have varying keyboard default behavior.
///
/// Example usage:
class KeyboardEventStream {

  /// Declared by `dart:html`. Use `KeyboardEventStream();` on `KeyboardEventStream`.
  KeyboardEventStream();

  /// Named constructor to produce a stream for onKeyDown events.
  static CustomStream<KeyEvent> onKeyDown(EventTarget target);

  /// Named constructor to produce a stream for onKeyPress events.
  static CustomStream<KeyEvent> onKeyPress(EventTarget target);

  /// Named constructor to produce a stream for onKeyUp events.
  static CustomStream<KeyEvent> onKeyUp(EventTarget target);

}
