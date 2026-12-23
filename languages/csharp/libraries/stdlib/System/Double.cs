/// <summary>Represents a double-precision floating-point number.</summary>
public struct Double {

  /// <summary>Represents the natural logarithmic base, specified by the constant, e.</summary>
  public const double E;

  /// <summary>Represents the smallest positive `System.Double` value that is greater than zero. This field is constant.</summary>
  public const double Epsilon;

  /// <summary>Represents the largest possible value of a `System.Double`. This field is constant.</summary>
  public const double MaxValue;

  /// <summary>Represents the smallest possible value of a `System.Double`. This field is constant.</summary>
  public const double MinValue;

  /// <summary>Represents a value that is not a number (`NaN`). This field is constant.</summary>
  public const double NaN;

  /// <summary>Represents negative infinity. This field is constant.</summary>
  public const double NegativeInfinity;

  /// <summary>Represents the number negative zero (-0).</summary>
  public const double NegativeZero;

  /// <summary>Represents the ratio of the circumference of a circle to its diameter, specified by the constant, π.</summary>
  public const double Pi;

  /// <summary>Represents positive infinity. This field is constant.</summary>
  public const double PositiveInfinity;

  /// <summary>Represents the number of radians in one turn, specified by the constant, τ.</summary>
  public const double Tau;

  /// <summary>Computes the absolute of a value.</summary>
  /// <param name="value">The value for which to get its absolute.</param>
  /// <returns>The absolute of `value`.</returns>
  public static double Abs(double value);

  /// <summary>Computes the arc-cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose arc-cosine is to be computed.</param>
  /// <returns>The arc-cosine of `x`.</returns>
  public static double Acos(double x);

  /// <summary>Computes the hyperbolic arc-cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic arc-cosine is to be computed.</param>
  /// <returns>The hyperbolic arc-cosine of `x`.</returns>
  public static double Acosh(double x);

  /// <summary>Computes the arc-cosine of a value and divides the result by `pi`.</summary>
  /// <param name="x">The value whose arc-cosine is to be computed.</param>
  /// <returns>The arc-cosine of `x`, divided by `pi`.</returns>
  public static double AcosPi(double x);

  /// <summary>Computes the arc-sine of a value.</summary>
  /// <param name="x">The value, in radians, whose arc-sine is to be computed.</param>
  /// <returns>The arc-sine of `x`.</returns>
  public static double Asin(double x);

  /// <summary>Computes the hyperbolic arc-sine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic arc-sine is to be computed.</param>
  /// <returns>The hyperbolic arc-sine of `x`.</returns>
  public static double Asinh(double x);

  /// <summary>Computes the arc-sine of a value and divides the result by `pi`.</summary>
  /// <param name="x">The value whose arc-sine is to be computed.</param>
  /// <returns>The arc-sine of `x`, divided by `pi`.</returns>
  public static double AsinPi(double x);

  /// <summary>Computes the arc-tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose arc-tangent is to be computed.</param>
  /// <returns>The arc-tangent of `x`.</returns>
  public static double Atan(double x);

  /// <summary>Computes the arc-tangent of the quotient of two values.</summary>
  /// <param name="y">The y-coordinate of a point.</param>
  /// <param name="x">The x-coordinate of a point.</param>
  /// <returns>The arc-tangent of `y` divided-by `x`.</returns>
  public static double Atan2(double y, double x);

  /// <summary>Computes the arc-tangent for the quotient of two values and divides the result by `pi`.</summary>
  /// <param name="y">The y-coordinate of a point.</param>
  /// <param name="x">The x-coordinate of a point.</param>
  /// <returns>The arc-tangent of `y` divided-by `x`, divided by `pi`.</returns>
  public static double Atan2Pi(double y, double x);

  /// <summary>Computes the hyperbolic arc-tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic arc-tangent is to be computed.</param>
  /// <returns>The hyperbolic arc-tangent of `x`.</returns>
  public static double Atanh(double x);

  /// <summary>Computes the arc-tangent of a value and divides the result by pi.</summary>
  /// <param name="x">The value whose arc-tangent is to be computed.</param>
  /// <returns>The arc-tangent of `x`, divided by `pi`.</returns>
  public static double AtanPi(double x);

