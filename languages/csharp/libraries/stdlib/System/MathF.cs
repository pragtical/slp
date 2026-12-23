using System;

/// <summary>Provides constants and static methods for trigonometric, logarithmic, and other common mathematical functions.</summary>
public class MathF {

  /// <summary>Represents the natural logarithmic base, specified by the constant, e.</summary>
  public const float E;

  /// <summary>Represents the ratio of the circumference of a circle to its diameter, specified by the constant, p.</summary>
  public const float PI;

  /// <summary>Represents the number of radians in one turn, specified by the constant, τ.</summary>
  public const float Tau;

  /// <summary>Returns the absolute value of a single-precision floating-point number.</summary>
  /// <param name="x">The number to take the absolute value of.</param>
  /// <returns>The absolute value of `x`</returns>
  public static float Abs(float x);

  /// <summary>Returns the angle whose cosine is the specified number.</summary>
  /// <param name="x">The number to take the acos of.</param>
  /// <returns>The acos of `x`</returns>
  public static float Acos(float x);

  /// <summary>Returns the angle whose hyperbolic cosine is the specified number.</summary>
  /// <param name="x">A number representing a hyperbolic cosine, where `x` must be greater than or equal to 1, but less than or equal to `System.Single.PositiveInfinity`.</param>
  /// <returns>An angle, θ, measured in radians, such that 0 ≤ θ ≤ ∞. -or- `System.Single.NaN` if `x` &lt; 1 or `x` equals `System.Single.NaN`.</returns>
  public static float Acosh(float x);

  /// <summary>Returns the angle whose sine is the specified number.</summary>
  /// <param name="x">The number to take the asin of.</param>
  /// <returns>The asin of `x`</returns>
  public static float Asin(float x);

  /// <summary>Returns the angle whose hyperbolic sine is the specified number.</summary>
  /// <param name="x">A number representing a hyperbolic sine, where `x` must be greater than or equal to `System.Single.NegativeInfinity`, but less than or equal to `System.Single.PositiveInfinity`.</param>
  /// <returns>An angle, θ, measured in radians. -or- `System.Single.NaN` if `x` equals `System.Single.NaN`.</returns>
  public static float Asinh(float x);

  /// <summary>Returns the angle whose tangent is the specified number.</summary>
  /// <param name="x">The number to take the atan of.</param>
  /// <returns>The atan of `x`</returns>
  public static float Atan(float x);

  /// <summary>Returns the angle whose tangent is the quotient of two specified numbers.</summary>
  /// <param name="y">The first number.</param>
  /// <param name="x">The second number.</param>
  /// <returns>The angle whose tangent is the quotient of `y` and `x`</returns>
  public static float Atan2(float y, float x);

  /// <summary>Returns the angle whose hyperbolic tangent is the specified number.</summary>
  /// <param name="x">A number representing a hyperbolic tangent, where `x` must be greater than or equal to -1, but less than or equal to 1.</param>
  /// <returns>An angle, θ, measured in radians, such that -∞ &lt; θ &lt;-1, or 1 &lt; θ &lt; ∞. -or- `System.Single.NaN` if `x` &lt; -1 or `x` &gt; 1 or `x` equals `System.Single.NaN`.</returns>
  public static float Atanh(float x);

  /// <summary>Returns the largest value that compares less than a specified value.</summary>
  /// <param name="x">The value to decrement.</param>
  /// <returns>The largest value that compares less than `x`. -or- `System.Single.NegativeInfinity` if `x` is equals `System.Single.NegativeInfinity`. -or- `System.Single.NaN` if `x` equals `System.Single.NaN`.</returns>
  public static float BitDecrement(float x);

  /// <summary>Returns the smallest value that compares greater than a specified value.</summary>
  /// <param name="x">The value to increment.</param>
  /// <returns>The smallest value that compares greater than `x`. -or- `System.Single.PositiveInfinity` if `x` equals `System.Single.PositiveInfinity`. -or- `System.Single.NaN` if `x` is equals `System.Single.NaN`.</returns>
  public static float BitIncrement(float x);

  /// <summary>Returns the cube root of a specified number.</summary>
  /// <param name="x">The number whose cube root is to be found.</param>
  /// <returns>The cube root of `x`. -or- `System.Single.NaN` if `x` is equals `System.Single.NaN`.</returns>
  public static float Cbrt(float x);

  /// <summary>Returns the smallest integral value that is greater than or equal to the specified single-precision floating-point number.</summary>
  /// <param name="x">The number to take the ceiling of.</param>
  /// <returns>The ceiling of `x`</returns>
  public static float Ceiling(float x);

  /// <summary>Returns a value with the magnitude of `x` and the sign of `y`.</summary>
  /// <param name="x">A number whose magnitude is used in the result.</param>
  /// <param name="y">A number whose sign is the used in the result.</param>
  /// <returns>A value with the magnitude of `x` and the sign of `y`.</returns>
  public static float CopySign(float x, float y);

