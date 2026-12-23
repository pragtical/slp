import std.math.rounding;

/// Returns the value of x rounded upward to the next integer (toward positive infinity).
real ceil(real x);

/// Returns the value of x rounded upward to the next integer (toward positive infinity).
double ceil(double x);

/// Returns the value of x rounded upward to the next integer (toward positive infinity).
float ceil(float x);

/// Returns the value of x rounded downward to the next integer (toward negative infinity).
real floor(real x);

/// Returns the value of x rounded downward to the next integer (toward negative infinity).
double floor(double x);

/// Returns the value of x rounded downward to the next integer (toward negative infinity).
float floor(float x);

/// Rounds x to the nearest integer value, using the current rounding mode.
real nearbyint(real x);

/// Rounds x to the nearest integer value, using the current rounding mode.
real rint(real x);

/// Rounds x to the nearest integer value, using the current rounding mode.
double rint(double x);

/// Rounds x to the nearest integer value, using the current rounding mode.
float rint(float x);

/// Rounds x to the nearest integer value, using the current rounding mode.
long lrint(real x);

/// Rounds x to the nearest integer, with halfway cases rounded away from zero regardless of the current rounding mode.
auto round(T)(T x);

/// Rounds x to the nearest integer, with halfway cases rounded away from zero regardless of the current rounding mode.
real round(T)(auto ref T x);

/// Return the value of x rounded to the nearest integer.
long lround(real x);

/// Rounds x toward zero, also known as "chop" rounding.
auto trunc(T)(T x);

/// Rounds x toward zero, also known as "chop" rounding.
real trunc(T)(auto ref T x);

/// Returns x rounded to a long value using the current rounding mode. If the integer value of x is greater than long.max, the result is indeterminate.
long rndtol(real x);

/// Returns x rounded to a long value using the current rounding mode. If the integer value of x is greater than long.max, the result is indeterminate.
long rndtol(double x);

/// Returns x rounded to a long value using the current rounding mode. If the integer value of x is greater than long.max, the result is indeterminate.
long rndtol(float x);
/// Round down toward negative infinity to the largest integral value no greater than the input.
T floorImpl(T)(const T x);
