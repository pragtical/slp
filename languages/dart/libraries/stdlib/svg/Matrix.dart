import 'dart:svg';

/// Use `Matrix` from `dart:svg` as a class type.
class Matrix {

  /// Declared by `dart:svg`. Use `num? a;` on `Matrix`.
  num? a;

  /// Declared by `dart:svg`. Use `num? b;` on `Matrix`.
  num? b;

  /// Declared by `dart:svg`. Use `num? c;` on `Matrix`.
  num? c;

  /// Declared by `dart:svg`. Use `num? d;` on `Matrix`.
  num? d;

  /// Declared by `dart:svg`. Use `num? e;` on `Matrix`.
  num? e;

  /// Declared by `dart:svg`. Use `num? f;` on `Matrix`.
  num? f;

  /// Declared by `dart:svg`. Use `Matrix flipX();` on `Matrix`.
  Matrix flipX();

  /// Declared by `dart:svg`. Use `Matrix flipY();` on `Matrix`.
  Matrix flipY();

  /// Declared by `dart:svg`. Use `Matrix inverse();` on `Matrix`.
  Matrix inverse();

  /// Declared by `dart:svg`. Use `Matrix multiply(Matrix secondMatrix);` on `Matrix`.
  Matrix multiply(Matrix secondMatrix);

  /// Declared by `dart:svg`. Use `Matrix rotate(num angle);` on `Matrix`.
  Matrix rotate(num angle);

  /// Declared by `dart:svg`. Use `Matrix rotateFromVector(num x, num y);` on `Matrix`.
  Matrix rotateFromVector(num x, num y);

  /// Declared by `dart:svg`. Use `Matrix scale(num scaleFactor);` on `Matrix`.
  Matrix scale(num scaleFactor);

  /// Declared by `dart:svg`. Use `Matrix scaleNonUniform(num scaleFactorX, num scaleFactorY);` on `Matrix`.
  Matrix scaleNonUniform(num scaleFactorX, num scaleFactorY);

  /// Declared by `dart:svg`. Use `Matrix skewX(num angle);` on `Matrix`.
  Matrix skewX(num angle);

  /// Declared by `dart:svg`. Use `Matrix skewY(num angle);` on `Matrix`.
  Matrix skewY(num angle);

  /// Declared by `dart:svg`. Use `Matrix translate(num x, num y);` on `Matrix`.
  Matrix translate(num x, num y);

}
