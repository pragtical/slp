/**
 * The class `Math` contains methods for performing basic numeric operations such as the elementary exponential, logarithm, square root, and trigonometric functions.
 */
public class Math {

  /**
   * The `double` value that is closer than any other to e, the base of the natural logarithms.
   */
  public static final double E;

  /**
   * The `double` value that is closer than any other to pi (&pi;), the ratio of the circumference of a circle to its diameter.
   */
  public static final double PI;

  /**
   * The `double` value that is closer than any other to tau (&tau;), the ratio of the circumference of a circle to its radius.
   */
  public static final double TAU;

  /**
   * Returns the trigonometric sine of an angle.
   * @param a an angle, in radians.
   * @return the sine of the argument.
   */
  public static double sin(double a);

  /**
   * Returns the trigonometric cosine of an angle.
   * @param a an angle, in radians.
   * @return the cosine of the argument.
   */
  public static double cos(double a);

  /**
   * Returns the trigonometric tangent of an angle.
   * @param a an angle, in radians.
   * @return the tangent of the argument.
   */
  public static double tan(double a);

  /**
   * Returns the arc sine of a value; the returned angle is in the range −pi/2 through pi/2.
   * @param a the value whose arc sine is to be returned.
   * @return the arc sine of the argument.
   */
  public static double asin(double a);

  /**
   * Returns the arc cosine of a value; the returned angle is in the range 0.0 through pi.
   * @param a the value whose arc cosine is to be returned.
   * @return the arc cosine of the argument.
   */
  public static double acos(double a);

  /**
   * Returns the arc tangent of a value; the returned angle is in the range −pi/2 through pi/2.
   * @param a the value whose arc tangent is to be returned.
   * @return the arc tangent of the argument.
   */
  public static double atan(double a);

  /**
   * Converts an angle measured in degrees to an approximately equivalent angle measured in radians.
   * @param angdeg an angle, in degrees
   * @return the measurement of the angle `angdeg` in radians.
   */
  public static double toRadians(double angdeg);

  /**
   * Converts an angle measured in radians to an approximately equivalent angle measured in degrees.
   * @param angrad an angle, in radians
   * @return the measurement of the angle `angrad` in degrees.
   */
  public static double toDegrees(double angrad);

  /**
   * Returns Euler's number e raised to the power of a `double` value.
   * @param a the exponent to raise e to.
   * @return the value e^(`a`), where e is the base of the natural logarithms.
   */
  public static double exp(double a);

  /**
   * Returns the natural logarithm (base e) of a `double` value.
   * @param a a value
   * @return the value ln `a`, the natural logarithm of `a`.
   */
  public static double log(double a);

  /**
   * Returns the base 10 logarithm of a `double` value.
   * @param a a value
   * @return the base 10 logarithm of `a`.
   */
  public static double log10(double a);

  /**
   * Returns the correctly rounded positive square root of a `double` value.
   * @param a a value.
   * @return the positive square root of `a`. If the argument is NaN or less than zero, the result is NaN.
   */
  public static double sqrt(double a);

  /**
   * Returns the cube root of a `double` value.
   * @param a a value.
   * @return the cube root of `a`.
   */
  public static double cbrt(double a);

  /**
   * Computes the remainder operation on two arguments as prescribed by the IEEE 754 standard.
   * @param f1 the dividend.
   * @param f2 the divisor.
   * @return the remainder when `f1` is divided by `f2`.
   */
  public static double IEEEremainder(double f1, double f2);

  /**
   * Returns the smallest (closest to negative infinity) `double` value that is greater than or equal to the argument and is equal to a mathematical integer.
   * @param a a value.
   * @return the smallest (closest to negative infinity) floating-point value that is greater than or equal to the argument and is equal to a mathematical integer.
   */
  public static double ceil(double a);

  /**
   * Returns the largest (closest to positive infinity) `double` value that is less than or equal to the argument and is equal to a mathematical integer.
   * @param a a value.
   * @return the largest (closest to positive infinity) floating-point value that less than or equal to the argument and is equal to a mathematical integer.
   */
  public static double floor(double a);

