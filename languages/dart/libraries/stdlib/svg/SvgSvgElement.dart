import 'dart:svg';

/// Use `SvgSvgElement` from `dart:svg` as a class type.
class SvgSvgElement extends GraphicsElement implements FitToViewBox, ZoomAndPan {

  /// Declared by `dart:svg`. Use `SvgSvgElement();` on `SvgSvgElement`.
  SvgSvgElement();

  /// Declared by `dart:svg`. Use `bool animationsPaused();` on `SvgSvgElement`.
  bool animationsPaused();

  /// Declared by `dart:svg`. Use `bool checkEnclosure(SvgElement element, Rect rect);` on `SvgSvgElement`.
  bool checkEnclosure(SvgElement element, Rect rect);

  /// Declared by `dart:svg`. Use `bool checkIntersection(SvgElement element, Rect rect);` on `SvgSvgElement`.
  bool checkIntersection(SvgElement element, Rect rect);

  /// Declared by `dart:svg`. Use `Angle createSvgAngle();` on `SvgSvgElement`.
  Angle createSvgAngle();

  /// Declared by `dart:svg`. Use `Length createSvgLength();` on `SvgSvgElement`.
  Length createSvgLength();

  /// Declared by `dart:svg`. Use `Matrix createSvgMatrix();` on `SvgSvgElement`.
  Matrix createSvgMatrix();

  /// Declared by `dart:svg`. Use `Number createSvgNumber();` on `SvgSvgElement`.
  Number createSvgNumber();

  /// Declared by `dart:svg`. Use `Point createSvgPoint();` on `SvgSvgElement`.
  Point createSvgPoint();

  /// Declared by `dart:svg`. Use `Rect createSvgRect();` on `SvgSvgElement`.
  Rect createSvgRect();

  /// Declared by `dart:svg`. Use `Transform createSvgTransform();` on `SvgSvgElement`.
  Transform createSvgTransform();

  /// Declared by `dart:svg`. Use `Transform createSvgTransformFromMatrix(Matrix matrix);` on `SvgSvgElement`.
  Transform createSvgTransformFromMatrix(Matrix matrix);

  /// Declared by `dart:svg`. Use `num? currentScale;` on `SvgSvgElement`.
  num? currentScale;

  /// Declared by `dart:svg`. Use `Point? currentTranslate;` on `SvgSvgElement`.
  Point? currentTranslate;

  /// Declared by `dart:svg`. Use `void deselectAll();` on `SvgSvgElement`.
  void deselectAll();

  /// Declared by `dart:svg`. Use `void forceRedraw();` on `SvgSvgElement`.
  void forceRedraw();

  /// Declared by `dart:svg`. Use `double getCurrentTime();` on `SvgSvgElement`.
  double getCurrentTime();

  /// Declared by `dart:svg`. Use `Element getElementById(String elementId);` on `SvgSvgElement`.
  Element getElementById(String elementId);

  /// Declared by `dart:svg`. Use `List<Node> getEnclosureList(Rect rect, SvgElement? referenceElement);` on `SvgSvgElement`.
  List<Node> getEnclosureList(Rect rect, SvgElement? referenceElement);

  /// Declared by `dart:svg`. Use `List<Node> getIntersectionList(Rect rect, SvgElement? referenceElement);` on `SvgSvgElement`.
  List<Node> getIntersectionList(Rect rect, SvgElement? referenceElement);

  /// Declared by `dart:svg`. Use `AnimatedLength? height;` on `SvgSvgElement`.
  AnimatedLength? height;

  /// Declared by `dart:svg`. Use `void pauseAnimations();` on `SvgSvgElement`.
  void pauseAnimations();

  /// Declared by `dart:svg`. Use `AnimatedPreserveAspectRatio? preserveAspectRatio;` on `SvgSvgElement`.
  AnimatedPreserveAspectRatio? preserveAspectRatio;

  /// Declared by `dart:svg`. Use `void setCurrentTime(num seconds);` on `SvgSvgElement`.
  void setCurrentTime(num seconds);

  /// Declared by `dart:svg`. Use `int suspendRedraw(int maxWaitMilliseconds);` on `SvgSvgElement`.
  int suspendRedraw(int maxWaitMilliseconds);

  /// Declared by `dart:svg`. Use `void unpauseAnimations();` on `SvgSvgElement`.
  void unpauseAnimations();

  /// Declared by `dart:svg`. Use `void unsuspendRedraw(int suspendHandleId);` on `SvgSvgElement`.
  void unsuspendRedraw(int suspendHandleId);

  /// Declared by `dart:svg`. Use `void unsuspendRedrawAll();` on `SvgSvgElement`.
  void unsuspendRedrawAll();

  /// Declared by `dart:svg`. Use `AnimatedRect? viewBox;` on `SvgSvgElement`.
  AnimatedRect? viewBox;

  /// Declared by `dart:svg`. Use `AnimatedLength? width;` on `SvgSvgElement`.
  AnimatedLength? width;

  /// Declared by `dart:svg`. Use `AnimatedLength? x;` on `SvgSvgElement`.
  AnimatedLength? x;

  /// Declared by `dart:svg`. Use `AnimatedLength? y;` on `SvgSvgElement`.
  AnimatedLength? y;

  /// Declared by `dart:svg`. Use `int? zoomAndPan;` on `SvgSvgElement`.
  int? zoomAndPan;

}
