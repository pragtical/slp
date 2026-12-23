import std.math.operations;

/// Create a quiet `NaN`, storing an integer inside the payload.
real NaN(ulong payload);

/// Extract an integral payload from a `NaN`.
ulong getNaNPayload(real x);

/// Calculate the next largest floating point value after x.
real nextUp(real x);

/// Calculate the next largest floating point value after x.
double nextUp(double x);

/// Calculate the next largest floating point value after x.
float nextUp(float x);

/// Calculate the next smallest floating point value before x.
real nextDown(real x);

/// Calculate the next smallest floating point value before x.
double nextDown(double x);

/// Calculate the next smallest floating point value before x.
float nextDown(float x);

/// Calculates the next representable value after x in the direction of y.
T nextafter(T)(const T x, const T y);

/// Returns the positive difference between x and y.
real fdim(real x, real y);

/// Returns the larger of `x` and `y`.
F fmax(F)(const F x, const F y);

/// Returns the smaller of `x` and `y`.
F fmin(F)(const F x, const F y);

/// Returns (x * y) + z, rounding only once according to the current rounding mode.
real fma(real x, real y, real z);

/// To what precision is x equal to y?
int feqrel(X)(const X x, const X y);
/// Compare floating-point inputs using an error tolerance to allow for rounding.
bool approxEqual(T, U, V)(T value, U reference, V maxRelDiff = 1e-2, V maxAbsDiff = 1e-5);

/// Computes whether two values are approximately equal, admitting a maximum relative difference, and a maximum absolute difference.
bool isClose(T, U, V = CommonType!(FloatingPointBaseType!T,FloatingPointBaseType!U));

/// Defines a total order on all floating-point numbers.
int cmp(T)(const(T) x, const(T) y);
/// Inspect the sign, exponent and significand fields of a floating-point value through their binary representation.
struct FloatingPointBitpattern(T);
