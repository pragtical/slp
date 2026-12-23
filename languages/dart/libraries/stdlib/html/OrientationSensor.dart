import 'dart:html';

/// Use `OrientationSensor` from `dart:html` as a class type.
class OrientationSensor extends Sensor {

  /// Declared by `dart:html`. Use `void populateMatrix(Object targetBuffer);` on `OrientationSensor`.
  void populateMatrix(Object targetBuffer);

  /// Declared by `dart:html`. Use `List<num>? quaternion;` on `OrientationSensor`.
  List<num>? quaternion;

}
