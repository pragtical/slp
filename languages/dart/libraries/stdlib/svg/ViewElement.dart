import 'dart:svg';

/// Use `ViewElement` from `dart:svg` as a class type.
class ViewElement extends SvgElement implements FitToViewBox, ZoomAndPan {

  /// Declared by `dart:svg`. Use `ViewElement();` on `ViewElement`.
  ViewElement();

  /// Declared by `dart:svg`. Use `AnimatedPreserveAspectRatio? preserveAspectRatio;` on `ViewElement`.
  AnimatedPreserveAspectRatio? preserveAspectRatio;

  /// Declared by `dart:svg`. Use `AnimatedRect? viewBox;` on `ViewElement`.
  AnimatedRect? viewBox;

  /// Declared by `dart:svg`. Use `int? zoomAndPan;` on `ViewElement`.
  int? zoomAndPan;

}
