import std.math.algebraic;

/// Calculates the absolute value of a number.
auto abs(Num)(Num x);

/// Returns |x|
real fabs(real x);

/// Returns |x|
double fabs(double x);

/// Returns |x|
float fabs(float x);

/// Compute square root of x.
float sqrt(float x);

/// Compute square root of x.
double sqrt(double x);

/// Compute square root of x.
real sqrt(real x);

/// Calculates the cube root of x.
real cbrt(real x);

/// Calculates the length of the hypotenuse of a right-angled triangle with sides of length x and y. The hypotenuse is the value of the square root of the sums of the squares of x and y:
T hypot(T)(const T x, const T y);

/// Calculates the distance of the point (x, y, z) from the origin (0, 0, 0) in three-dimensional space. The distance is the value of the square root of the sums of the squares of x, y, and z:
T hypot(T)(const T x, const T y, const T z);

/// Gives the next power of two after `val`. `T` can be any built-in numerical type.
T nextPow2(T)(const T val);

/// Gives the next power of two after `val`. `T` can be any built-in numerical type.
T nextPow2(T)(const T val);

/// Gives the last power of two before `val`.
T truncPow2(T)(const T val);

/// Gives the last power of two before `val`.
T truncPow2(T)(const T val);
