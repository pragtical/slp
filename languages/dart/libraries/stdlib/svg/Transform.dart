import 'dart:svg';

/// Use `Transform` from `dart:svg` as a class type.
class Transform {

  /// Declared by `dart:svg`. Use `static const int SVG_TRANSFORM_MATRIX;` on `Transform`.
  static const int SVG_TRANSFORM_MATRIX;

  /// Declared by `dart:svg`. Use `static const int SVG_TRANSFORM_ROTATE;` on `Transform`.
  static const int SVG_TRANSFORM_ROTATE;

  /// Declared by `dart:svg`. Use `static const int SVG_TRANSFORM_SCALE;` on `Transform`.
  static const int SVG_TRANSFORM_SCALE;

  /// Declared by `dart:svg`. Use `static const int SVG_TRANSFORM_SKEWX;` on `Transform`.
  static const int SVG_TRANSFORM_SKEWX;

  /// Declared by `dart:svg`. Use `static const int SVG_TRANSFORM_SKEWY;` on `Transform`.
  static const int SVG_TRANSFORM_SKEWY;

  /// Declared by `dart:svg`. Use `static const int SVG_TRANSFORM_TRANSLATE;` on `Transform`.
  static const int SVG_TRANSFORM_TRANSLATE;

  /// Declared by `dart:svg`. Use `static const int SVG_TRANSFORM_UNKNOWN;` on `Transform`.
  static const int SVG_TRANSFORM_UNKNOWN;

  /// Declared by `dart:svg`. Use `num? angle;` on `Transform`.
  num? angle;

  /// Declared by `dart:svg`. Use `Matrix? matrix;` on `Transform`.
  Matrix? matrix;

  /// Declared by `dart:svg`. Use `void setMatrix(Matrix matrix);` on `Transform`.
  void setMatrix(Matrix matrix);

  /// Declared by `dart:svg`. Use `void setRotate(num angle, num cx, num cy);` on `Transform`.
  void setRotate(num angle, num cx, num cy);

  /// Declared by `dart:svg`. Use `void setScale(num sx, num sy);` on `Transform`.
  void setScale(num sx, num sy);

  /// Declared by `dart:svg`. Use `void setSkewX(num angle);` on `Transform`.
  void setSkewX(num angle);

  /// Declared by `dart:svg`. Use `void setSkewY(num angle);` on `Transform`.
  void setSkewY(num angle);

  /// Declared by `dart:svg`. Use `void setTranslate(num tx, num ty);` on `Transform`.
  void setTranslate(num tx, num ty);

  /// Declared by `dart:svg`. Use `int? type;` on `Transform`.
  int? type;

}