  /// <summary>Returns the cosine of the specified angle.</summary>
  /// <param name="x">The angle to take the cosine of.</param>
  /// <returns>The cosine of `x`</returns>
  public static float Cos(float x);

  /// <summary>Returns the hyperbolic cosine of the specified angle.</summary>
  /// <param name="x">The angle to take the hyperbolic cosine of.</param>
  /// <returns>The hyperbolic cosine of `x`</returns>
  public static float Cosh(float x);

  /// <summary>Returns e raised to the specified power.</summary>
  /// <param name="x">The number to raise e to.</param>
  /// <returns>e raised to the power of `x`</returns>
  public static float Exp(float x);

  /// <summary>Returns the largest integral value less than or equal to the specified single-precision floating-point number.</summary>
  /// <param name="x">The number to take the floor of.</param>
  /// <returns>The floor of `x`</returns>
  public static float Floor(float x);

  /// <summary>Returns (x * y) + z, rounded as one ternary operation.</summary>
  /// <param name="x">The number to be multiplied with `y`.</param>
  /// <param name="y">The number to be multiplied with `x`.</param>
  /// <param name="z">The number to be added to the result of `x` multiplied by `y`.</param>
  /// <returns>(x * y) + z, rounded as one ternary operation.</returns>
  public static float FusedMultiplyAdd(float x, float y, float z);

  /// <summary>Returns the remainder resulting from the division of a specified number by another specified number.</summary>
  /// <param name="x">The numerator</param>
  /// <param name="y">The denominator</param>
  /// <returns>The result of dividing `x` by `y`</returns>
  public static float IEEERemainder(float x, float y);

  /// <summary>Returns the base 2 integer logarithm of a specified number.</summary>
  /// <param name="x">The number whose logarithm is to be found.</param>
  /// <returns>One of the values in the following table. ````x` parameter`` Return value```` Default`` The base 2 integer log of `x`; that is, (int)log2(`x`).```` Zero```System.Int32.MinValue````` Equal to `System.Single.NaN` or `System.Single.PositiveInfinity` or `System.Single.NegativeInfinity````System.Int32.MaxValue````</returns>
  public static int ILogB(float x);

  /// <summary>Returns the natural (base e) logarithm of a specified number.</summary>
  /// <param name="x">The number to take the natural log of.</param>
  /// <returns>The natural log of `x`</returns>
  public static float Log(float x);

  /// <summary>Returns the logarithm of a specified number in a specified base.</summary>
  /// <param name="x">The number to take the log of.</param>
  /// <param name="y">The base of the log</param>
  /// <returns>The log of `x` with base `y`</returns>
  public static float Log(float x, float y);

  /// <summary>Returns the base 10 logarithm of a specified number.</summary>
  /// <param name="x">The number to take the base 10 log of.</param>
  /// <returns>The base 10 log of `x`</returns>
  public static float Log10(float x);

  /// <summary>Returns the base 2 logarithm of a specified number.</summary>
  /// <param name="x">A number whose logarithm is to be found.</param>
  /// <returns>One of the values in the following table. ````x` parameter`` Return value```` Positive`` The base 2 log of `x`; that is, log 2`x`.```` Zero```System.Single.NegativeInfinity````` Negative```System.Single.NaN````` Equal to `System.Single.NaN````System.Single.NaN````` Equal to `System.Single.PositiveInfinity````System.Single.PositiveInfinity````</returns>
  public static float Log2(float x);

  /// <summary>Returns the larger of two single-precision floating-point numbers.</summary>
  /// <param name="x">The first number to compare.</param>
  /// <param name="y">The second number to compare.</param>
  /// <returns>The larger of `x` and `y`</returns>
  public static float Max(float x, float y);

  /// <summary>Returns the larger magnitude of two single-precision floating-point numbers.</summary>
  /// <param name="x">The first of two single-precision floating-point numbers to compare.</param>
  /// <param name="y">The second of two single-precision floating-point numbers to compare.</param>
  /// <returns>Parameter `x` or `y`, whichever has the larger magnitude. If `x`, or `y`, or both `x` and `y` are equal to `System.Single.NaN`, `System.Single.NaN` is returned.</returns>
  public static float MaxMagnitude(float x, float y);

  /// <summary>Returns the smaller of two single-precision floating-point numbers.</summary>
  /// <param name="x">The first number to compare.</param>
  /// <param name="y">The second number to compare.</param>
  /// <returns>The smaller of `x` and `y`</returns>
  public static float Min(float x, float y);

  /// <summary>Returns the smaller magnitude of two single-precision floating-point numbers.</summary>
  /// <param name="x">The first of two single-precision floating-point numbers to compare.</param>
  /// <param name="y">The second of two single-precision floating-point numbers to compare.</param>
  /// <returns>Parameter `x` or `y`, whichever has the smaller magnitude. If `x`, or `y`, or both `x` and `y` are equal to `System.Single.NaN`, `System.Single.NaN` is returned.</returns>
  public static float MinMagnitude(float x, float y);

