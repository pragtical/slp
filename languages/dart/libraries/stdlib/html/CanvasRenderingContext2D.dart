import 'dart:html';

/// Use `CanvasRenderingContext2D` from `dart:html` as a class type.
class CanvasRenderingContext2D implements CanvasRenderingContext {

  /// Declared by `dart:html`. Use `void addHitRegion([ Map? options ]);` on `CanvasRenderingContext2D`.
  void addHitRegion([ Map? options ]);

  /// Declared by `dart:html`. Use `void arc(num x, num y, num radius, num startAngle, num endAngle, [ bool anticlockwise = false, ]);` on `CanvasRenderingContext2D`.
  void arc(num x, num y, num radius, num startAngle, num endAngle, [ bool anticlockwise = false, ]);

  /// Declared by `dart:html`. Use `void arcTo(num x1, num y1, num x2, num y2, num radius,);` on `CanvasRenderingContext2D`.
  void arcTo(num x1, num y1, num x2, num y2, num radius,);

  /// Deprecated always returns 1.0
  double backingStorePixelRatio;

  /// Declared by `dart:html`. Use `void beginPath();` on `CanvasRenderingContext2D`.
  void beginPath();

  /// Declared by `dart:html`. Use `void bezierCurveTo(num cp1x, num cp1y, num cp2x, num cp2y, num x, num y,);` on `CanvasRenderingContext2D`.
  void bezierCurveTo(num cp1x, num cp1y, num cp2x, num cp2y, num x, num y,);

  /// Declared by `dart:html`. Use `CanvasElement canvas;` on `CanvasRenderingContext2D`.
  CanvasElement canvas;

  /// Declared by `dart:html`. Use `void clearHitRegions();` on `CanvasRenderingContext2D`.
  void clearHitRegions();

  /// Declared by `dart:html`. Use `void clearRect(num x, num y, num width, num height,);` on `CanvasRenderingContext2D`.
  void clearRect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `void clip([ dynamic path_OR_winding, String? winding ]);` on `CanvasRenderingContext2D`.
  void clip([ dynamic path_OR_winding, String? winding ]);

  /// Declared by `dart:html`. Use `void closePath();` on `CanvasRenderingContext2D`.
  void closePath();

  /// Declared by `dart:html`. Use `ImageData createImageData(dynamic data_OR_imagedata_OR_sw, [ int? sh_OR_sw, dynamic imageDataColorSettings_OR_sh, Map? imageDataColorSettings, ]);` on `CanvasRenderingContext2D`.
  ImageData createImageData(dynamic data_OR_imagedata_OR_sw, [ int? sh_OR_sw, dynamic imageDataColorSettings_OR_sh, Map? imageDataColorSettings, ]);

  /// Declared by `dart:html`. Use `ImageData createImageDataFromImageData(ImageData imagedata);` on `CanvasRenderingContext2D`.
  ImageData createImageDataFromImageData(ImageData imagedata);

  /// Declared by `dart:html`. Use `CanvasGradient createLinearGradient(num x0, num y0, num x1, num y1,);` on `CanvasRenderingContext2D`.
  CanvasGradient createLinearGradient(num x0, num y0, num x1, num y1,);

  /// Declared by `dart:html`. Use `CanvasPattern? createPattern(Object image, String repetitionType);` on `CanvasRenderingContext2D`.
  CanvasPattern? createPattern(Object image, String repetitionType);

  /// Declared by `dart:html`. Use `CanvasPattern createPatternFromImage(ImageElement image, String repetitionType);` on `CanvasRenderingContext2D`.
  CanvasPattern createPatternFromImage(ImageElement image, String repetitionType);

  /// Declared by `dart:html`. Use `CanvasGradient createRadialGradient(num x0, num y0, num r0, num x1, num y1, num r1,);` on `CanvasRenderingContext2D`.
  CanvasGradient createRadialGradient(num x0, num y0, num r0, num x1, num y1, num r1,);

  /// Declared by `dart:html`. Use `Matrix? currentTransform;` on `CanvasRenderingContext2D`.
  Matrix? currentTransform;

  /// Declared by `dart:html`. Use `String? direction;` on `CanvasRenderingContext2D`.
  String? direction;

  /// Declared by `dart:html`. Use `void drawFocusIfNeeded(dynamic element_OR_path, [ Element? element ]);` on `CanvasRenderingContext2D`.
  void drawFocusIfNeeded(dynamic element_OR_path, [ Element? element ]);

  /// Draws an image from a CanvasImageSource to this canvas.
  ///
  /// The entire image from `source` will be drawn to this context with its top left corner at the point (`destX`, `destY`). If the image is larger than canvas will allow, the image will be clipped to fit the available space.
  void drawImage(CanvasImageSource source, num destX, num destY);

  /// Draws an image from a CanvasImageSource to an area of this canvas.
  ///
  /// The image will be drawn to this context with its top left corner at the point (`destX`, `destY`) and will be scaled to be `destWidth` wide and `destHeight` tall.
  void drawImageScaled(CanvasImageSource source, num destX, num destY, num destWidth, num destHeight,);