  /**
   * Returns the `double` value that is closest in value to the argument and is equal to a mathematical integer.
   * @param a a `double` value.
   * @return the closest floating-point value to `a` that is equal to a mathematical integer.
   */
  public static double rint(double a);

  /**
   * Returns the angle theta from the conversion of rectangular coordinates (`x`, `y`) to polar coordinates (r, theta).
   * @param y the ordinate coordinate
   * @param x the abscissa coordinate
   * @return the theta component of the point (r, theta) in polar coordinates that corresponds to the point (x, y) in Cartesian coordinates.
   */
  public static double atan2(double y, double x);

  /**
   * Returns the value of the first argument raised to the power of the second argument.
   * @param a the base.
   * @param b the exponent.
   * @return the value `a`^(`b`).
   */
  public static double pow(double a, double b);

  /**
   * Returns the closest `int` to the argument, with ties rounding to positive infinity.
   * @param a a floating-point value to be rounded to an integer.
   * @return the value of the argument rounded to the nearest `int` value.
   */
  public static int round(float a);

  /**
   * Returns the closest `long` to the argument, with ties rounding to positive infinity.
   * @param a a floating-point value to be rounded to a `long`.
   * @return the value of the argument rounded to the nearest `long` value.
   */
  public static long round(double a);

  /**
   * Returns a `double` value with a positive sign, greater than or equal to `0.0` and less than `1.0`.
   * @return a pseudorandom `double` greater than or equal to `0.0` and less than `1.0`.
   */
  public static double random();

  /**
   * Returns the sum of its arguments, throwing an exception if the result overflows an `int`.
   * @param x the first value
   * @param y the second value
   * @return the result
   * @throws ArithmeticException if the result overflows an int
   */
  public static int addExact(int x, int y);

  /**
   * Returns the sum of its arguments, throwing an exception if the result overflows a `long`.
   * @param x the first value
   * @param y the second value
   * @return the result
   * @throws ArithmeticException if the result overflows a long
   */
  public static long addExact(long x, long y);

  /**
   * Returns the difference of the arguments, throwing an exception if the result overflows an `int`.
   * @param x the first value
   * @param y the second value to subtract from the first
   * @return the result
   * @throws ArithmeticException if the result overflows an int
   */
  public static int subtractExact(int x, int y);

  /**
   * Returns the difference of the arguments, throwing an exception if the result overflows a `long`.
   * @param x the first value
   * @param y the second value to subtract from the first
   * @return the result
   * @throws ArithmeticException if the result overflows a long
   */
  public static long subtractExact(long x, long y);

  /**
   * Returns the product of the arguments, throwing an exception if the result overflows an `int`.
   * @param x the first value
   * @param y the second value
   * @return the result
   * @throws ArithmeticException if the result overflows an int
   */
  public static int multiplyExact(int x, int y);

  /**
   * Returns the product of the arguments, throwing an exception if the result overflows a `long`.
   * @param x the first value
   * @param y the second value
   * @return the result
   * @throws ArithmeticException if the result overflows a long
   */
  public static long multiplyExact(long x, int y);

  /**
   * Returns the product of the arguments, throwing an exception if the result overflows a `long`.
   * @param x the first value
   * @param y the second value
   * @return the result
   * @throws ArithmeticException if the result overflows a long
   */
  public static long multiplyExact(long x, long y);

  /**
   * Returns the quotient of the arguments, throwing an exception if the result overflows an `int`.
   * @param x the dividend
   * @param y the divisor
   * @return the quotient `x / y`
   * @throws ArithmeticException if `y` is zero or the quotient overflows an int
   */
  public static int divideExact(int x, int y);

  /**
   * Returns the quotient of the arguments, throwing an exception if the result overflows a `long`.
   * @param x the dividend
   * @param y the divisor
   * @return the quotient `x / y`
   * @throws ArithmeticException if `y` is zero or the quotient overflows a long
   */
  public static long divideExact(long x, long y);

