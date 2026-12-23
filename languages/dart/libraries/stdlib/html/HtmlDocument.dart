import 'dart:html';

/// Use `HtmlDocument` from `dart:html` as a class type.
class HtmlDocument extends Document {

  /// Declared by `dart:html`. Use `BodyElement? body;` on `HtmlDocument`.
  BodyElement? body;

  /// UNSTABLE: Chrome-only - create a Range from the given point.
  Range caretRangeFromPoint(int? x, int? y);

  /// Creates an element upgrader which can be used to change the Dart wrapper type for elements.
  ///
  /// The type specified must be a subclass of HtmlElement, when an element is upgraded then the created constructor will be invoked on that element.
  ElementUpgrader createElementUpgrader(Type type, { String? extendsTag, });

  /// Declared by `dart:html`. Use `Element? elementFromPoint(int x, int y);` on `HtmlDocument`.
  Element? elementFromPoint(int x, int y);

  /// Returns page to standard layout.
  ///
  /// Has no effect if the page is not in fullscreen mode.
  void exitFullscreen();

  /// Declared by `dart:html`. Use `HeadElement? head;` on `HtmlDocument`.
  HeadElement? head;

  /// Declared by `dart:html`. Use `String? lastModified;` on `HtmlDocument`.
  String? lastModified;

  /// Declared by `dart:html`. Use `Stream<Event> onVisibilityChange;` on `HtmlDocument`.
  Stream<Event> onVisibilityChange;

  /// Declared by `dart:html`. Use `String? preferredStylesheetSet;` on `HtmlDocument`.
  String? preferredStylesheetSet;

  /// Declared by `dart:html`. Use `String referrer;` on `HtmlDocument`.
  String referrer;

  /// Declared by `dart:html`. Use `String? selectedStylesheetSet;` on `HtmlDocument`.
  String? selectedStylesheetSet;

  /// Declared by `dart:html`. Use `List<StyleSheet>? styleSheets;` on `HtmlDocument`.
  List<StyleSheet>? styleSheets;

  /// Declared by `dart:html`. Use `String title;` on `HtmlDocument`.
  String title;

  /// Static factory designed to expose `visibilitychange` events to event handlers that are not necessarily instances of Document.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> visibilityChangeEvent;

}
