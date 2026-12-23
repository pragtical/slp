import 'dart:html';

/// Use `ScreenOrientation` from `dart:html` as a class type.
class ScreenOrientation extends EventTarget {

  /// Declared by `dart:html`. Use `int? angle;` on `ScreenOrientation`.
  int? angle;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> changeEvent;` on `ScreenOrientation`.
  static const EventStreamProvider<Event> changeEvent;

  /// Declared by `dart:html`. Use `Future lock(String orientation);` on `ScreenOrientation`.
  Future lock(String orientation);

  /// Declared by `dart:html`. Use `Stream<Event> onChange;` on `ScreenOrientation`.
  Stream<Event> onChange;

  /// Declared by `dart:html`. Use `String? type;` on `ScreenOrientation`.
  String? type;

  /// Declared by `dart:html`. Use `void unlock();` on `ScreenOrientation`.
  void unlock();

}