  /**
   * Returns the largest (closest to positive infinity) `int` value that is less than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the largest (closest to positive infinity) `int` value that is less than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero, or the dividend `x` is `Integer.MIN_VALUE` and the divisor `y` is `-1`.
   */
  public static int floorDivExact(int x, int y);

  /**
   * Returns the largest (closest to positive infinity) `long` value that is less than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the largest (closest to positive infinity) `long` value that is less than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero, or the dividend `x` is `Long.MIN_VALUE` and the divisor `y` is `-1`.
   */
  public static long floorDivExact(long x, long y);

  /**
   * Returns the smallest (closest to negative infinity) `int` value that is greater than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the smallest (closest to negative infinity) `int` value that is greater than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero, or the dividend `x` is `Integer.MIN_VALUE` and the divisor `y` is `-1`.
   */
  public static int ceilDivExact(int x, int y);

  /**
   * Returns the smallest (closest to negative infinity) `long` value that is greater than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the smallest (closest to negative infinity) `long` value that is greater than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero, or the dividend `x` is `Long.MIN_VALUE` and the divisor `y` is `-1`.
   */
  public static long ceilDivExact(long x, long y);

  /**
   * Returns the argument incremented by one, throwing an exception if the result overflows an `int`.
   * @param a the value to increment
   * @return the result
   * @throws ArithmeticException if the result overflows an int
   */
  public static int incrementExact(int a);

  /**
   * Returns the argument incremented by one, throwing an exception if the result overflows a `long`.
   * @param a the value to increment
   * @return the result
   * @throws ArithmeticException if the result overflows a long
   */
  public static long incrementExact(long a);

  /**
   * Returns the argument decremented by one, throwing an exception if the result overflows an `int`.
   * @param a the value to decrement
   * @return the result
   * @throws ArithmeticException if the result overflows an int
   */
  public static int decrementExact(int a);

  /**
   * Returns the argument decremented by one, throwing an exception if the result overflows a `long`.
   * @param a the value to decrement
   * @return the result
   * @throws ArithmeticException if the result overflows a long
   */
  public static long decrementExact(long a);

  /**
   * Returns the negation of the argument, throwing an exception if the result overflows an `int`.
   * @param a the value to negate
   * @return the result
   * @throws ArithmeticException if the result overflows an int
   */
  public static int negateExact(int a);

  /**
   * Returns the negation of the argument, throwing an exception if the result overflows a `long`.
   * @param a the value to negate
   * @return the result
   * @throws ArithmeticException if the result overflows a long
   */
  public static long negateExact(long a);

  /**
   * Returns the value of the `long` argument, throwing an exception if the value overflows an `int`.
   * @param value the long value
   * @return the argument as an int
   * @throws ArithmeticException if the `argument` overflows an int
   */
  public static int toIntExact(long value);

  /**
   * Returns the exact mathematical product of the arguments.
   * @param x the first value
   * @param y the second value
   * @return the result
   */
  public static long multiplyFull(int x, int y);

  /**
   * Returns as a `long` the most significant 64 bits of the 128-bit product of two 64-bit factors.
   * @param x the first value
   * @param y the second value
   * @return the result
   */
  public static long multiplyHigh(long x, long y);

  /**
   * Returns as a `long` the most significant 64 bits of the unsigned 128-bit product of two unsigned 64-bit factors.
   * @param x the first value
   * @param y the second value
   * @return the result
   */
  public static long unsignedMultiplyHigh(long x, long y);

