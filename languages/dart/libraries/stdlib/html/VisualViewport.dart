import 'dart:html';

/// Use `VisualViewport` from `dart:html` as a class type.
class VisualViewport extends EventTarget {

  /// Declared by `dart:html`. Use `num? height;` on `VisualViewport`.
  num? height;

  /// Declared by `dart:html`. Use `num? offsetLeft;` on `VisualViewport`.
  num? offsetLeft;

  /// Declared by `dart:html`. Use `num? offsetTop;` on `VisualViewport`.
  num? offsetTop;

  /// Declared by `dart:html`. Use `Stream<Event> onResize;` on `VisualViewport`.
  Stream<Event> onResize;

  /// Declared by `dart:html`. Use `Stream<Event> onScroll;` on `VisualViewport`.
  Stream<Event> onScroll;

  /// Declared by `dart:html`. Use `num? pageLeft;` on `VisualViewport`.
  num? pageLeft;

  /// Declared by `dart:html`. Use `num? pageTop;` on `VisualViewport`.
  num? pageTop;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> resizeEvent;` on `VisualViewport`.
  static const EventStreamProvider<Event> resizeEvent;

  /// Declared by `dart:html`. Use `num? scale;` on `VisualViewport`.
  num? scale;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> scrollEvent;` on `VisualViewport`.
  static const EventStreamProvider<Event> scrollEvent;

  /// Declared by `dart:html`. Use `num? width;` on `VisualViewport`.
  num? width;

}