  /// <summary>Returns the largest value that compares less than a specified value.</summary>
  /// <param name="x">The value to be bitwise decremented.</param>
  /// <returns>The largest value that compares less than `x`.</returns>
  public static double BitDecrement(double x);

  /// <summary>Returns the smallest value that compares greater than a specified value.</summary>
  /// <param name="x">The value to be bitwise incremented.</param>
  /// <returns>The smallest value that compares greater than `x`.</returns>
  public static double BitIncrement(double x);

  /// <summary>Computes the cube-root of a value.</summary>
  /// <param name="x">The value whose cube-root is to be computed.</param>
  /// <returns>The cube-root of `x`.</returns>
  public static double Cbrt(double x);

  /// <summary>Computes the ceiling of a value.</summary>
  /// <param name="x">The value whose ceiling is to be computed.</param>
  /// <returns>The ceiling of `x`.</returns>
  public static double Ceiling(double x);

  /// <summary>Clamps a value to an inclusive minimum and maximum value.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static double Clamp(double value, double min, double max);

  /// <summary>Clamps a value to an inclusive minimum and maximum value using platform-specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static double ClampNative(double value, double min, double max);

  /// <summary>Compares this instance to a specified double-precision floating-point number and returns an integer that indicates whether the value of this instance is less than, equal to, or greater than the value of the specified double-precision floating-point number.</summary>
  /// <param name="value">A double-precision floating-point number to compare.</param>
  /// <returns>A signed number indicating the relative values of this instance and `value`. ``` Return Value`` Description```` Less than zero`` This instance is less than `value`, or this instance is not a number (`System.Double.NaN`) and `value` is a number.```` Zero`` This instance is equal to `value`, or both this instance and `value` are not a number (`System.Double.NaN`), `System.Double.PositiveInfinity`, or `System.Double.NegativeInfinity`.```` Greater than zero`` This instance is greater than `value`, or this instance is a number and `value` is not a number (`System.Double.NaN`).```</returns>
  public int CompareTo(double value);

  /// <summary>Compares this instance to a specified object and returns an integer that indicates whether the value of this instance is less than, equal to, or greater than the value of the specified object.</summary>
  /// <param name="value">An object to compare, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`value` is not a `System.Double`.</exception>
  /// <returns>A signed number indicating the relative values of this instance and `value`. ``` Value`` Description```` A negative integer`` This instance is less than `value`, or this instance is not a number (`System.Double.NaN`) and `value` is a number.```` Zero`` This instance is equal to `value`, or this instance and `value` are both `Double.NaN`, `System.Double.PositiveInfinity`, or `System.Double.NegativeInfinity````` A positive integer`` This instance is greater than `value`, OR this instance is a number and `value` is not a number (`System.Double.NaN`), OR `value` is `null`.```</returns>
  public int CompareTo(object value);

  /// <summary>Converts a value to a specified integer type using platform specific behavior on overflow.</summary>
  /// <param name="value">The value to be converted.</param>
  /// <returns>An instance of `TInteger` created from `value`.</returns>
  public static TInteger ConvertToIntegerNative<TInteger>(double value);

  /// <summary>Converts a value to a specified integer type using saturation on overflow</summary>
  /// <param name="value">The value to be converted.</param>
  /// <returns>An instance of `TInteger` created from `value`.</returns>
  public static TInteger ConvertToInteger<TInteger>(double value);

  /// <summary>Copies the sign of a value to the sign of another value.</summary>
  /// <param name="value">The value whose magnitude is used in the result.</param>
  /// <param name="sign">The value whose sign is used in the result.</param>
  /// <returns>A value with the magnitude of `value` and the sign of `sign`.</returns>
  public static double CopySign(double value, double sign);

  /// <summary>Computes the cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose cosine is to be computed.</param>
  /// <returns>The cosine of `x`.</returns>
  public static double Cos(double x);

  /// <summary>Computes the hyperbolic cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic cosine is to be computed.</param>
  /// <returns>The hyperbolic cosine of `x`.</returns>
  public static double Cosh(double x);

