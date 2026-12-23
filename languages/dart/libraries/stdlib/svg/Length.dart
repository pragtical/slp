import 'dart:svg';

/// Use `Length` from `dart:svg` as a class type.
class Length {

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_CM;` on `Length`.
  static const int SVG_LENGTHTYPE_CM;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_EMS;` on `Length`.
  static const int SVG_LENGTHTYPE_EMS;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_EXS;` on `Length`.
  static const int SVG_LENGTHTYPE_EXS;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_IN;` on `Length`.
  static const int SVG_LENGTHTYPE_IN;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_MM;` on `Length`.
  static const int SVG_LENGTHTYPE_MM;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_NUMBER;` on `Length`.
  static const int SVG_LENGTHTYPE_NUMBER;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_PC;` on `Length`.
  static const int SVG_LENGTHTYPE_PC;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_PERCENTAGE;` on `Length`.
  static const int SVG_LENGTHTYPE_PERCENTAGE;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_PT;` on `Length`.
  static const int SVG_LENGTHTYPE_PT;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_PX;` on `Length`.
  static const int SVG_LENGTHTYPE_PX;

  /// Declared by `dart:svg`. Use `static const int SVG_LENGTHTYPE_UNKNOWN;` on `Length`.
  static const int SVG_LENGTHTYPE_UNKNOWN;

  /// Declared by `dart:svg`. Use `void convertToSpecifiedUnits(int unitType);` on `Length`.
  void convertToSpecifiedUnits(int unitType);

  /// Declared by `dart:svg`. Use `void newValueSpecifiedUnits(int unitType, num valueInSpecifiedUnits);` on `Length`.
  void newValueSpecifiedUnits(int unitType, num valueInSpecifiedUnits);

  /// Declared by `dart:svg`. Use `int? unitType;` on `Length`.
  int? unitType;

  /// Declared by `dart:svg`. Use `num? value;` on `Length`.
  num? value;

  /// Declared by `dart:svg`. Use `String? valueAsString;` on `Length`.
  String? valueAsString;

  /// Declared by `dart:svg`. Use `num? valueInSpecifiedUnits;` on `Length`.
  num? valueInSpecifiedUnits;

}