  /**
   * Returns the largest (closest to positive infinity) `int` value that is less than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the largest (closest to positive infinity) `int` value that is less than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static int floorDiv(int x, int y);

  /**
   * Returns the largest (closest to positive infinity) `long` value that is less than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the largest (closest to positive infinity) `long` value that is less than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static long floorDiv(long x, int y);

  /**
   * Returns the largest (closest to positive infinity) `long` value that is less than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the largest (closest to positive infinity) `long` value that is less than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static long floorDiv(long x, long y);

  /**
   * Returns the floor modulus of the `int` arguments.
   * @param x the dividend
   * @param y the divisor
   * @return the floor modulus `x - (floorDiv(x, y) * y)`
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static int floorMod(int x, int y);

  /**
   * Returns the floor modulus of the `long` and `int` arguments.
   * @param x the dividend
   * @param y the divisor
   * @return the floor modulus `x - (floorDiv(x, y) * y)`
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static int floorMod(long x, int y);

  /**
   * Returns the floor modulus of the `long` arguments.
   * @param x the dividend
   * @param y the divisor
   * @return the floor modulus `x - (floorDiv(x, y) * y)`
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static long floorMod(long x, long y);

  /**
   * Returns the smallest (closest to negative infinity) `int` value that is greater than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the smallest (closest to negative infinity) `int` value that is greater than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static int ceilDiv(int x, int y);

  /**
   * Returns the smallest (closest to negative infinity) `long` value that is greater than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the smallest (closest to negative infinity) `long` value that is greater than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static long ceilDiv(long x, int y);

  /**
   * Returns the smallest (closest to negative infinity) `long` value that is greater than or equal to the algebraic quotient.
   * @param x the dividend
   * @param y the divisor
   * @return the smallest (closest to negative infinity) `long` value that is greater than or equal to the algebraic quotient.
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static long ceilDiv(long x, long y);

  /**
   * Returns the ceiling modulus of the `int` arguments.
   * @param x the dividend
   * @param y the divisor
   * @return the ceiling modulus `x - (ceilDiv(x, y) * y)`
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static int ceilMod(int x, int y);

  /**
   * Returns the ceiling modulus of the `long` and `int` arguments.
   * @param x the dividend
   * @param y the divisor
   * @return the ceiling modulus `x - (ceilDiv(x, y) * y)`
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static int ceilMod(long x, int y);

  /**
   * Returns the ceiling modulus of the `long` arguments.
   * @param x the dividend
   * @param y the divisor
   * @return the ceiling modulus `x - (ceilDiv(x, y) * y)`
   * @throws ArithmeticException if the divisor `y` is zero
   */
  public static long ceilMod(long x, long y);

  /**
   * Returns the absolute value of an `int` value.
   * @param a the argument whose absolute value is to be determined
   * @return the absolute value of the argument.
   */
  public static int abs(int a);

  /**
   * Returns the mathematical absolute value of an `int` value if it is exactly representable as an `int`, throwing `ArithmeticException` if the result overflows the positive `int` range.
   * @param a the argument whose absolute value is to be determined
   * @return the absolute value of the argument, unless overflow occurs
   * @throws ArithmeticException if the argument is `Integer#MIN_VALUE`
   */
  public static int absExact(int a);

  /**
   * Returns the absolute value of a `long` value.
   * @param a the argument whose absolute value is to be determined
   * @return the absolute value of the argument.
   */
  public static long abs(long a);

  /**
   * Returns the mathematical absolute value of an `long` value if it is exactly representable as an `long`, throwing `ArithmeticException` if the result overflows the positive `long` range.
   * @param a the argument whose absolute value is to be determined
   * @return the absolute value of the argument, unless overflow occurs
   * @throws ArithmeticException if the argument is `Long#MIN_VALUE`
   */
  public static long absExact(long a);

  /**
   * Returns the absolute value of a `float` value.
   * @param a the argument whose absolute value is to be determined
   * @return the absolute value of the argument.
   */
  public static float abs(float a);

  /**
   * Returns the absolute value of a `double` value.
   * @param a the argument whose absolute value is to be determined
   * @return the absolute value of the argument.
   */
  public static double abs(double a);

  /**
   * Returns the greater of two `int` values.
   * @param a an argument.
   * @param b another argument.
   * @return the larger of `a` and `b`.
   */
  public static int max(int a, int b);