  /// <summary>Computes the cosine of a value that has been multipled by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, whose cosine is to be computed.</param>
  /// <returns>The cosine of `x` multiplied-by `pi`.</returns>
  public static double CosPi(double x);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static double CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static double CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static double CreateTruncating<TOther>(TOther value);

  /// <summary>Converts a given value from degrees to radians.</summary>
  /// <param name="degrees">The value to convert to radians.</param>
  /// <returns>The value of `degrees` converted to radians.</returns>
  public static double DegreesToRadians(double degrees);

  /// <summary>Returns a value indicating whether this instance and a specified `System.Double` object represent the same value.</summary>
  /// <param name="obj">A `System.Double` object to compare to this instance.</param>
  /// <returns>`true` if `obj` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(double obj);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance.</param>
  /// <returns>`true` if `obj` is an instance of `System.Double` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Computes `E` raised to a given power.</summary>
  /// <param name="x">The power to which `E` is raised.</param>
  /// <returns>`E` raised to the power of `x`.</returns>
  public static double Exp(double x);

  /// <summary>Computes `10` raised to a given power.</summary>
  /// <param name="x">The power to which `10` is raised.</param>
  /// <returns>`10``x```</returns>
  public static double Exp10(double x);

  /// <summary>Computes `10` raised to a given power and subtracts one.</summary>
  /// <param name="x">The power to which `10` is raised.</param>
  /// <returns>`10``x`` - 1`</returns>
  public static double Exp10M1(double x);

  /// <summary>Computes `2` raised to a given power.</summary>
  /// <param name="x">The power to which `2` is raised.</param>
  /// <returns>`2``x```</returns>
  public static double Exp2(double x);

  /// <summary>Computes `2` raised to a given power and subtracts one.</summary>
  /// <param name="x">The power to which `2` is raised.</param>
  /// <returns>`2``x`` - 1`</returns>
  public static double Exp2M1(double x);

  /// <summary>Computes `E` raised to a given power and subtracts one.</summary>
  /// <param name="x">The power to which `E` is raised.</param>
  /// <returns>`E``x`` - 1`</returns>
  public static double ExpM1(double x);

  /// <summary>Computes the floor of a value.</summary>
  /// <param name="x">The value whose floor is to be computed.</param>
  /// <returns>The floor of `x`.</returns>
  public static double Floor(double x);

  /// <summary>Computes the fused multiply-add of three values.</summary>
  /// <param name="left">The value that `right` multiplies.</param>
  /// <param name="right">The value that multiplies `left`.</param>
  /// <param name="addend">The value that is added to the product of `left` and `right`.</param>
  /// <returns>The result of `left` times `right` plus `addend` computed as one ternary operation.</returns>
  public static double FusedMultiplyAdd(double left, double right, double addend);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the `System.TypeCode` for value type `System.Double`.</summary>
  /// <returns>The enumerated constant, `System.TypeCode.Double`.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Computes the hypotenuse given two values representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The value to square and add to `y`.</param>
  /// <param name="y">The value to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static double Hypot(double x, double y);

  /// <summary>Computes the remainder of two values as specified by IEEE 754.</summary>
  /// <param name="left">The value that `right` divides.</param>
  /// <param name="right">The value that divides `left`.</param>
  /// <returns>The remainder of `left` divided-by `right` as specified by IEEE 754.</returns>
  public static double Ieee754Remainder(double left, double right);

  /// <summary>Computes the integer logarithm of a value.</summary>
  /// <param name="x">The value whose integer logarithm is to be computed.</param>
  /// <returns>The integer logarithm of `x`.</returns>
  public static int ILogB(double x);

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(double value);

  /// <summary>Determines whether the specified value is finite (zero, subnormal, or normal).</summary>
  /// <param name="d">A double-precision floating-point number.</param>
  /// <returns>`true` if the value is finite (zero, subnormal or normal); `false` otherwise.</returns>
  public static bool IsFinite(double d);

  /// <summary>Returns a value indicating whether the specified number evaluates to negative or positive infinity.</summary>
  /// <param name="d">A double-precision floating-point number.</param>
  /// <returns>`true` if `d` evaluates to `System.Double.PositiveInfinity` or `System.Double.NegativeInfinity`; otherwise, `false`.</returns>
  public static bool IsInfinity(double d);