  /// <summary>Returns a specified number raised to the specified power.</summary>
  /// <param name="x">The base number.</param>
  /// <param name="y">The specified power.</param>
  /// <returns>`x` raised to the power of `y`</returns>
  public static float Pow(float x, float y);

  /// <summary>Returns an estimate of the reciprocal of a specified number.</summary>
  /// <param name="x">The number whose reciprocal is to be estimated.</param>
  /// <returns>An estimate of the reciprocal of `x`.</returns>
  public static float ReciprocalEstimate(float x);

  /// <summary>Returns an estimate of the reciprocal square root of a specified number.</summary>
  /// <param name="x">The number whose reciprocal square root is to be estimated.</param>
  /// <returns>An estimate of the reciprocal square root `x`.</returns>
  public static float ReciprocalSqrtEstimate(float x);

  /// <summary>Rounds a single-precision floating-point value to the nearest integral value, and rounds midpoint values to the nearest even number.</summary>
  /// <param name="x">The number to round.</param>
  /// <returns>The rounded representation of `x`</returns>
  public static float Round(float x);

  /// <summary>Rounds a single-precision floating-point value to a specified number of fractional digits, and rounds midpoint values to the nearest even number.</summary>
  /// <param name="x">The number to round.</param>
  /// <param name="digits">How many fractional digits to keep.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`digits` is less than 0 or greater than 6.</exception>
  /// <returns>The rounded representation of `x` with `digits` fractional digits</returns>
  public static float Round(float x, int digits);

  /// <summary>Rounds a single-precision floating-point value to a specified number of fractional digits using the specified rounding convention.</summary>
  /// <param name="x">The number to round.</param>
  /// <param name="digits">How many fractional digits to keep.</param>
  /// <param name="mode">The rounding convention to use.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`digits` is less than 0 or greater than 6.</exception>
  /// <exception cref="T:System.ArgumentException">`mode` is not a valid value of `System.MidpointRounding`.</exception>
  /// <returns>The rounded representation of `x` with `digits` fractional digits using `mode` rounding convention</returns>
  public static float Round(float x, int digits, MidpointRounding mode);

  /// <summary>Rounds a single-precision floating-point value to an integer using the specified rounding convention.</summary>
  /// <param name="x">The number to round.</param>
  /// <param name="mode">The rounding convention to use.</param>
  /// <exception cref="T:System.ArgumentException">`mode` is not a valid value of `System.MidpointRounding`.</exception>
  /// <returns>The rounded representation of `x` using `mode` rounding convention</returns>
  public static float Round(float x, MidpointRounding mode);

  /// <summary>Returns x * 2^n computed efficiently.</summary>
  /// <param name="x">A single-precision floating-point number that specifies the base value.</param>
  /// <param name="n">A single-precision floating-point number that specifies the power.</param>
  /// <returns>x * 2^n computed efficiently.</returns>
  public static float ScaleB(float x, int n);

  /// <summary>Returns an integer that indicates the sign of a single-precision floating-point number.</summary>
  /// <param name="x">The number check the sign of.</param>
  /// <exception cref="T:System.ArithmeticException">`x` is equal to `System.Single.NaN`.</exception>
  /// <returns>The sign of `x`</returns>
  public static int Sign(float x);

  /// <summary>Returns the sine of the specified angle.</summary>
  /// <param name="x">The angle to take the sine of.</param>
  /// <returns>The sine of `x`</returns>
  public static float Sin(float x);

  /// <summary>Returns the sine and cosine of the specified angle.</summary>
  /// <param name="x">An angle, measured in radians.</param>
  /// <returns>The sine and cosine of `x`. If `x` is equal to `System.Single.NaN`, `System.Single.NegativeInfinity`, or `System.Single.PositiveInfinity`, this method returns `System.Single.NaN`.</returns>
  public static ValueTuple<float,float> SinCos(float x);

  /// <summary>Returns the hyperbolic sine of the specified angle.</summary>
  /// <param name="x">The angle to take the hyperbolic sine of.</param>
  /// <returns>The hyperbolic sine of `x`</returns>
  public static float Sinh(float x);

  /// <summary>Returns the square root of a specified number.</summary>
  /// <param name="x">The number to take the square root of.</param>
  /// <returns>The square root of `x`</returns>
  public static float Sqrt(float x);

  /// <summary>Returns the tangent of the specified angle.</summary>
  /// <param name="x">The angle to take the tangent of.</param>
  /// <returns>The tangent of `x`</returns>
  public static float Tan(float x);

  /// <summary>Returns the hyperbolic tangent of the specified angle.</summary>
  /// <param name="x">The angle to take the hyperbolic tangent of.</param>
  /// <returns>The hyperbolic tangent of `x`</returns>
  public static float Tanh(float x);

  /// <summary>Calculates the integral part of a specified single-precision floating-point number.</summary>
  /// <param name="x">The number to truncate.</param>
  /// <returns>The truncated representation of `x`</returns>
  public static float Truncate(float x);
}