  /**
   * Returns the greater of two `long` values.
   * @param a an argument.
   * @param b another argument.
   * @return the larger of `a` and `b`.
   */
  public static long max(long a, long b);

  /**
   * Returns the greater of two `float` values.
   * @param a an argument.
   * @param b another argument.
   * @return the larger of `a` and `b`.
   */
  public static float max(float a, float b);

  /**
   * Returns the greater of two `double` values.
   * @param a an argument.
   * @param b another argument.
   * @return the larger of `a` and `b`.
   */
  public static double max(double a, double b);

  /**
   * Returns the smaller of two `int` values.
   * @param a an argument.
   * @param b another argument.
   * @return the smaller of `a` and `b`.
   */
  public static int min(int a, int b);

  /**
   * Returns the smaller of two `long` values.
   * @param a an argument.
   * @param b another argument.
   * @return the smaller of `a` and `b`.
   */
  public static long min(long a, long b);

  /**
   * Returns the smaller of two `float` values.
   * @param a an argument.
   * @param b another argument.
   * @return the smaller of `a` and `b`.
   */
  public static float min(float a, float b);

  /**
   * Returns the smaller of two `double` values.
   * @param a an argument.
   * @param b another argument.
   * @return the smaller of `a` and `b`.
   */
  public static double min(double a, double b);

  /**
   * Clamps the value to fit between min and max.
   * @param value value to clamp
   * @param min minimal allowed value
   * @param max maximal allowed value
   * @return a clamped value that fits into `min..max` interval
   * @throws IllegalArgumentException if `min > max`
   */
  public static int clamp(long value, int min, int max);

  /**
   * Clamps the value to fit between min and max.
   * @param value value to clamp
   * @param min minimal allowed value
   * @param max maximal allowed value
   * @return a clamped value that fits into `min..max` interval
   * @throws IllegalArgumentException if `min > max`
   */
  public static long clamp(long value, long min, long max);

  /**
   * Clamps the value to fit between min and max.
   * @param value value to clamp
   * @param min minimal allowed value
   * @param max maximal allowed value
   * @return a clamped value that fits into `min..max` interval
   * @throws IllegalArgumentException if either of `min` and `max` arguments is NaN, or `min > max`, or `min` is +0.0, and `max` is -0.0.
   */
  public static double clamp(double value, double min, double max);

  /**
   * Clamps the value to fit between min and max.
   * @param value value to clamp
   * @param min minimal allowed value
   * @param max maximal allowed value
   * @return a clamped value that fits into `min..max` interval
   * @throws IllegalArgumentException if either of `min` and `max` arguments is NaN, or `min > max`, or `min` is +0.0f, and `max` is -0.0f.
   */
  public static float clamp(float value, float min, float max);

  /**
   * Returns the fused multiply add of the three arguments; that is, returns the exact product of the first two arguments summed with the third argument and then rounded once to the nearest `double`.
   * @param a a value
   * @param b a value
   * @param c a value
   * @return (a × b + c) computed, as if with unlimited range and precision, and rounded once to the nearest `double` value
   */
  public static double fma(double a, double b, double c);

  /**
   * Returns the fused multiply add of the three arguments; that is, returns the exact product of the first two arguments summed with the third argument and then rounded once to the nearest `float`.
   * @param a a value
   * @param b a value
   * @param c a value
   * @return (a × b + c) computed, as if with unlimited range and precision, and rounded once to the nearest `float` value
   */
  public static float fma(float a, float b, float c);

  /**
   * Returns the size of an ulp of the argument.
   * @param d the floating-point value whose ulp is to be returned
   * @return the size of an ulp of the argument
   */
  public static double ulp(double d);

  /**
   * Returns the size of an ulp of the argument.
   * @param f the floating-point value whose ulp is to be returned
   * @return the size of an ulp of the argument
   */
  public static float ulp(float f);

  /**
   * Returns the signum function of the argument; zero if the argument is zero, 1.0 if the argument is greater than zero, -1.0 if the argument is less than zero.
   * @param d the floating-point value whose signum is to be returned
   * @return the signum function of the argument
   */
  public static double signum(double d);