  /// <summary>Determines if a value represents an integral value.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an integer; otherwise, `false`.</returns>
  public static bool IsInteger(double value);

  /// <summary>Returns a value that indicates whether the specified value is not a number (`System.Double.NaN`).</summary>
  /// <param name="d">A double-precision floating-point number.</param>
  /// <returns>`true` if `d` evaluates to `System.Double.NaN`; otherwise, `false`.</returns>
  public static bool IsNaN(double d);

  /// <summary>Determines whether the specified value is negative.</summary>
  /// <param name="d">A double-precision floating-point number.</param>
  /// <returns>`true` if the value is negative; `false` otherwise.</returns>
  public static bool IsNegative(double d);

  /// <summary>Returns a value indicating whether the specified number evaluates to negative infinity.</summary>
  /// <param name="d">A double-precision floating-point number.</param>
  /// <returns>`true` if `d` evaluates to `System.Double.NegativeInfinity`; otherwise, `false`.</returns>
  public static bool IsNegativeInfinity(double d);

  /// <summary>Determines whether the specified value is normal.</summary>
  /// <param name="d">A double-precision floating-point number.</param>
  /// <returns>`true` if the value is normal; `false` otherwise.</returns>
  public static bool IsNormal(double d);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(double value);

  /// <summary>Determines if a value is positive.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is positive; otherwise, `false`.</returns>
  public static bool IsPositive(double value);

  /// <summary>Returns a value indicating whether the specified number evaluates to positive infinity.</summary>
  /// <param name="d">A double-precision floating-point number.</param>
  /// <returns>`true` if `d` evaluates to `System.Double.PositiveInfinity`; otherwise, `false`.</returns>
  public static bool IsPositiveInfinity(double d);

  /// <summary>Determines if a value is a power of two.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a power of two; otherwise, `false`.</returns>
  public static bool IsPow2(double value);

  /// <summary>Determines if a value represents a real number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a real number; otherwise, `false`.</returns>
  public static bool IsRealNumber(double value);

  /// <summary>Determines whether the specified value is subnormal.</summary>
  /// <param name="d">A double-precision floating-point number.</param>
  /// <returns>`true` if the value is subnormal; `false` otherwise.</returns>
  public static bool IsSubnormal(double d);

  /// <summary>Performs a linear interpolation between two values based on the given weight.</summary>
  /// <param name="value1">The first value, which is intended to be the lower bound.</param>
  /// <param name="value2">The second value, which is intended to be the upper bound.</param>
  /// <param name="amount">A value, intended to be between 0 and 1, that indicates the weight of the interpolation.</param>
  /// <returns>The interpolated value.</returns>
  public static double Lerp(double value1, double value2, double amount);

  /// <summary>Computes the natural (`base-E` logarithm of a value.</summary>
  /// <param name="x">The value whose natural logarithm is to be computed.</param>
  /// <returns>The natural logarithm of `x`.</returns>
  public static double Log(double x);

  /// <summary>Computes the logarithm of a value in the specified base.</summary>
  /// <param name="x">The value whose logarithm is to be computed.</param>
  /// <param name="newBase">The base in which the logarithm is to be computed.</param>
  /// <returns>The base-`newBase` logarithm of `x`.</returns>
  public static double Log(double x, double newBase);

  /// <summary>Computes the base-10 logarithm of a value.</summary>
  /// <param name="x">The value whose base-10 logarithm is to be computed.</param>
  /// <returns>The base-10 logarithm of `x`.</returns>
  public static double Log10(double x);

  /// <summary>Computes the base-10 logarithm of a value plus one.</summary>
  /// <param name="x">The value to which one is added before computing the base-10 logarithm.</param>
  /// <returns>`log`10`(`x` + 1)`</returns>
  public static double Log10P1(double x);

  /// <summary>Computes the log2 of a value.</summary>
  /// <param name="value">The value whose log2 is to be computed.</param>
  /// <returns>The log2 of `value`.</returns>
  public static double Log2(double value);

  /// <summary>Computes the base-2 logarithm of a value plus one.</summary>
  /// <param name="x">The value to which one is added before computing the base-2 logarithm.</param>
  /// <returns>`log`2`(`x` + 1)`</returns>
  public static double Log2P1(double x);

