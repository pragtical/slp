import 'dart:html';

/// Use `NetworkInformation` from `dart:html` as a class type.
class NetworkInformation extends EventTarget {

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> changeEvent;` on `NetworkInformation`.
  static const EventStreamProvider<Event> changeEvent;

  /// Declared by `dart:html`. Use `num? downlink;` on `NetworkInformation`.
  num? downlink;

  /// Declared by `dart:html`. Use `num? downlinkMax;` on `NetworkInformation`.
  num? downlinkMax;

  /// Declared by `dart:html`. Use `String? effectiveType;` on `NetworkInformation`.
  String? effectiveType;

  /// Declared by `dart:html`. Use `Stream<Event> onChange;` on `NetworkInformation`.
  Stream<Event> onChange;

  /// Declared by `dart:html`. Use `int? rtt;` on `NetworkInformation`.
  int? rtt;

  /// Declared by `dart:html`. Use `String? type;` on `NetworkInformation`.
  String? type;

}