  /**
   * Returns the signum function of the argument; zero if the argument is zero, 1.0f if the argument is greater than zero, -1.0f if the argument is less than zero.
   * @param f the floating-point value whose signum is to be returned
   * @return the signum function of the argument
   */
  public static float signum(float f);

  /**
   * Returns the hyperbolic sine of a `double` value.
   * @param x The number whose hyperbolic sine is to be returned.
   * @return The hyperbolic sine of `x`.
   */
  public static double sinh(double x);

  /**
   * Returns the hyperbolic cosine of a `double` value.
   * @param x The number whose hyperbolic cosine is to be returned.
   * @return The hyperbolic cosine of `x`.
   */
  public static double cosh(double x);

  /**
   * Returns the hyperbolic tangent of a `double` value.
   * @param x The number whose hyperbolic tangent is to be returned.
   * @return The hyperbolic tangent of `x`.
   */
  public static double tanh(double x);

  /**
   * Returns the inverse hyperbolic sine of a `double` value.
   * @param x The number whose inverse hyperbolic sine is to be returned.
   * @return The inverse hyperbolic sine of `x`.
   */
  public static double asinh(double x);

  /**
   * Returns the inverse hyperbolic cosine of a `double` value.
   * @param x The number whose inverse hyperbolic cosine is to be returned.
   * @return The inverse hyperbolic cosine of `x`.
   */
  public static double acosh(double x);

  /**
   * Returns the inverse hyperbolic tangent of a `double` value.
   * @param x The number whose inverse hyperbolic tangent is to be returned.
   * @return The inverse hyperbolic tangent of `x`.
   */
  public static double atanh(double x);

  /**
   * Returns sqrt(x^(2) +y^(2)) without intermediate overflow or underflow.
   * @param x a value
   * @param y a value
   * @return sqrt(x^(2) +y^(2)) without intermediate overflow or underflow
   */
  public static double hypot(double x, double y);

  /**
   * Returns e^(x) −1.
   * @param x the exponent to raise e to in the computation of e^(`x`) −1.
   * @return the value e^(`x`) - 1.
   */
  public static double expm1(double x);

  /**
   * Returns the natural logarithm of the sum of the argument and 1.
   * @param x a value
   * @return the value ln(`x` + 1), the natural log of `x` + 1
   */
  public static double log1p(double x);

  /**
   * Returns the first floating-point argument with the sign of the second floating-point argument.
   * @param magnitude the parameter providing the magnitude of the result
   * @param sign the parameter providing the sign of the result
   * @return a value with the magnitude of `magnitude` and the sign of `sign`.
   */
  public static double copySign(double magnitude, double sign);

  /**
   * Returns the first floating-point argument with the sign of the second floating-point argument.
   * @param magnitude the parameter providing the magnitude of the result
   * @param sign the parameter providing the sign of the result
   * @return a value with the magnitude of `magnitude` and the sign of `sign`.
   */
  public static float copySign(float magnitude, float sign);

  /**
   * Returns the unbiased exponent used in the representation of a `float`.
   * @param f a `float` value
   * @return the unbiased exponent of the argument
   */
  public static int getExponent(float f);

  /**
   * Returns the unbiased exponent used in the representation of a `double`.
   * @param d a `double` value
   * @return the unbiased exponent of the argument
   */
  public static int getExponent(double d);

  /**
   * Returns the floating-point number adjacent to the first argument in the direction of the second argument.
   * @param start starting floating-point value
   * @param direction value indicating which of `start`'s neighbors or `start` should be returned
   * @return The floating-point number adjacent to `start` in the direction of `direction`.
   */
  public static double nextAfter(double start, double direction);

  /**
   * Returns the floating-point number adjacent to the first argument in the direction of the second argument.
   * @param start starting floating-point value
   * @param direction value indicating which of `start`'s neighbors or `start` should be returned
   * @return The floating-point number adjacent to `start` in the direction of `direction`.
   */
  public static float nextAfter(float start, double direction);

