import 'dart:html';

/// Use `Sensor` from `dart:html` as a class type.
class Sensor extends EventTarget {

  /// Declared by `dart:html`. Use `bool? activated;` on `Sensor`.
  bool? activated;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> errorEvent;` on `Sensor`.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `bool? hasReading;` on `Sensor`.
  bool? hasReading;

  /// Declared by `dart:html`. Use `Stream<Event> onError;` on `Sensor`.
  Stream<Event> onError;

  /// Declared by `dart:html`. Use `void start();` on `Sensor`.
  void start();

  /// Declared by `dart:html`. Use `void stop();` on `Sensor`.
  void stop();

  /// Declared by `dart:html`. Use `num? timestamp;` on `Sensor`.
  num? timestamp;

}
