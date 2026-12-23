import 'dart:html';

/// Use `SensorErrorEvent` from `dart:html` as a class type.
class SensorErrorEvent extends Event {

  /// Declared by `dart:html`. Use `SensorErrorEvent(String type, Map eventInitDict);` on `SensorErrorEvent`.
  SensorErrorEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `DomException? error;` on `SensorErrorEvent`.
  DomException? error;

}
