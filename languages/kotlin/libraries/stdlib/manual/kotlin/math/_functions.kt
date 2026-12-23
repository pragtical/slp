package kotlin.math

/** Returns the absolute value of the given value x. */
fun abs(x: Double): Double

/** Returns the absolute value of the given value x. */
fun abs(x: Float): Float

/** Returns the absolute value of the given value n. */
fun abs(n: Int): Int

/** Returns the absolute value of the given value n. */
fun abs(n: Long): Long

/** Computes the arc cosine of the value x; the returned value is an angle in the range from 0.0 to PI radians. */
fun acos(x: Double): Double

/** Computes the arc cosine of the value x; the returned value is an angle in the range from 0.0 to PI radians. */
fun acos(x: Float): Float

/** Use `acosh(x: Double)` to obtain `Double`. */
fun acosh(x: Double): Double

/** Computes the inverse hyperbolic cosine of the value x. */
fun acosh(x: Float): Float

/** Computes the arc sine of the value x; the returned value is an angle in the range from -PI/2 to PI/2 radians. */
fun asin(x: Double): Double

/** Computes the arc sine of the value x; the returned value is an angle in the range from -PI/2 to PI/2 radians. */
fun asin(x: Float): Float

/** Use `asinh(x: Double)` to obtain `Double`. */
fun asinh(x: Double): Double

/** Computes the inverse hyperbolic sine of the value x. */
fun asinh(x: Float): Float

/** Computes the arc tangent of the value x; the returned value is an angle in the range from -PI/2 to PI/2 radians. */
fun atan(x: Double): Double

/** Computes the arc tangent of the value x; the returned value is an angle in the range from -PI/2 to PI/2 radians. */
fun atan(x: Float): Float

/** Returns the angle theta of the polar coordinates (r, theta) that correspond to the rectangular coordinates (x, y) by computing the arc tangent of the value y / x; the returned value is an angle in the range from -PI to PI radians. */
fun atan2(y: Double, x: Double): Double

/** Returns the angle theta of the polar coordinates (r, theta) that correspond to the rectangular coordinates (x, y) by computing the arc tangent of the value y / x; the returned value is an angle in the range from -PI to PI radians. */
fun atan2(y: Float, x: Float): Float

/** Use `atanh(x: Double)` to obtain `Double`. */
fun atanh(x: Double): Double

/** Computes the inverse hyperbolic tangent of the value x. */
fun atanh(x: Float): Float

/** Returns the cube root of x. For any x, cbrt(-x) == -cbrt(x); that is, the cube root of a negative value is the negative of the cube root of that value's magnitude. */
fun cbrt(x: Double): Double

/** Returns the cube root of x. For any x, cbrt(-x) == -cbrt(x); that is, the cube root of a negative value is the negative of the cube root of that value's magnitude. */
fun cbrt(x: Float): Float

/** Rounds the given value x to an integer towards positive infinity. */
fun ceil(x: Double): Double

/** Rounds the given value x to an integer towards positive infinity. */
fun ceil(x: Float): Float

/** Computes the cosine of the angle x given in radians. */
fun cos(x: Double): Double

/** Computes the cosine of the angle x given in radians. */
fun cos(x: Float): Float

/** Use `cosh(x: Double)` to obtain `Double`. */
fun cosh(x: Double): Double

/** Computes the hyperbolic cosine of the value x. */
fun cosh(x: Float): Float

/** Base of the natural logarithms, approximately 2.71828. */
val E: Double

/** Computes Euler's number e raised to the power of the value x. */
fun exp(x: Double): Double

/** Computes Euler's number e raised to the power of the value x. */
fun exp(x: Float): Float

/** Computes exp(x) - 1. */
fun expm1(x: Double): Double

/** Computes exp(x) - 1. */
fun expm1(x: Float): Float

/** Rounds the given value x to an integer towards negative infinity. */
fun floor(x: Double): Double

