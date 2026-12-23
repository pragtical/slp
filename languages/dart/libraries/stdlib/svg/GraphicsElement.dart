import 'dart:svg';

/// Use `GraphicsElement` from `dart:svg` as a class type.
class GraphicsElement extends SvgElement implements Tests {

  /// Declared by `dart:svg`. Use `SvgElement? farthestViewportElement;` on `GraphicsElement`.
  SvgElement? farthestViewportElement;

  /// Declared by `dart:svg`. Use `Rect getBBox();` on `GraphicsElement`.
  Rect getBBox();

  /// Declared by `dart:svg`. Use `Matrix getCtm();` on `GraphicsElement`.
  Matrix getCtm();

  /// Declared by `dart:svg`. Use `Matrix getScreenCtm();` on `GraphicsElement`.
  Matrix getScreenCtm();

  /// Declared by `dart:svg`. Use `SvgElement? nearestViewportElement;` on `GraphicsElement`.
  SvgElement? nearestViewportElement;

  /// Declared by `dart:svg`. Use `StringList? requiredExtensions;` on `GraphicsElement`.
  StringList? requiredExtensions;

  /// Declared by `dart:svg`. Use `StringList? systemLanguage;` on `GraphicsElement`.
  StringList? systemLanguage;

  /// Declared by `dart:svg`. Use `AnimatedTransformList? transform;` on `GraphicsElement`.
  AnimatedTransformList? transform;

}
