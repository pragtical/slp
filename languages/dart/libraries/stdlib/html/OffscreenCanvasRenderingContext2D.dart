import 'dart:html';

/// Use `OffscreenCanvasRenderingContext2D` from `dart:html` as a class type.
class OffscreenCanvasRenderingContext2D {

  /// Declared by `dart:html`. Use `void arc(num x, num y, num radius, num startAngle, num endAngle, bool? anticlockwise,);` on `OffscreenCanvasRenderingContext2D`.
  void arc(num x, num y, num radius, num startAngle, num endAngle, bool? anticlockwise,);

  /// Declared by `dart:html`. Use `void arcTo(num x1, num y1, num x2, num y2, num radius,);` on `OffscreenCanvasRenderingContext2D`.
  void arcTo(num x1, num y1, num x2, num y2, num radius,);

  /// Declared by `dart:html`. Use `void beginPath();` on `OffscreenCanvasRenderingContext2D`.
  void beginPath();

  /// Declared by `dart:html`. Use `void bezierCurveTo(num cp1x, num cp1y, num cp2x, num cp2y, num x, num y,);` on `OffscreenCanvasRenderingContext2D`.
  void bezierCurveTo(num cp1x, num cp1y, num cp2x, num cp2y, num x, num y,);

  /// Declared by `dart:html`. Use `OffscreenCanvas? canvas;` on `OffscreenCanvasRenderingContext2D`.
  OffscreenCanvas? canvas;

  /// Declared by `dart:html`. Use `void clearRect(num x, num y, num width, num height,);` on `OffscreenCanvasRenderingContext2D`.
  void clearRect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `void clip([ Path2D? path ]);` on `OffscreenCanvasRenderingContext2D`.
  void clip([ Path2D? path ]);

  /// Declared by `dart:html`. Use `void closePath();` on `OffscreenCanvasRenderingContext2D`.
  void closePath();

  /// Declared by `dart:html`. Use `Future commit();` on `OffscreenCanvasRenderingContext2D`.
  Future commit();

  /// Declared by `dart:html`. Use `ImageData createImageData(dynamic data_OR_imagedata_OR_sw, [ int? sh_OR_sw, dynamic imageDataColorSettings_OR_sh, Map? imageDataColorSettings, ]);` on `OffscreenCanvasRenderingContext2D`.
  ImageData createImageData(dynamic data_OR_imagedata_OR_sw, [ int? sh_OR_sw, dynamic imageDataColorSettings_OR_sh, Map? imageDataColorSettings, ]);

  /// Declared by `dart:html`. Use `CanvasGradient createLinearGradient(num x0, num y0, num x1, num y1,);` on `OffscreenCanvasRenderingContext2D`.
  CanvasGradient createLinearGradient(num x0, num y0, num x1, num y1,);

  /// Declared by `dart:html`. Use `CanvasPattern? createPattern(dynamic image, String repetitionType);` on `OffscreenCanvasRenderingContext2D`.
  CanvasPattern? createPattern(dynamic image, String repetitionType);

  /// Declared by `dart:html`. Use `CanvasGradient createRadialGradient(num x0, num y0, num r0, num x1, num y1, num r1,);` on `OffscreenCanvasRenderingContext2D`.
  CanvasGradient createRadialGradient(num x0, num y0, num r0, num x1, num y1, num r1,);

  /// Declared by `dart:html`. Use `String? direction;` on `OffscreenCanvasRenderingContext2D`.
  String? direction;

  /// Declared by `dart:html`. Use `void drawImage(dynamic image, num sx_OR_x, num sy_OR_y, [ num? sw_OR_width, num? height_OR_sh, num? dx, num? dy, num? dw, num? dh, ]);` on `OffscreenCanvasRenderingContext2D`.
  void drawImage(dynamic image, num sx_OR_x, num sy_OR_y, [ num? sw_OR_width, num? height_OR_sh, num? dx, num? dy, num? dw, num? dh, ]);

