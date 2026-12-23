import 'dart:html';

/// Use `Path2D` from `dart:html` as a class type.
class Path2D {

  /// Declared by `dart:html`. Use `Path2D([ dynamic path_OR_text ]);` on `Path2D`.
  Path2D([ dynamic path_OR_text ]);

  /// Declared by `dart:html`. Use `void addPath(Path2D path, [ Matrix? transform ]);` on `Path2D`.
  void addPath(Path2D path, [ Matrix? transform ]);

  /// Declared by `dart:html`. Use `void arc(num x, num y, num radius, num startAngle, num endAngle, bool? anticlockwise,);` on `Path2D`.
  void arc(num x, num y, num radius, num startAngle, num endAngle, bool? anticlockwise,);

  /// Declared by `dart:html`. Use `void arcTo(num x1, num y1, num x2, num y2, num radius,);` on `Path2D`.
  void arcTo(num x1, num y1, num x2, num y2, num radius,);

  /// Declared by `dart:html`. Use `void bezierCurveTo(num cp1x, num cp1y, num cp2x, num cp2y, num x, num y,);` on `Path2D`.
  void bezierCurveTo(num cp1x, num cp1y, num cp2x, num cp2y, num x, num y,);

  /// Declared by `dart:html`. Use `void closePath();` on `Path2D`.
  void closePath();

  /// Declared by `dart:html`. Use `void ellipse(num x, num y, num radiusX, num radiusY, num rotation, num startAngle, num endAngle, bool? anticlockwise,);` on `Path2D`.
  void ellipse(num x, num y, num radiusX, num radiusY, num rotation, num startAngle, num endAngle, bool? anticlockwise,);

  /// Declared by `dart:html`. Use `void lineTo(num x, num y);` on `Path2D`.
  void lineTo(num x, num y);

  /// Declared by `dart:html`. Use `void moveTo(num x, num y);` on `Path2D`.
  void moveTo(num x, num y);

  /// Declared by `dart:html`. Use `void quadraticCurveTo(num cpx, num cpy, num x, num y,);` on `Path2D`.
  void quadraticCurveTo(num cpx, num cpy, num x, num y,);

  /// Declared by `dart:html`. Use `void rect(num x, num y, num width, num height,);` on `Path2D`.
  void rect(num x, num y, num width, num height,);

}