  /// Draws an image from a CanvasImageSource to an area of this canvas.
  ///
  /// The image is a region of `source` that is `sourceWidth` wide and `sourceHeight` tall with top left corner at (`sourceX`, `sourceY`). The image will be drawn to this context with its top left corner at the point (`destX`, `destY`) and will be scaled to be `destWidth` wide and `destHeight` tall.
  void drawImageScaledFromSource(CanvasImageSource source, num sourceX, num sourceY, num sourceWidth, num sourceHeight, num destX, num destY, num destWidth, num destHeight,);

  /// Draws an image from a CanvasImageSource to an area of this canvas.
  ///
  /// The image will be drawn to an area of this canvas defined by `destRect`. `sourceRect` defines the region of the source image that is drawn. If `sourceRect` is not provided, then the entire rectangular image from `source` will be drawn to this context.
  void drawImageToRect(CanvasImageSource source, Rectangle<num> destRect, { Rectangle<num>? sourceRect, });

  /// Declared by `dart:html`. Use `void ellipse(num x, num y, num radiusX, num radiusY, num rotation, num startAngle, num endAngle, bool? anticlockwise,);` on `CanvasRenderingContext2D`.
  void ellipse(num x, num y, num radiusX, num radiusY, num rotation, num startAngle, num endAngle, bool? anticlockwise,);

  /// Declared by `dart:html`. Use `void fill([ dynamic path_OR_winding, String? winding ]);` on `CanvasRenderingContext2D`.
  void fill([ dynamic path_OR_winding, String? winding ]);

  /// Declared by `dart:html`. Use `void fillRect(num x, num y, num width, num height,);` on `CanvasRenderingContext2D`.
  void fillRect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `Object? fillStyle;` on `CanvasRenderingContext2D`.
  Object? fillStyle;

  /// Draws text to the canvas.
  ///
  /// The text is drawn starting at coordinates (`x`, `y`). If `maxWidth` is provided and the `text` is computed to be wider than `maxWidth`, then the drawn text is scaled down horizontally to fit.
  void fillText(String text, num x, num y, [ num? maxWidth, ]);

  /// Declared by `dart:html`. Use `String? filter;` on `CanvasRenderingContext2D`.
  String? filter;

  /// Declared by `dart:html`. Use `String font;` on `CanvasRenderingContext2D`.
  String font;

  /// Declared by `dart:html`. Use `Map getContextAttributes();` on `CanvasRenderingContext2D`.
  Map getContextAttributes();

  /// Declared by `dart:html`. Use `ImageData getImageData(int sx, int sy, int sw, int sh,);` on `CanvasRenderingContext2D`.
  ImageData getImageData(int sx, int sy, int sw, int sh,);

  /// Declared by `dart:html`. Use `List<num> getLineDash();` on `CanvasRenderingContext2D`.
  List<num> getLineDash();

  /// Declared by `dart:html`. Use `num globalAlpha;` on `CanvasRenderingContext2D`.
  num globalAlpha;

  /// Declared by `dart:html`. Use `String globalCompositeOperation;` on `CanvasRenderingContext2D`.
  String globalCompositeOperation;

  /// Whether images and patterns on this canvas will be smoothed when this canvas is scaled.
  bool? imageSmoothingEnabled;

  /// Declared by `dart:html`. Use `String? imageSmoothingQuality;` on `CanvasRenderingContext2D`.
  String? imageSmoothingQuality;

  /// Declared by `dart:html`. Use `bool isContextLost();` on `CanvasRenderingContext2D`.
  bool isContextLost();

  /// Declared by `dart:html`. Use `bool isPointInPath(dynamic path_OR_x, num x_OR_y, [ dynamic winding_OR_y, String? winding, ]);` on `CanvasRenderingContext2D`.
  bool isPointInPath(dynamic path_OR_x, num x_OR_y, [ dynamic winding_OR_y, String? winding, ]);

  /// Declared by `dart:html`. Use `bool isPointInStroke(dynamic path_OR_x, num x_OR_y, [ num? y ]);` on `CanvasRenderingContext2D`.
  bool isPointInStroke(dynamic path_OR_x, num x_OR_y, [ num? y ]);

  /// Declared by `dart:html`. Use `String lineCap;` on `CanvasRenderingContext2D`.
  String lineCap;

  /// Declared by `dart:html`. Use `num lineDashOffset;` on `CanvasRenderingContext2D`.
  num lineDashOffset;

  /// Declared by `dart:html`. Use `String lineJoin;` on `CanvasRenderingContext2D`.
  String lineJoin;

  /// Declared by `dart:html`. Use `void lineTo(num x, num y);` on `CanvasRenderingContext2D`.
  void lineTo(num x, num y);

  /// Declared by `dart:html`. Use `num lineWidth;` on `CanvasRenderingContext2D`.
  num lineWidth;

  /// Declared by `dart:html`. Use `TextMetrics measureText(String text);` on `CanvasRenderingContext2D`.
  TextMetrics measureText(String text);