  /// Declared by `dart:html`. Use `void ellipse(num x, num y, num radiusX, num radiusY, num rotation, num startAngle, num endAngle, bool? anticlockwise,);` on `OffscreenCanvasRenderingContext2D`.
  void ellipse(num x, num y, num radiusX, num radiusY, num rotation, num startAngle, num endAngle, bool? anticlockwise,);

  /// Declared by `dart:html`. Use `void fill([ dynamic path_OR_winding, String? winding ]);` on `OffscreenCanvasRenderingContext2D`.
  void fill([ dynamic path_OR_winding, String? winding ]);

  /// Declared by `dart:html`. Use `void fillRect(num x, num y, num width, num height,);` on `OffscreenCanvasRenderingContext2D`.
  void fillRect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `Object? fillStyle;` on `OffscreenCanvasRenderingContext2D`.
  Object? fillStyle;

  /// Declared by `dart:html`. Use `void fillText(String text, num x, num y, [ num? maxWidth, ]);` on `OffscreenCanvasRenderingContext2D`.
  void fillText(String text, num x, num y, [ num? maxWidth, ]);

  /// Declared by `dart:html`. Use `String? filter;` on `OffscreenCanvasRenderingContext2D`.
  String? filter;

  /// Declared by `dart:html`. Use `String? font;` on `OffscreenCanvasRenderingContext2D`.
  String? font;

  /// Declared by `dart:html`. Use `ImageData getImageData(int sx, int sy, int sw, int sh,);` on `OffscreenCanvasRenderingContext2D`.
  ImageData getImageData(int sx, int sy, int sw, int sh,);

  /// Declared by `dart:html`. Use `List<num> getLineDash();` on `OffscreenCanvasRenderingContext2D`.
  List<num> getLineDash();

  /// Declared by `dart:html`. Use `num? globalAlpha;` on `OffscreenCanvasRenderingContext2D`.
  num? globalAlpha;

  /// Declared by `dart:html`. Use `String? globalCompositeOperation;` on `OffscreenCanvasRenderingContext2D`.
  String? globalCompositeOperation;

  /// Declared by `dart:html`. Use `bool? imageSmoothingEnabled;` on `OffscreenCanvasRenderingContext2D`.
  bool? imageSmoothingEnabled;

  /// Declared by `dart:html`. Use `String? imageSmoothingQuality;` on `OffscreenCanvasRenderingContext2D`.
  String? imageSmoothingQuality;

  /// Declared by `dart:html`. Use `bool isPointInPath(dynamic path_OR_x, num x_OR_y, [ dynamic winding_OR_y, String? winding, ]);` on `OffscreenCanvasRenderingContext2D`.
  bool isPointInPath(dynamic path_OR_x, num x_OR_y, [ dynamic winding_OR_y, String? winding, ]);

  /// Declared by `dart:html`. Use `bool isPointInStroke(dynamic path_OR_x, num x_OR_y, [ num? y ]);` on `OffscreenCanvasRenderingContext2D`.
  bool isPointInStroke(dynamic path_OR_x, num x_OR_y, [ num? y ]);

  /// Declared by `dart:html`. Use `String? lineCap;` on `OffscreenCanvasRenderingContext2D`.
  String? lineCap;

  /// Declared by `dart:html`. Use `num? lineDashOffset;` on `OffscreenCanvasRenderingContext2D`.
  num? lineDashOffset;

  /// Declared by `dart:html`. Use `String? lineJoin;` on `OffscreenCanvasRenderingContext2D`.
  String? lineJoin;

  /// Declared by `dart:html`. Use `void lineTo(num x, num y);` on `OffscreenCanvasRenderingContext2D`.
  void lineTo(num x, num y);

  /// Declared by `dart:html`. Use `num? lineWidth;` on `OffscreenCanvasRenderingContext2D`.
  num? lineWidth;

  /// Declared by `dart:html`. Use `TextMetrics measureText(String text);` on `OffscreenCanvasRenderingContext2D`.
  TextMetrics measureText(String text);

  /// Declared by `dart:html`. Use `num? miterLimit;` on `OffscreenCanvasRenderingContext2D`.
  num? miterLimit;

