import 'dart:html';

/// Use `PaintRenderingContext2D` from `dart:html` as a class type.
class PaintRenderingContext2D {

  /// Declared by `dart:html`. Use `void arc(num x, num y, num radius, num startAngle, num endAngle, bool? anticlockwise,);` on `PaintRenderingContext2D`.
  void arc(num x, num y, num radius, num startAngle, num endAngle, bool? anticlockwise,);

  /// Declared by `dart:html`. Use `void arcTo(num x1, num y1, num x2, num y2, num radius,);` on `PaintRenderingContext2D`.
  void arcTo(num x1, num y1, num x2, num y2, num radius,);

  /// Declared by `dart:html`. Use `void beginPath();` on `PaintRenderingContext2D`.
  void beginPath();

  /// Declared by `dart:html`. Use `void bezierCurveTo(num cp1x, num cp1y, num cp2x, num cp2y, num x, num y,);` on `PaintRenderingContext2D`.
  void bezierCurveTo(num cp1x, num cp1y, num cp2x, num cp2y, num x, num y,);

  /// Declared by `dart:html`. Use `void clearRect(num x, num y, num width, num height,);` on `PaintRenderingContext2D`.
  void clearRect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `void clip([ dynamic path_OR_winding, String? winding ]);` on `PaintRenderingContext2D`.
  void clip([ dynamic path_OR_winding, String? winding ]);

  /// Declared by `dart:html`. Use `void closePath();` on `PaintRenderingContext2D`.
  void closePath();

  /// Declared by `dart:html`. Use `CanvasGradient createLinearGradient(num x0, num y0, num x1, num y1,);` on `PaintRenderingContext2D`.
  CanvasGradient createLinearGradient(num x0, num y0, num x1, num y1,);

  /// Declared by `dart:html`. Use `CanvasPattern? createPattern(dynamic image, String repetitionType);` on `PaintRenderingContext2D`.
  CanvasPattern? createPattern(dynamic image, String repetitionType);

  /// Declared by `dart:html`. Use `CanvasGradient createRadialGradient(num x0, num y0, num r0, num x1, num y1, num r1,);` on `PaintRenderingContext2D`.
  CanvasGradient createRadialGradient(num x0, num y0, num r0, num x1, num y1, num r1,);

  /// Declared by `dart:html`. Use `Matrix? currentTransform;` on `PaintRenderingContext2D`.
  Matrix? currentTransform;

  /// Declared by `dart:html`. Use `void drawImage(dynamic image, num sx_OR_x, num sy_OR_y, [ num? sw_OR_width, num? height_OR_sh, num? dx, num? dy, num? dw, num? dh, ]);` on `PaintRenderingContext2D`.
  void drawImage(dynamic image, num sx_OR_x, num sy_OR_y, [ num? sw_OR_width, num? height_OR_sh, num? dx, num? dy, num? dw, num? dh, ]);

  /// Declared by `dart:html`. Use `void ellipse(num x, num y, num radiusX, num radiusY, num rotation, num startAngle, num endAngle, bool? anticlockwise,);` on `PaintRenderingContext2D`.
  void ellipse(num x, num y, num radiusX, num radiusY, num rotation, num startAngle, num endAngle, bool? anticlockwise,);

  /// Declared by `dart:html`. Use `void fill([ dynamic path_OR_winding, String? winding ]);` on `PaintRenderingContext2D`.
  void fill([ dynamic path_OR_winding, String? winding ]);

  /// Declared by `dart:html`. Use `void fillRect(num x, num y, num width, num height,);` on `PaintRenderingContext2D`.
  void fillRect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `Object? fillStyle;` on `PaintRenderingContext2D`.
  Object? fillStyle;

  /// Declared by `dart:html`. Use `String? filter;` on `PaintRenderingContext2D`.
  String? filter;

  /// Declared by `dart:html`. Use `List<num> getLineDash();` on `PaintRenderingContext2D`.
  List<num> getLineDash();

  /// Declared by `dart:html`. Use `num? globalAlpha;` on `PaintRenderingContext2D`.
  num? globalAlpha;

  /// Declared by `dart:html`. Use `String? globalCompositeOperation;` on `PaintRenderingContext2D`.
  String? globalCompositeOperation;

  /// Declared by `dart:html`. Use `bool? imageSmoothingEnabled;` on `PaintRenderingContext2D`.
  bool? imageSmoothingEnabled;

