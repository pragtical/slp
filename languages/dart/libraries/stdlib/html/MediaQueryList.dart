import 'dart:html';

/// Use `MediaQueryList` from `dart:html` as a class type.
class MediaQueryList extends EventTarget {

  /// Declared by `dart:html`. Use `void addListener(EventListener? listener);` on `MediaQueryList`.
  void addListener(EventListener? listener);

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> changeEvent;` on `MediaQueryList`.
  static const EventStreamProvider<Event> changeEvent;

  /// Declared by `dart:html`. Use `bool matches;` on `MediaQueryList`.
  bool matches;

  /// Declared by `dart:html`. Use `String media;` on `MediaQueryList`.
  String media;

  /// Declared by `dart:html`. Use `Stream<Event> onChange;` on `MediaQueryList`.
  Stream<Event> onChange;

  /// Declared by `dart:html`. Use `void removeListener(EventListener? listener);` on `MediaQueryList`.
  void removeListener(EventListener? listener);

}