  /// Declared by `dart:html`. Use `void moveTo(num x, num y);` on `OffscreenCanvasRenderingContext2D`.
  void moveTo(num x, num y);

  /// Declared by `dart:html`. Use `void putImageData(ImageData imagedata, int dx, int dy, [ int? dirtyX, int? dirtyY, int? dirtyWidth, int? dirtyHeight, ]);` on `OffscreenCanvasRenderingContext2D`.
  void putImageData(ImageData imagedata, int dx, int dy, [ int? dirtyX, int? dirtyY, int? dirtyWidth, int? dirtyHeight, ]);

  /// Declared by `dart:html`. Use `void quadraticCurveTo(num cpx, num cpy, num x, num y,);` on `OffscreenCanvasRenderingContext2D`.
  void quadraticCurveTo(num cpx, num cpy, num x, num y,);

  /// Declared by `dart:html`. Use `void rect(num x, num y, num width, num height,);` on `OffscreenCanvasRenderingContext2D`.
  void rect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `void resetTransform();` on `OffscreenCanvasRenderingContext2D`.
  void resetTransform();

  /// Declared by `dart:html`. Use `void restore();` on `OffscreenCanvasRenderingContext2D`.
  void restore();

  /// Declared by `dart:html`. Use `void rotate(num angle);` on `OffscreenCanvasRenderingContext2D`.
  void rotate(num angle);

  /// Declared by `dart:html`. Use `void save();` on `OffscreenCanvasRenderingContext2D`.
  void save();

  /// Declared by `dart:html`. Use `void scale(num x, num y);` on `OffscreenCanvasRenderingContext2D`.
  void scale(num x, num y);

  /// Declared by `dart:html`. Use `void setLineDash(List<num> dash);` on `OffscreenCanvasRenderingContext2D`.
  void setLineDash(List<num> dash);

  /// Declared by `dart:html`. Use `void setTransform(num a, num b, num c, num d, num e, num f,);` on `OffscreenCanvasRenderingContext2D`.
  void setTransform(num a, num b, num c, num d, num e, num f,);

  /// Declared by `dart:html`. Use `num? shadowBlur;` on `OffscreenCanvasRenderingContext2D`.
  num? shadowBlur;

  /// Declared by `dart:html`. Use `String? shadowColor;` on `OffscreenCanvasRenderingContext2D`.
  String? shadowColor;

  /// Declared by `dart:html`. Use `num? shadowOffsetX;` on `OffscreenCanvasRenderingContext2D`.
  num? shadowOffsetX;

  /// Declared by `dart:html`. Use `num? shadowOffsetY;` on `OffscreenCanvasRenderingContext2D`.
  num? shadowOffsetY;

  /// Declared by `dart:html`. Use `void stroke([ Path2D? path ]);` on `OffscreenCanvasRenderingContext2D`.
  void stroke([ Path2D? path ]);

  /// Declared by `dart:html`. Use `void strokeRect(num x, num y, num width, num height,);` on `OffscreenCanvasRenderingContext2D`.
  void strokeRect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `Object? strokeStyle;` on `OffscreenCanvasRenderingContext2D`.
  Object? strokeStyle;

  /// Declared by `dart:html`. Use `void strokeText(String text, num x, num y, [ num? maxWidth, ]);` on `OffscreenCanvasRenderingContext2D`.
  void strokeText(String text, num x, num y, [ num? maxWidth, ]);

  /// Declared by `dart:html`. Use `String? textAlign;` on `OffscreenCanvasRenderingContext2D`.
  String? textAlign;

  /// Declared by `dart:html`. Use `String? textBaseline;` on `OffscreenCanvasRenderingContext2D`.
  String? textBaseline;

  /// Declared by `dart:html`. Use `void transform(num a, num b, num c, num d, num e, num f,);` on `OffscreenCanvasRenderingContext2D`.
  void transform(num a, num b, num c, num d, num e, num f,);

  /// Declared by `dart:html`. Use `void translate(num x, num y);` on `OffscreenCanvasRenderingContext2D`.
  void translate(num x, num y);

}