  /// Declared by `dart:html`. Use `String? imageSmoothingQuality;` on `PaintRenderingContext2D`.
  String? imageSmoothingQuality;

  /// Declared by `dart:html`. Use `bool isPointInPath(dynamic path_OR_x, num x_OR_y, [ dynamic winding_OR_y, String? winding, ]);` on `PaintRenderingContext2D`.
  bool isPointInPath(dynamic path_OR_x, num x_OR_y, [ dynamic winding_OR_y, String? winding, ]);

  /// Declared by `dart:html`. Use `bool isPointInStroke(dynamic path_OR_x, num x_OR_y, [ num? y ]);` on `PaintRenderingContext2D`.
  bool isPointInStroke(dynamic path_OR_x, num x_OR_y, [ num? y ]);

  /// Declared by `dart:html`. Use `String? lineCap;` on `PaintRenderingContext2D`.
  String? lineCap;

  /// Declared by `dart:html`. Use `num? lineDashOffset;` on `PaintRenderingContext2D`.
  num? lineDashOffset;

  /// Declared by `dart:html`. Use `String? lineJoin;` on `PaintRenderingContext2D`.
  String? lineJoin;

  /// Declared by `dart:html`. Use `void lineTo(num x, num y);` on `PaintRenderingContext2D`.
  void lineTo(num x, num y);

  /// Declared by `dart:html`. Use `num? lineWidth;` on `PaintRenderingContext2D`.
  num? lineWidth;

  /// Declared by `dart:html`. Use `num? miterLimit;` on `PaintRenderingContext2D`.
  num? miterLimit;

  /// Declared by `dart:html`. Use `void moveTo(num x, num y);` on `PaintRenderingContext2D`.
  void moveTo(num x, num y);

  /// Declared by `dart:html`. Use `void quadraticCurveTo(num cpx, num cpy, num x, num y,);` on `PaintRenderingContext2D`.
  void quadraticCurveTo(num cpx, num cpy, num x, num y,);

  /// Declared by `dart:html`. Use `void rect(num x, num y, num width, num height,);` on `PaintRenderingContext2D`.
  void rect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `void resetTransform();` on `PaintRenderingContext2D`.
  void resetTransform();

  /// Declared by `dart:html`. Use `void restore();` on `PaintRenderingContext2D`.
  void restore();

  /// Declared by `dart:html`. Use `void rotate(num angle);` on `PaintRenderingContext2D`.
  void rotate(num angle);

  /// Declared by `dart:html`. Use `void save();` on `PaintRenderingContext2D`.
  void save();

  /// Declared by `dart:html`. Use `void scale(num x, num y);` on `PaintRenderingContext2D`.
  void scale(num x, num y);

  /// Declared by `dart:html`. Use `void setLineDash(List<num> dash);` on `PaintRenderingContext2D`.
  void setLineDash(List<num> dash);

  /// Declared by `dart:html`. Use `void setTransform(num a, num b, num c, num d, num e, num f,);` on `PaintRenderingContext2D`.
  void setTransform(num a, num b, num c, num d, num e, num f,);

  /// Declared by `dart:html`. Use `num? shadowBlur;` on `PaintRenderingContext2D`.
  num? shadowBlur;

  /// Declared by `dart:html`. Use `String? shadowColor;` on `PaintRenderingContext2D`.
  String? shadowColor;

  /// Declared by `dart:html`. Use `num? shadowOffsetX;` on `PaintRenderingContext2D`.
  num? shadowOffsetX;

  /// Declared by `dart:html`. Use `num? shadowOffsetY;` on `PaintRenderingContext2D`.
  num? shadowOffsetY;

  /// Declared by `dart:html`. Use `void stroke([ Path2D? path ]);` on `PaintRenderingContext2D`.
  void stroke([ Path2D? path ]);

  /// Declared by `dart:html`. Use `void strokeRect(num x, num y, num width, num height,);` on `PaintRenderingContext2D`.
  void strokeRect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `Object? strokeStyle;` on `PaintRenderingContext2D`.
  Object? strokeStyle;

  /// Declared by `dart:html`. Use `void transform(num a, num b, num c, num d, num e, num f,);` on `PaintRenderingContext2D`.
  void transform(num a, num b, num c, num d, num e, num f,);

  /// Declared by `dart:html`. Use `void translate(num x, num y);` on `PaintRenderingContext2D`.
  void translate(num x, num y);

}
