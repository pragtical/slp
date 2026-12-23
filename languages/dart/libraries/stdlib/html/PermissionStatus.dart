import 'dart:html';

/// Use `PermissionStatus` from `dart:html` as a class type.
class PermissionStatus extends EventTarget {

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> changeEvent;` on `PermissionStatus`.
  static const EventStreamProvider<Event> changeEvent;

  /// Declared by `dart:html`. Use `Stream<Event> onChange;` on `PermissionStatus`.
  Stream<Event> onChange;

  /// Declared by `dart:html`. Use `String? state;` on `PermissionStatus`.
  String? state;

}