  /// <summary>Computes the natural (`base-E`) logarithm of a value plus one.</summary>
  /// <param name="x">The value to which one is added before computing the natural logarithm.</param>
  /// <returns>`log`e`(`x` + 1)`</returns>
  public static double LogP1(double x);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static double Max(double x, double y);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static double MaxMagnitude(double x, double y);

  /// <summary>Compares two values to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static double MaxMagnitudeNumber(double x, double y);

  /// <summary>Compares two values to compute which is greater using platform-specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static double MaxNative(double x, double y);

  /// <summary>Compares two values to compute which is greater and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static double MaxNumber(double x, double y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static double Min(double x, double y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static double MinMagnitude(double x, double y);

  /// <summary>Compares two values to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static double MinMagnitudeNumber(double x, double y);

  /// <summary>Compares two values to compute which is lesser using platform-specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is lesser than `y`; otherwise, `y`.</returns>
  public static double MinNative(double x, double y);

  /// <summary>Compares two values to compute which is lesser and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static double MinNumber(double x, double y);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The value to be multiplied with `right`.</param>
  /// <param name="right">The value to be multiplied with `left`.</param>
  /// <param name="addend">The value to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static double MultiplyAddEstimate(double left, double right, double addend);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static double Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static double Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Converts a character span that contains the string representation of a number in a specified style and culture-specific format to its double-precision floating-point number equivalent.</summary>
  /// <param name="s">A character span that contains the number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicate the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Float` combined with `System.Globalization.NumberStyles.AllowThousands`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.FormatException">`s` does not represent a numeric value.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <returns>A double-precision floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static double Parse(ReadOnlySpan<char> s, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static double Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the string representation of a number to its double-precision floating-point number equivalent.</summary>
  /// <param name="s">A string that contains a number to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a number in a valid format.</exception>
  /// <exception cref="T:System.OverflowException">.NET Framework and .NET Core 2.2 and earlier versions only: `s` represents a number that is less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <returns>A double-precision floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static double Parse(string s);

  /// <summary>Converts the string representation of a number in a specified style to its double-precision floating-point number equivalent.</summary>
  /// <param name="s">A string that contains a number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicate the style elements that can be present in `s`. A typical value to specify is a combination of `System.Globalization.NumberStyles.Float` combined with `System.Globalization.NumberStyles.AllowThousands`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a number in a valid format.</exception>
  /// <exception cref="T:System.OverflowException">.NET Framework and .NET Core 2.2 and earlier versions only: `s` represents a number that is less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <returns>A double-precision floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static double Parse(string s, NumberStyles style);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its double-precision floating-point number equivalent.</summary>
  /// <param name="s">A string that contains a number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicate the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Float` combined with `System.Globalization.NumberStyles.AllowThousands`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a numeric value.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <exception cref="T:System.OverflowException">.NET Framework and .NET Core 2.2 and earlier versions only: `s` represents a number that is less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <returns>A double-precision floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static double Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified culture-specific format to its double-precision floating-point number equivalent.</summary>
  /// <param name="s">A string that contains a number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a number in a valid format.</exception>
  /// <exception cref="T:System.OverflowException">.NET Framework and .NET Core 2.2 and earlier versions only: `s` represents a number that is less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <returns>A double-precision floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static double Parse(string s, IFormatProvider provider);

  /// <summary>Computes a value raised to a given power.</summary>
  /// <param name="x">The value that is raised to the power of `x`.</param>
  /// <param name="y">The power to which `x` is raised.</param>
  /// <returns>`x` raised to the power of `y`.</returns>
  public static double Pow(double x, double y);

  /// <summary>Converts a given value from radians to degrees.</summary>
  /// <param name="radians">The value to convert to degrees.</param>
  /// <returns>The value of `radians` converted to degrees.</returns>
  public static double RadiansToDegrees(double radians);

  /// <summary>Computes an estimate of the reciprocal of a value.</summary>
  /// <param name="x">The value whose estimate of the reciprocal is to be computed.</param>
  /// <returns>An estimate of the reciprocal of `x`.</returns>
  public static double ReciprocalEstimate(double x);

