import 'dart:svg';

/// Use `Angle` from `dart:svg` as a class type.
class Angle {

  /// Declared by `dart:svg`. Use `static const int SVG_ANGLETYPE_DEG;` on `Angle`.
  static const int SVG_ANGLETYPE_DEG;

  /// Declared by `dart:svg`. Use `static const int SVG_ANGLETYPE_GRAD;` on `Angle`.
  static const int SVG_ANGLETYPE_GRAD;

  /// Declared by `dart:svg`. Use `static const int SVG_ANGLETYPE_RAD;` on `Angle`.
  static const int SVG_ANGLETYPE_RAD;

  /// Declared by `dart:svg`. Use `static const int SVG_ANGLETYPE_UNKNOWN;` on `Angle`.
  static const int SVG_ANGLETYPE_UNKNOWN;

  /// Declared by `dart:svg`. Use `static const int SVG_ANGLETYPE_UNSPECIFIED;` on `Angle`.
  static const int SVG_ANGLETYPE_UNSPECIFIED;

  /// Declared by `dart:svg`. Use `void convertToSpecifiedUnits(int unitType);` on `Angle`.
  void convertToSpecifiedUnits(int unitType);

  /// Declared by `dart:svg`. Use `void newValueSpecifiedUnits(int unitType, num valueInSpecifiedUnits);` on `Angle`.
  void newValueSpecifiedUnits(int unitType, num valueInSpecifiedUnits);

  /// Declared by `dart:svg`. Use `int? unitType;` on `Angle`.
  int? unitType;

  /// Declared by `dart:svg`. Use `num? value;` on `Angle`.
  num? value;

  /// Declared by `dart:svg`. Use `String? valueAsString;` on `Angle`.
  String? valueAsString;

  /// Declared by `dart:svg`. Use `num? valueInSpecifiedUnits;` on `Angle`.
  num? valueInSpecifiedUnits;

}
