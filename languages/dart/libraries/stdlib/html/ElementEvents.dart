import 'dart:html';

/// Use `ElementEvents` from `dart:html` as a class type.
class ElementEvents extends Events {

  /// Declared by `dart:html`. Use `ElementEvents(Element ptr);` on `ElementEvents`.
  ElementEvents(Element ptr);

  /// Declared by `dart:html`. Use `Stream<Event> operator [](String type);` on `ElementEvents`.
  Stream<Event> operator [](String type);

  /// Declared by `dart:html`. Use `Map<String, String> webkitEvents;` on `ElementEvents`.
  Map<String, String> webkitEvents;

}
