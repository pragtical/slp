import 'dart:html';

/// Use `DeviceMotionEvent` from `dart:html` as a class type.
class DeviceMotionEvent extends Event {

  /// Declared by `dart:html`. Use `DeviceMotionEvent(String type, [ Map? eventInitDict ]);` on `DeviceMotionEvent`.
  DeviceMotionEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `DeviceAcceleration? acceleration;` on `DeviceMotionEvent`.
  DeviceAcceleration? acceleration;

  /// Declared by `dart:html`. Use `DeviceAcceleration? accelerationIncludingGravity;` on `DeviceMotionEvent`.
  DeviceAcceleration? accelerationIncludingGravity;

  /// Declared by `dart:html`. Use `num? interval;` on `DeviceMotionEvent`.
  num? interval;

  /// Declared by `dart:html`. Use `DeviceRotationRate? rotationRate;` on `DeviceMotionEvent`.
  DeviceRotationRate? rotationRate;

}