  /// <summary>Computes an estimate of the reciprocal square root of a value.</summary>
  /// <param name="x">The value whose estimate of the reciprocal square root is to be computed.</param>
  /// <returns>An estimate of the reciprocal square root of `x`.</returns>
  public static double ReciprocalSqrtEstimate(double x);

  /// <summary>Computes the n-th root of a value.</summary>
  /// <param name="x">The value whose `n`-th root is to be computed.</param>
  /// <param name="n">The degree of the root to be computed.</param>
  /// <returns>The `n`-th root of `x`.</returns>
  public static double RootN(double x, int n);

  /// <summary>Rounds a value to the nearest integer using the default rounding mode (`System.MidpointRounding.ToEven`).</summary>
  /// <param name="x">The value to round.</param>
  /// <returns>The result of rounding `x` to the nearest integer using the default rounding mode.</returns>
  public static double Round(double x);

  /// <summary>Rounds a value to a specified number of fractional-digits using the default rounding mode (`System.MidpointRounding.ToEven`).</summary>
  /// <param name="x">The value to round.</param>
  /// <param name="digits">The number of fractional digits to which `x` should be rounded.</param>
  /// <returns>The result of rounding `x` to `digits` fractional-digits using the default rounding mode.</returns>
  public static double Round(double x, int digits);

  /// <summary>Rounds a value to a specified number of fractional-digits using the default rounding mode (`System.MidpointRounding.ToEven`).</summary>
  /// <param name="x">The value to round.</param>
  /// <param name="digits">The number of fractional digits to which `x` should be rounded.</param>
  /// <param name="mode">The mode under which `x` should be rounded.</param>
  /// <returns>The result of rounding `x` to `digits` fractional-digits using `mode`.</returns>
  public static double Round(double x, int digits, MidpointRounding mode);

  /// <summary>Rounds a value to the nearest integer using the specified rounding mode.</summary>
  /// <param name="x">The value to round.</param>
  /// <param name="mode">The mode under which `x` should be rounded.</param>
  /// <returns>The result of rounding `x` to the nearest integer using `mode`.</returns>
  public static double Round(double x, MidpointRounding mode);

  /// <summary>Computes the product of a value and its base-radix raised to the specified power.</summary>
  /// <param name="x">The value that base-radix raised to the power of `n` multiplies.</param>
  /// <param name="n">The value to which base-radix is raised before multipliying `x`.</param>
  /// <returns>The product of `x` and base-radix raised to the power of `n`.</returns>
  public static double ScaleB(double x, int n);

  /// <summary>Computes the sign of a value.</summary>
  /// <param name="value">The value whose sign is to be computed.</param>
  /// <returns>A positive value if `value` is positive, `System.Numerics.INumberBase.Zero` if `value` is zero, and a negative value if `value` is negative.</returns>
  public static int Sign(double value);

  /// <summary>Computes the sine of a value.</summary>
  /// <param name="x">The value, in radians, whose sine is to be computed.</param>
  /// <returns>The sine of `x`.</returns>
  public static double Sin(double x);

  /// <summary>Computes the sine and cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose sine and cosine are to be computed.</param>
  /// <returns>The sine and cosine of `x`.</returns>
  public static ValueTuple<double,double> SinCos(double x);

  /// <summary>Computes the sine and cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose sine and cosine are to be computed.</param>
  /// <returns>The sine and cosine of `x`.</returns>
  public static ValueTuple<double,double> SinCosPi(double x);

  /// <summary>Computes the hyperbolic sine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic sine is to be computed.</param>
  /// <returns>The hyperbolic sine of `x`.</returns>
  public static double Sinh(double x);

  /// <summary>Computes the sine of a value that has been multiplied by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, that is multipled by `pi` before computing its sine.</param>
  /// <returns>The sine of `x` multiplied-by `pi`.</returns>
  public static double SinPi(double x);

  /// <summary>Computes the square-root of a value.</summary>
  /// <param name="x">The value whose square-root is to be computed.</param>
  /// <returns>The square-root of `x`.</returns>
  public static double Sqrt(double x);

  /// <summary>Computes the tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose tangent is to be computed.</param>
  /// <returns>The tangent of `x`.</returns>
  public static double Tan(double x);

