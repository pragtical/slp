/// Mathematical constants and functions, plus a random number generator.
///
/// To use this library in your code:
library math;

import 'dart:math';

/// Converts `x` to a double and returns its arc cosine in radians.
///
/// Returns a value in the range 0..PI, or NaN if `x` is outside the range -1..1.
double acos(num x);

/// Converts `x` to a double and returns its arc sine in radians.
///
/// Returns a value in the range -PI/2..PI/2, or NaN if `x` is outside the range -1..1.
double asin(num x);

/// Converts `x` to a double and returns its arc tangent in radians.
///
/// Returns a value in the range -PI/2..PI/2, or NaN if `x` is NaN.
double atan(num x);

/// A variant of atan.
///
/// Converts both arguments to doubles.
double atan2(num a, num b);

/// Converts `radians` to a double and returns the cosine of the value.
///
/// If `radians` is not a finite number, the result is NaN.
double cos(num radians);

/// Base of the natural logarithms.
///
/// Typically written as "e".
const double e;

/// Converts `x` to a double and returns the natural exponent, e, to the power `x`.
///
/// Returns NaN if `x` is NaN.
double exp(num x);

/// Natural logarithm of 2.
///
/// The natural logarithm of 2 is the number such that `pow(E, LN2) == 2`. This value is not exact, but it is the closest representable double to the exact mathematical value.
const double ln2;

/// Natural logarithm of 10.
///
/// The natural logarithm of 10 is the number such that `pow(E, LN10) == 10`. This value is not exact, but it is the closest representable double to the exact mathematical value.
const double ln10;

/// Converts `x` to a double and returns the natural logarithm of the value.
///
/// Returns negative infinity if `x` is equal to zero. Returns NaN if `x` is NaN or less than zero.
double log(num x);

/// Base-2 logarithm of e.
const double log2e;

/// Base-10 logarithm of e.
const double log10e;

/// Returns the larger of two numbers.
///
/// Returns NaN if either argument is NaN. The larger of `-0.0` and `0.0` is `0.0`. If the arguments are otherwise equal (including int and doubles with the same mathematical value) then it is unspecified which of the two arguments is returned.
T max<T extends num>(T a, T b);

/// Returns the lesser of two numbers.
///
/// Returns NaN if either argument is NaN. The lesser of `-0.0` and `0.0` is `-0.0`. If the arguments are otherwise equal (including int and doubles with the same mathematical value) then it is unspecified which of the two arguments is returned.
T min<T extends num>(T a, T b);

/// The PI constant.
const double pi;

/// Returns `x` to the power of `exponent`.
///
/// If `x` is an int and `exponent` is a non-negative int, the result is an int, otherwise both arguments are converted to doubles first, and the result is a double.
num pow(num x, num exponent);

/// Converts `radians` to a double and returns the sine of the value.
///
/// If `radians` is not a finite number, the result is NaN.
double sin(num radians);

/// Converts `x` to a double and returns the positive square root of the value.
///
/// Returns -0.0 if `x` is -0.0, and NaN if `x` is otherwise negative or NaN.
double sqrt(num x);

/// Square root of 1/2.
const double sqrt1_2;

/// Square root of 2.
const double sqrt2;

/// Converts `radians` to a double and returns the tangent of the value.
///
/// The tangent function is equivalent to `sin(radians)/cos(radians)` and may be infinite (positive or negative) when `cos(radians)` is equal to zero. If `radians` is not a finite number, the result is NaN.
double tan(num radians);
