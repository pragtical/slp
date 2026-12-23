import 'dart:html';

/// Top-level container for a browser tab or window.
///
/// In a web browser, a WindowBase object represents any browser window. This object contains the window's state and its relation to other windows, such as which window opened this window.
class WindowBase implements EventTarget {

  /// Declared by `dart:html`. Use `WindowBase();` on `WindowBase`.
  WindowBase();

  /// Closes the window.
  ///
  /// This method should only succeed if the WindowBase object is script-closeable and the window calling close is allowed to navigate the window.
  void close();

  /// Indicates whether this window has been closed.
  ///
  /// MDN does not have compatibility info on this attribute, and therefore is marked nullable.
  bool? closed;

  /// The current session history for this window.
  HistoryBase history;

  /// The current location of this window.
  LocationBase location;

  /// A reference to the window that opened this one.
  WindowBase? opener;

  /// A reference to the parent of this window.
  ///
  /// If this WindowBase has no parent, parent will return a reference to the WindowBase itself.
  WindowBase? parent;

  /// Sends a cross-origin message.
  void postMessage(dynamic message, String targetOrigin, [ List<MessagePort>? messagePorts ]);

  /// A reference to the topmost window in the window hierarchy.
  ///
  /// If this WindowBase is the topmost WindowBase, top will return a reference to the WindowBase itself.
  WindowBase? top;

}