/** Rounds the given value x to an integer towards negative infinity. */
fun floor(x: Float): Float

/** Computes sqrt(x^2 + y^2) without intermediate overflow or underflow. */
fun hypot(x: Double, y: Double): Double

/** Computes sqrt(x^2 + y^2) without intermediate overflow or underflow. */
fun hypot(x: Float, y: Float): Float

/** Computes the natural logarithm (base E) of the value x. */
fun ln(x: Double): Double

/** Computes the natural logarithm (base E) of the value x. */
fun ln(x: Float): Float

/** Computes ln(x + 1). */
fun ln1p(x: Double): Double

/** Computes ln(x + 1). */
fun ln1p(x: Float): Float

/** Computes the logarithm of the value x to the given base. */
fun log(x: Double, base: Double): Double

/** Computes the logarithm of the value x to the given base. */
fun log(x: Float, base: Float): Float

/** Computes the common logarithm (base 10) of the value x. */
fun log10(x: Double): Double

/** Computes the common logarithm (base 10) of the value x. */
fun log10(x: Float): Float

/** Computes the binary logarithm (base 2) of the value x. */
fun log2(x: Double): Double

/** Computes the binary logarithm (base 2) of the value x. */
fun log2(x: Float): Float

/** Use `max(a: UInt, b: UInt)` to obtain `UInt`. */
fun max(a: UInt, b: UInt): UInt

/** Returns the greater of two values. */
fun max(a: ULong, b: ULong): ULong

/** Returns the greater of two values. */
fun max(a: Double, b: Double): Double

/** Returns the greater of two values. */
fun max(a: Float, b: Float): Float

/** Returns the greater of two values. */
fun max(a: Int, b: Int): Int

/** Returns the greater of two values. */
fun max(a: Long, b: Long): Long

/** Use `min(a: UInt, b: UInt)` to obtain `UInt`. */
fun min(a: UInt, b: UInt): UInt

/** Returns the smaller of two values. */
fun min(a: ULong, b: ULong): ULong

/** Returns the smaller of two values. */
fun min(a: Double, b: Double): Double

/** Returns the smaller of two values. */
fun min(a: Float, b: Float): Float

/** Returns the smaller of two values. */
fun min(a: Int, b: Int): Int

/** Returns the smaller of two values. */
fun min(a: Long, b: Long): Long

/** Ratio of the circumference of a circle to its diameter, approximately 3.14159. */
val PI: Double

/** Rounds the given value x towards the closest integer with ties rounded towards even integer. */
fun round(x: Double): Double

/** Rounds the given value x towards the closest integer with ties rounded towards even integer. */
fun round(x: Float): Float

/** Returns the sign of the given value x: */
fun sign(x: Double): Double

/** Returns the sign of the given value x: */
fun sign(x: Float): Float

/** Computes the sine of the angle x given in radians. */
fun sin(x: Double): Double

/** Computes the sine of the angle x given in radians. */
fun sin(x: Float): Float

/** Use `sinh(x: Double)` to obtain `Double`. */
fun sinh(x: Double): Double

/** Computes the hyperbolic sine of the value x. */
fun sinh(x: Float): Float

/** Computes the positive square root of the value x. */
fun sqrt(x: Double): Double

/** Computes the positive square root of the value x. */
fun sqrt(x: Float): Float

/** Computes the tangent of the angle x given in radians. */
fun tan(x: Double): Double

/** Computes the tangent of the angle x given in radians. */
fun tan(x: Float): Float

/** Use `tanh(x: Double)` to obtain `Double`. */
fun tanh(x: Double): Double

/** Computes the hyperbolic tangent of the value x. */
fun tanh(x: Float): Float

/** Ratio of the circumference of a circle to its radius, equals 2 times PI or approximately 6.28319. */
val TAU: Double

/** Rounds the given value x to an integer towards zero. */
fun truncate(x: Double): Double

/** Rounds the given value x to an integer towards zero. */
fun truncate(x: Float): Float