  /// Declared by `dart:html`. Use `num miterLimit;` on `CanvasRenderingContext2D`.
  num miterLimit;

  /// Declared by `dart:html`. Use `void moveTo(num x, num y);` on `CanvasRenderingContext2D`.
  void moveTo(num x, num y);

  /// Declared by `dart:html`. Use `void putImageData(ImageData imagedata, int dx, int dy, [ int? dirtyX, int? dirtyY, int? dirtyWidth, int? dirtyHeight, ]);` on `CanvasRenderingContext2D`.
  void putImageData(ImageData imagedata, int dx, int dy, [ int? dirtyX, int? dirtyY, int? dirtyWidth, int? dirtyHeight, ]);

  /// Declared by `dart:html`. Use `void quadraticCurveTo(num cpx, num cpy, num x, num y,);` on `CanvasRenderingContext2D`.
  void quadraticCurveTo(num cpx, num cpy, num x, num y,);

  /// Declared by `dart:html`. Use `void rect(num x, num y, num width, num height,);` on `CanvasRenderingContext2D`.
  void rect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `void removeHitRegion(String id);` on `CanvasRenderingContext2D`.
  void removeHitRegion(String id);

  /// Declared by `dart:html`. Use `void resetTransform();` on `CanvasRenderingContext2D`.
  void resetTransform();

  /// Declared by `dart:html`. Use `void restore();` on `CanvasRenderingContext2D`.
  void restore();

  /// Declared by `dart:html`. Use `void rotate(num angle);` on `CanvasRenderingContext2D`.
  void rotate(num angle);

  /// Declared by `dart:html`. Use `void save();` on `CanvasRenderingContext2D`.
  void save();

  /// Declared by `dart:html`. Use `void scale(num x, num y);` on `CanvasRenderingContext2D`.
  void scale(num x, num y);

  /// Declared by `dart:html`. Use `void scrollPathIntoView([ Path2D? path ]);` on `CanvasRenderingContext2D`.
  void scrollPathIntoView([ Path2D? path ]);

  /// Sets the color used inside shapes. `h` is in degrees, 0-360. `s`, `l` are in percent, 0-100. `a` is 0-1.
  void setFillColorHsl(int h, num s, num l, [ num a = 1, ]);

  /// Sets the color used inside shapes. `r`, `g`, `b` are 0-255, `a` is 0-1.
  void setFillColorRgb(int r, int g, int b, [ num a = 1, ]);

  /// Declared by `dart:html`. Use `void setLineDash(List<num> dash);` on `CanvasRenderingContext2D`.
  void setLineDash(List<num> dash);

  /// Sets the color used for stroking shapes. `h` is in degrees, 0-360. `s`, `l` are in percent, 0-100. `a` is 0-1.
  void setStrokeColorHsl(int h, num s, num l, [ num a = 1, ]);

  /// Sets the color used for stroking shapes. `r`, `g`, `b` are 0-255, `a` is 0-1.
  void setStrokeColorRgb(int r, int g, int b, [ num a = 1, ]);

  /// Declared by `dart:html`. Use `void setTransform(num a, num b, num c, num d, num e, num f,);` on `CanvasRenderingContext2D`.
  void setTransform(num a, num b, num c, num d, num e, num f,);

  /// Declared by `dart:html`. Use `num shadowBlur;` on `CanvasRenderingContext2D`.
  num shadowBlur;

  /// Declared by `dart:html`. Use `String shadowColor;` on `CanvasRenderingContext2D`.
  String shadowColor;

  /// Declared by `dart:html`. Use `num shadowOffsetX;` on `CanvasRenderingContext2D`.
  num shadowOffsetX;

  /// Declared by `dart:html`. Use `num shadowOffsetY;` on `CanvasRenderingContext2D`.
  num shadowOffsetY;

  /// Declared by `dart:html`. Use `void stroke([ Path2D? path ]);` on `CanvasRenderingContext2D`.
  void stroke([ Path2D? path ]);

  /// Declared by `dart:html`. Use `void strokeRect(num x, num y, num width, num height,);` on `CanvasRenderingContext2D`.
  void strokeRect(num x, num y, num width, num height,);

  /// Declared by `dart:html`. Use `Object? strokeStyle;` on `CanvasRenderingContext2D`.
  Object? strokeStyle;

  /// Declared by `dart:html`. Use `void strokeText(String text, num x, num y, [ num? maxWidth, ]);` on `CanvasRenderingContext2D`.
  void strokeText(String text, num x, num y, [ num? maxWidth, ]);

  /// Declared by `dart:html`. Use `String textAlign;` on `CanvasRenderingContext2D`.
  String textAlign;

  /// Declared by `dart:html`. Use `String textBaseline;` on `CanvasRenderingContext2D`.
  String textBaseline;

  /// Declared by `dart:html`. Use `void transform(num a, num b, num c, num d, num e, num f,);` on `CanvasRenderingContext2D`.
  void transform(num a, num b, num c, num d, num e, num f,);

  /// Declared by `dart:html`. Use `void translate(num x, num y);` on `CanvasRenderingContext2D`.
  void translate(num x, num y);

}
