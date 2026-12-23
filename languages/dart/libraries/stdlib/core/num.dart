/// An integer or floating-point number.
///
/// It is a compile-time error for any type other than int or double to attempt to extend or implement `num`.
class num implements Comparable {

  /// The absolute value of this number.
  ///
  /// The absolute value is the value itself, if the value is non-negative, and `-value` if the value is negative.
  num abs();

  /// The least integer no smaller than `this`.
  ///
  /// Rounds fractional values towards positive infinity.
  int ceil();

  /// Returns the least double integer value no smaller than `this`.
  ///
  /// If this is already an integer valued double, including `-0.0`, or it is a non-finite double value, the value is returned unmodified.
  double ceilToDouble();

  /// Returns this num clamped to be in the range `lowerLimit`-`upperLimit`.
  ///
  /// The comparison is done using compareTo and therefore takes `-0.0` into account. This also implies that double.nan is treated as the maximal double value.
  num clamp(num lowerLimit, num upperLimit);

  /// Compares this to `other`.
  ///
  /// Returns a negative number if `this` is less than `other`, zero if they are equal, and a positive number if `this` is greater than `other`.
  int compareTo(num other);

  /// The greatest integer no greater than this number.
  ///
  /// Rounds fractional values towards negative infinity.
  int floor();

  /// Returns the greatest double integer value no greater than `this`.
  ///
  /// If this is already an integer valued double, including `-0.0`, or it is a non-finite double value, the value is returned unmodified.
  double floorToDouble();

  /// Returns a hash code for a numerical value.
  ///
  /// The hash code is compatible with equality. It returns the same value for an int and a double with the same numerical value, and therefore the same value for the doubles zero and minus zero.
  int hashCode;

  /// Whether this number is finite.
  ///
  /// The only non-finite numbers are NaN values, positive infinity, and negative infinity. All integers are finite.
  bool isFinite;

  /// Whether this number is positive infinity or negative infinity.
  ///
  /// Only satisfied by double.infinity and double.negativeInfinity.
  bool isInfinite;

  /// Whether this number is a Not-a-Number value.
  ///
  /// Is `true` if this number is the double.nan value or any other of the possible double NaN values. Is `false` if this number is an integer, a finite double or an infinite double (double.infinity or double.negativeInfinity).
  bool isNaN;

  /// Whether this number is negative.
  ///
  /// A number is negative if it's smaller than zero, or if it is the double `-0.0`. This precludes a NaN value like double.nan from being negative.
  bool isNegative;

  /// Euclidean modulo of this number by `other`.
  ///
  /// Returns the remainder of the Euclidean division. The Euclidean division of two integers `a` and `b` yields two integers `q` and `r` such that `a == b * q + r` and `0 <= r < b.abs()`.
  num operator %(num other);

  /// Multiplies this number by `other`.
  ///
  /// The result is an int, as described by int.*, if both this number and `other` are integers, otherwise the result is a double.
  num operator *(num other);

  /// Adds `other` to this number.
  ///
  /// The result is an int, as described by int.+, if both this number and `other` is an integer, otherwise the result is a double.
  num operator +(num other);

  /// Subtracts `other` from this number.
  ///
  /// The result is an int, as described by int.-, if both this number and `other` is an integer, otherwise the result is a double.
  num operator -(num other);

  /// Divides this number by `other`.
  double operator /(num other);

  /// Whether this number is numerically smaller than `other`.
  ///
  /// Returns `true` if this number is smaller than `other`. Returns `false` if this number is greater than or equal to `other` or if either value is a NaN value like double.nan.
  bool operator <(num other);

  /// Whether this number is numerically smaller than or equal to `other`.
  ///
  /// Returns `true` if this number is smaller than or equal to `other`. Returns `false` if this number is greater than `other` or if either value is a NaN value like double.nan.
  bool operator <=(num other);

  /// Test whether this value is numerically equal to `other`.
  ///
  /// If both operands are doubles, they are equal if they have the same representation, except that:
  bool operator ==(Object other);

  /// Whether this number is numerically greater than `other`.
  ///
  /// Returns `true` if this number is greater than `other`. Returns `false` if this number is smaller than or equal to `other` or if either value is a NaN value like double.nan.
  bool operator >(-param-other">num other);

  /// Whether this number is numerically greater than or equal to `other`.
  ///
  /// Returns `true` if this number is greater than or equal to `other`. Returns `false` if this number is smaller than `other` or if either value is a NaN value like double.nan.
  bool operator >=(=-param-other">num other);

  /// The negation of this value.
  ///
  /// The negation of a number is a number of the same kind (`int` or `double`) representing the negation of the numbers numerical value (the result of subtracting the number from zero), if that value exists.
  num operator unary-();

  /// Truncating division operator.
  ///
  /// Performs truncating division of this number by `other`. Truncating division is division where a fractional result is converted to an integer by rounding towards zero.
  int operator ~/(num other);

  /// Parses a string containing a number literal into a number.
  ///
  /// The method first tries to read the `input` as integer (similar to int.parse without a radix). If that fails, it tries to parse the `input` as a double (similar to double.parse). If that fails, too, it throws a FormatException.
  static num parse(String input, [ @deprecated num onError( String input )? ]);

  /// The remainder of the truncating division of `this` by `other`.
  ///
  /// The result `r` of this operation satisfies: `this == (this ~/ other) * other + r`. As a consequence, the remainder `r` has the same sign as the dividend `this`.
  num remainder(num other);

  /// The integer closest to this number.
  ///
  /// Rounds away from zero when there is no closest integer: `(3.5).round() == 4` and `(-3.5).round() == -4`.
  int round();

  /// The double integer value closest to this value.
  ///
  /// Rounds away from zero when there is no closest integer: `(3.5).roundToDouble() == 4` and `(-3.5).roundToDouble() == -4`.
  double roundToDouble();

  /// Negative one, zero or positive one depending on the sign and numerical value of this number.
  ///
  /// The value minus one if this number is less than zero, plus one if this number is greater than zero, and zero if this number is equal to zero.
  num sign;

  /// This number as a double.
  ///
  /// If an integer number is not precisely representable as a double, an approximation is returned.
  double toDouble();

  /// Truncates this num to an integer and returns the result as an int.
  ///
  /// Equivalent to truncate.
  int toInt();

  /// The shortest string that correctly represents this number.
  ///
  /// All doubles in the range `10^-6` (inclusive) to `10^21` (exclusive) are converted to their decimal representation with at least one digit after the decimal point. For all other doubles, except for special values like `NaN` or `Infinity`, this method returns an exponential representation (see toStringAsExponential).
  String toString();

  /// An exponential string-representation of this number.
  ///
  /// Converts this number to a double before computing the string representation.
  String toStringAsExponential([ int? fractionDigits ]);

  /// A decimal-point string-representation of this number.
  ///
  /// Converts this number to a double before computing the string representation, as by toDouble.
  String toStringAsFixed(int fractionDigits);

  /// A string representation with `precision` significant digits.
  ///
  /// Converts this number to a double and returns a string representation of that value with exactly `precision` significant digits.
  String toStringAsPrecision(int precision);

  /// The integer obtained by discarding any fractional digits from `this`.
  ///
  /// Rounds fractional values towards zero.
  int truncate();

  /// Returns the double integer value obtained by discarding any fractional digits from the double value of `this`.
  ///
  /// If this is already an integer valued double, including `-0.0`, or it is a non-finite double value, the value is returned unmodified.
  double truncateToDouble();

  /// Parses a string containing a number literal into a number.
  ///
  /// Like parse, except that this function returns `null` for invalid inputs instead of throwing.
  static num? tryParse(String input);

}