  /// <summary>Computes the hyperbolic tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic tangent is to be computed.</param>
  /// <returns>The hyperbolic tangent of `x`.</returns>
  public static double Tanh(double x);

  /// <summary>Computes the tangent of a value that has been multipled by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, that is multipled by `pi` before computing its tangent.</param>
  /// <returns>The tangent of `x` multiplied-by `pi`.</returns>
  public static double TanPi(double x);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation.</summary>
  /// <returns>The string representation of the value of this instance.</returns>
  public string ToString();

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the value of this instance as specified by `provider`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation, using the specified format.</summary>
  /// <param name="format">A numeric format string.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format`.</returns>
  public string ToString(string format);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified format and culture-specific format information.</summary>
  /// <param name="format">A numeric format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the value of this instance as specified by `format` and `provider`.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Truncates a value.</summary>
  /// <param name="x">The value to truncate.</param>
  /// <returns>The truncation of `x`.</returns>
  public static double Truncate(double x);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current double instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to convert a UTF-8 character span containing the string representation of a number to its double-precision floating-point number equivalent.</summary>
  /// <param name="utf8Text">A read-only UTF-8 character span that contains the number to convert.</param>
  /// <param name="result">When this method returns, contains a double-precision floating-point number equivalent of the numeric value or symbol contained in `utf8Text` if the conversion succeeded or zero if the conversion failed. The conversion fails if the `utf8Text` is `System.ReadOnlySpan.Empty` or is not in a valid format. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `utf8Text` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out double result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out double result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out double result);

  /// <summary>Converts the span representation of a number in a specified style and culture-specific format to its double-precision floating-point number equivalent. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">A character span that contains the string representation of the number to convert.</param>
  /// <param name="result">When this method returns, contains the double-precision floating-point number equivalent of the numeric value or symbol contained in `s` parameter, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or empty. If `s` is a valid number less than `System.Double.MinValue`, `result` is `System.Double.NegativeInfinity`. If `s` is a valid number greater than `System.Double.MaxValue`, `result` is `System.Double.PositiveInfinity`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out double result);

  /// <summary>Converts a character span containing the string representation of a number in a specified style and culture-specific format to its double-precision floating-point number equivalent. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">A read-only character span that contains the number to convert.</param>
  /// <param name="style">A bitwise combination of `System.Globalization.NumberStyles` values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.NumberStyles.Float` combined with `System.Globalization.NumberStyles.AllowThousands`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns and if the conversion succeeded, contains a double-precision floating-point number equivalent of the numeric value or symbol contained in `s`. Contains zero if the conversion failed. The conversion fails if the `s` parameter is `null`, an empty character span, or not a number in a format compliant with `style`. If `s` is a valid number less than `System.Double.MinValue`, `result` is `System.Double.NegativeInfinity`. If `s` is a valid number greater than `System.Double.MaxValue`, `result` is `System.Double.PositiveInfinity`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out double result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out double result);

  /// <summary>Converts the string representation of a number to its double-precision floating-point number equivalent. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="result">When this method returns, contains the double-precision floating-point number equivalent of the `s` parameter, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty` or is not a number in a valid format. It also fails on .NET Framework and .NET Core 2.2 and earlier versions if `s` represents a number less than `System.Double.MinValue` or greater than `System.Double.MaxValue`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out double result);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its double-precision floating-point number equivalent. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="style">A bitwise combination of `System.Globalization.NumberStyles` values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.NumberStyles.Float` combined with `System.Globalization.NumberStyles.AllowThousands`.</param>
  /// <param name="provider">An `System.IFormatProvider` that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains a double-precision floating-point number equivalent of the numeric value or symbol contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty` or is not in a format compliant with `style`, or if `style` is not a valid combination of `System.Globalization.NumberStyles` enumeration constants. It also fails on .NET Framework or .NET Core 2.2 and earlier versions if `s` represents a number less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out double result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out double result);

  /// <summary>Call `Double.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out double result, out int charsConsumed);

  /// <summary>Call `Double.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out double result, out int bytesConsumed);

  /// <summary>Call `Double.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out double result, out int charsConsumed);
}