  /**
   * Returns the floating-point value adjacent to `d` in the direction of positive infinity.
   * @param d starting floating-point value
   * @return The adjacent floating-point value closer to positive infinity.
   */
  public static double nextUp(double d);

  /**
   * Returns the floating-point value adjacent to `f` in the direction of positive infinity.
   * @param f starting floating-point value
   * @return The adjacent floating-point value closer to positive infinity.
   */
  public static float nextUp(float f);

  /**
   * Returns the floating-point value adjacent to `d` in the direction of negative infinity.
   * @param d starting floating-point value
   * @return The adjacent floating-point value closer to negative infinity.
   */
  public static double nextDown(double d);

  /**
   * Returns the floating-point value adjacent to `f` in the direction of negative infinity.
   * @param f starting floating-point value
   * @return The adjacent floating-point value closer to negative infinity.
   */
  public static float nextDown(float f);

  /**
   * Returns `d` × 2^(`scaleFactor`) rounded as if performed by a single correctly rounded floating-point multiply.
   * @param d number to be scaled by a power of two.
   * @param scaleFactor power of 2 used to scale `d`
   * @return `d` × 2^(`scaleFactor`)
   */
  public static double scalb(double d, int scaleFactor);

  /**
   * Returns `f` × 2^(`scaleFactor`) rounded as if performed by a single correctly rounded floating-point multiply.
   * @param f number to be scaled by a power of two.
   * @param scaleFactor power of 2 used to scale `f`
   * @return `f` × 2^(`scaleFactor`)
   */
  public static float scalb(float f, int scaleFactor);

  /**
   * Returns the product of the unsigned arguments, throwing an exception if the result overflows an unsigned `int`.
   * @param x the first unsigned value
   * @param y the second unsigned value
   * @return the result
   * @throws ArithmeticException if the result overflows an unsigned int
   */
  public static int unsignedMultiplyExact(int x, int y);

  /**
   * Returns the product of the unsigned arguments, throwing an exception if the result overflows an unsigned `long`.
   * @param x the first unsigned value
   * @param y the second unsigned value
   * @return the result
   * @throws ArithmeticException if the result overflows an unsigned long
   */
  public static long unsignedMultiplyExact(long x, int y);

  /**
   * Returns the product of the unsigned arguments, throwing an exception if the result overflows an unsigned `long`.
   * @param x the first unsigned value
   * @param y the second unsigned value
   * @return the result
   * @throws ArithmeticException if the result overflows an unsigned long
   */
  public static long unsignedMultiplyExact(long x, long y);

  /**
   * Returns `x` raised to the power of `n`, throwing an exception if the result overflows an `int`.
   * @param x the base.
   * @param n the exponent.
   * @return `x` raised to the power of `n`.
   * @throws ArithmeticException when `n` is negative, or when the result overflows an int.
   */
  public static int powExact(int x, int n);

  /**
   * Returns unsigned `x` raised to the power of `n`, throwing an exception if the result overflows an unsigned `int`.
   * @param x the unsigned base.
   * @param n the exponent.
   * @return `x` raised to the power of `n`.
   * @throws ArithmeticException when `n` is negative, or when the result overflows an unsigned int.
   */
  public static int unsignedPowExact(int x, int n);

  /**
   * Returns `x` raised to the power of `n`, throwing an exception if the result overflows a `long`.
   * @param x the base.
   * @param n the exponent.
   * @return `x` raised to the power of `n`.
   * @throws ArithmeticException when `n` is negative, or when the result overflows a long.
   */
  public static long powExact(long x, int n);

  /**
   * Returns unsigned `x` raised to the power of `n`, throwing an exception if the result overflows an unsigned `long`.
   * @param x the unsigned base.
   * @param n the exponent.
   * @return `x` raised to the power of `n`.
   * @throws ArithmeticException when `n` is negative, or when the result overflows an unsigned long.
   */
  public static long unsignedPowExact(long x, int n);
}
