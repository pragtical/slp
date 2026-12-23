import 'dart:svg';

/// Use `GeometryElement` from `dart:svg` as a class type.
class GeometryElement extends GraphicsElement {

  /// Declared by `dart:svg`. Use `Point getPointAtLength(num distance);` on `GeometryElement`.
  Point getPointAtLength(num distance);

  /// Declared by `dart:svg`. Use `double getTotalLength();` on `GeometryElement`.
  double getTotalLength();

  /// Declared by `dart:svg`. Use `bool isPointInFill(Point point);` on `GeometryElement`.
  bool isPointInFill(Point point);

  /// Declared by `dart:svg`. Use `bool isPointInStroke(Point point);` on `GeometryElement`.
  bool isPointInStroke(Point point);

  /// Declared by `dart:svg`. Use `AnimatedNumber? pathLength;` on `GeometryElement`.
  AnimatedNumber? pathLength;

}
