/// A double-precision floating point number.
///
/// Representation of Dart doubles containing double specific constants and operations and specializations of operations inherited from num. Dart doubles are 64-bit floating-point numbers as specified in the IEEE 754 standard.
class double extends num {

  /// The absolute value of this number.
  ///
  /// The absolute value is the value itself, if the value is non-negative, and `-value` if the value is negative.
  double abs();

  /// Returns the least integer that is not smaller than this number.
  ///
  /// Rounds the number towards infinity.
  int ceil();

  /// Returns the least integer double value no smaller than `this`.
  ///
  /// If this is already an integer valued double, including `-0.0`, or it is not a finite value, the value is returned unmodified.
  double ceilToDouble();

  /// Returns the greatest integer no greater than this number.
  ///
  /// Rounds the number towards negative infinity.
  int floor();

  /// Returns the greatest integer double value no greater than `this`.
  ///
  /// If this is already an integer valued double, including `-0.0`, or it is not a finite value, the value is returned unmodified.
  double floorToDouble();

  /// Declared by `dart:core`. Use `static const double infinity;` on `double`.
  static const double infinity;

  /// Declared by `dart:core`. Use `static const double maxFinite;` on `double`.
  static const double maxFinite;

  /// Declared by `dart:core`. Use `static const double minPositive;` on `double`.
  static const double minPositive;

  /// A Not-a-Number (NaN) value of type double.
  ///
  /// NaN represents the result of a floating-point operation that has no meaningful numeric value, for example `double.infinity - double.infinity`.
  static const double nan;

  /// Declared by `dart:core`. Use `static const double negativeInfinity;` on `double`.
  static const double negativeInfinity;

  /// Euclidean modulo of this number by `other`.
  ///
  /// Returns the remainder of the Euclidean division. The Euclidean division of two integers `a` and `b` yields two integers `q` and `r` such that `a == b * q + r` and `0 <= r < b.abs()`.
  double operator %(num other);

  /// Multiplies this number by `other`.
  ///
  /// The result is an int, as described by int.*, if both this number and `other` are integers, otherwise the result is a double.
  double operator *(num other);

  /// Adds `other` to this number.
  ///
  /// The result is an int, as described by int.+, if both this number and `other` is an integer, otherwise the result is a double.
  double operator +(num other);

  /// Subtracts `other` from this number.
  ///
  /// The result is an int, as described by int.-, if both this number and `other` is an integer, otherwise the result is a double.
  double operator -(num other);

  /// Divides this number by `other`.
  double operator /(num other);

  /// Subtracts `other` from this number.
  ///
  /// The result is an int, as described by int.-, if both this number and `other` is an integer, otherwise the result is a double.
  double operator unary-();

  /// Truncating division operator.
  ///
  /// Performs truncating division of this number by `other`. Truncating division is division where a fractional result is converted to an integer by rounding towards zero.
  int operator ~/(num other);

  /// Parse `source` as a double literal and return its value.
  ///
  /// Accepts an optional sign (`+` or `-`) followed by either the characters "Infinity", the characters "NaN" or a floating-point representation. A floating-point representation is composed of a mantissa and an optional exponent part. The mantissa is either a decimal point (`.`) followed by a sequence of (decimal) digits, or a sequence of digits optionally followed by a decimal point and optionally more digits. The (optional) exponent part consists of the character "e" or "E", an optional sign, and one or more digits. The `source` must not be `null`.
  static double parse(String source);

  /// The remainder of the truncating division of `this` by `other`.
  ///
  /// The result `r` of this operation satisfies: `this == (this ~/ other) * other + r`. As a consequence, the remainder `r` has the same sign as the dividend `this`.
  double remainder(num other);

  /// Returns the integer closest to this number.
  ///
  /// Rounds away from zero when there is no closest integer: `(3.5).round() == 4` and `(-3.5).round() == -4`.
  int round();

  /// Returns the integer double value closest to `this`.
  ///
  /// Rounds away from zero when there is no closest integer: `(3.5).roundToDouble() == 4` and `(-3.5).roundToDouble() == -4`.
  double roundToDouble();

  /// The sign of the double's numerical value.
  ///
  /// Returns -1.0 if the value is less than zero, +1.0 if the value is greater than zero, and the value itself if it is -0.0, 0.0 or NaN.
  double sign;

  /// Provide a representation of this double value.
  ///
  /// The representation is a number literal such that the closest double value to the representation's mathematical value is this double.
  String toString();

  /// Returns the integer obtained by discarding any fractional part of this number.
  ///
  /// Rounds the number towards zero.
  int truncate();

  /// Returns the integer double value obtained by discarding any fractional digits from `this`.
  ///
  /// If this is already an integer valued double, including `-0.0`, or it is not a finite value, the value is returned unmodified.
  double truncateToDouble();

  /// Parse `source` as a double literal and return its value.
  ///
  /// Like parse, except that this function returns `null` for invalid inputs instead of throwing.
  static double? tryParse(String source);

}
