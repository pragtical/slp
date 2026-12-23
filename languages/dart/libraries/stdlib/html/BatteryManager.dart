import 'dart:html';

/// Use `BatteryManager` from `dart:html` as a class type.
class BatteryManager extends EventTarget {

  /// Declared by `dart:html`. Use `bool? charging;` on `BatteryManager`.
  bool? charging;

  /// Declared by `dart:html`. Use `num? chargingTime;` on `BatteryManager`.
  num? chargingTime;

  /// Declared by `dart:html`. Use `num? dischargingTime;` on `BatteryManager`.
  num? dischargingTime;

  /// Declared by `dart:html`. Use `num? level;` on `BatteryManager`.
  num? level;

}
