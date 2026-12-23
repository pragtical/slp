using System.Runtime.InteropServices;

/// <summary>`System.Runtime.InteropServices.NFloat` is an immutable value type that represents a floating type that has the same size as the native integer size. It is meant to be used as an exchange type at the managed/unmanaged boundary to accurately represent in managed code unmanaged APIs that use a type alias for C or C++'s `float` on 32-bit platforms or `double` on 64-bit platforms, such as the CGFloat type in libraries provided by Apple.</summary>
public struct NFloat {

  /// <summary>Gets the mathematical constant `e`.</summary>
  public static NFloat E { get; }

  /// <summary>Represents the smallest positive NFloat value that is greater than zero.</summary>
  public static NFloat Epsilon { get; }

  /// <summary>Represents the largest finite value of a NFloat.</summary>
  public static NFloat MaxValue { get; }

  /// <summary>Represents the smallest finite value of a NFloat.</summary>
  public static NFloat MinValue { get; }

  /// <summary>Represents a value that is not a number (NaN).</summary>
  public static NFloat NaN { get; }

  /// <summary>Represents negative infinity.</summary>
  public static NFloat NegativeInfinity { get; }

  /// <summary>Gets a value that represents negative `zero`.</summary>
  public static NFloat NegativeZero { get; }

  /// <summary>Gets the mathematical constant `pi`.</summary>
  public static NFloat Pi { get; }

  /// <summary>Represents positive infinity.</summary>
  public static NFloat PositiveInfinity { get; }

  /// <summary>Gets the size, in bytes, of an NFloat.</summary>
  public static int Size { get; }

  /// <summary>Gets the mathematical constant `tau`.</summary>
  public static NFloat Tau { get; }

  /// <summary>The underlying floating-point value of this instance.</summary>
  public double Value { get; }

  /// <summary>Constructs an instance from a 64-bit floating point value.</summary>
  /// <param name="value">The floating-point value.</param>
  public NFloat(double value);

  /// <summary>Constructs an instance from a 32-bit floating point value.</summary>
  /// <param name="value">The floating-point value.</param>
  public NFloat(float value);

  /// <summary>Computes the absolute of a value.</summary>
  /// <param name="value">The value for which to get its absolute.</param>
  /// <returns>The absolute of `value`.</returns>
  public static NFloat Abs(NFloat value);

  /// <summary>Computes the arc-cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose arc-cosine is to be computed.</param>
  /// <returns>The arc-cosine of `x`.</returns>
  public static NFloat Acos(NFloat x);

  /// <summary>Computes the hyperbolic arc-cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic arc-cosine is to be computed.</param>
  /// <returns>The hyperbolic arc-cosine of `x`.</returns>
  public static NFloat Acosh(NFloat x);

  /// <summary>Computes the arc-cosine of a value and divides the result by `pi`.</summary>
  /// <param name="x">The value whose arc-cosine is to be computed.</param>
  /// <returns>The arc-cosine of `x`, divided by `pi`.</returns>
  public static NFloat AcosPi(NFloat x);

  /// <summary>Computes the arc-sine of a value.</summary>
  /// <param name="x">The value, in radians, whose arc-sine is to be computed.</param>
  /// <returns>The arc-sine of `x`.</returns>
  public static NFloat Asin(NFloat x);

  /// <summary>Computes the hyperbolic arc-sine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic arc-sine is to be computed.</param>
  /// <returns>The hyperbolic arc-sine of `x`.</returns>
  public static NFloat Asinh(NFloat x);

  /// <summary>Computes the arc-sine of a value and divides the result by `pi`.</summary>
  /// <param name="x">The value whose arc-sine is to be computed.</param>
  /// <returns>The arc-sine of `x`, divided by `pi`.</returns>
  public static NFloat AsinPi(NFloat x);

  /// <summary>Computes the arc-tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose arc-tangent is to be computed.</param>
  /// <returns>The arc-tangent of `x`.</returns>
  public static NFloat Atan(NFloat x);

  /// <summary>Computes the arc-tangent of the quotient of two values.</summary>
  /// <param name="y">The y-coordinate of a point.</param>
  /// <param name="x">The x-coordinate of a point.</param>
  /// <returns>The arc-tangent of `y` divided-by `x`.</returns>
  public static NFloat Atan2(NFloat y, NFloat x);

  /// <summary>Computes the arc-tangent for the quotient of two values and divides the result by `pi`.</summary>
  /// <param name="y">The y-coordinate of a point.</param>
  /// <param name="x">The x-coordinate of a point.</param>
  /// <returns>The arc-tangent of `y` divided-by `x`, divided by `pi`.</returns>
  public static NFloat Atan2Pi(NFloat y, NFloat x);

  /// <summary>Computes the hyperbolic arc-tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic arc-tangent is to be computed.</param>
  /// <returns>The hyperbolic arc-tangent of `x`.</returns>
  public static NFloat Atanh(NFloat x);

  /// <summary>Computes the arc-tangent of a value and divides the result by pi.</summary>
  /// <param name="x">The value whose arc-tangent is to be computed.</param>
  /// <returns>The arc-tangent of `x`, divided by `pi`.</returns>
  public static NFloat AtanPi(NFloat x);

  /// <summary>Decrements a value to the smallest value that compares less than a given value.</summary>
  /// <param name="x">The value to be bitwise decremented.</param>
  /// <returns>The smallest value that compares less than `x`.</returns>
  public static NFloat BitDecrement(NFloat x);

  /// <summary>Increments a value to the smallest value that compares greater than a given value.</summary>
  /// <param name="x">The value to be bitwise incremented.</param>
  /// <returns>The smallest value that compares greater than `x`.</returns>
  public static NFloat BitIncrement(NFloat x);

  /// <summary>Computes the cube-root of a value.</summary>
  /// <param name="x">The value whose cube-root is to be computed.</param>
  /// <returns>The cube-root of `x`.</returns>
  public static NFloat Cbrt(NFloat x);

  /// <summary>Computes the ceiling of a value.</summary>
  /// <param name="x">The value whose ceiling is to be computed.</param>
  /// <returns>The ceiling of `x`.</returns>
  public static NFloat Ceiling(NFloat x);

  /// <summary>Clamps a value to an inclusive minimum and maximum value.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static NFloat Clamp(NFloat value, NFloat min, NFloat max);

  /// <summary>Clamps a value to an inclusive minimum and maximum value using platform-specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static NFloat ClampNative(NFloat value, NFloat min, NFloat max);

  /// <summary>Compares this instance to a specified object and returns an integer that indicates whether the value of this instance is less than, equal to, or greater than the value of the specified object.</summary>
  /// <param name="obj">An object to compare, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`obj` is not a `System.Runtime.InteropServices.NFloat`.</exception>
  /// <returns>A signed number indicating the relative values of this instance and `obj`. ```Return Value``Description````Less than zero``This instance is less than `obj`, or this instance is not a number and `obj` is a number.````Zero``This instance is equal to `obj`, or both this instance and `obj` are not a number.````Greater than zero``This instance is greater than `obj`, or this instance is a number and `obj` is not a number or `obj` is `null`.```</returns>
  public int CompareTo(object obj);

  /// <summary>Compares this instance to a specified floating-point number and returns an integer that indicates whether the value of this instance is less than, equal to, or greater than the value of the specified floating-point number.</summary>
  /// <param name="other">A floating-point number to compare.</param>
  /// <returns>A signed number indicating the relative values of this instance and `other`. ```Return Value``Description````Less than zero``This instance is less than `other`, or this instance is not a number and `other` is a number.````Zero``This instance is equal to `other`, or both this instance and `other` are not a number.````Greater than zero``This instance is greater than `other`, or this instance is a number and `other` is not a number.```</returns>
  public int CompareTo(NFloat other);

  /// <summary>Converts a value to a specified integer type using saturation on overflow</summary>
  /// <param name="value">The value to be converted.</param>
  /// <returns>An instance of `TInteger` created from `value`.</returns>
  public static TInteger ConvertToInteger<TInteger>(NFloat value);

  /// <summary>Converts a value to a specified integer type using platform specific behavior on overflow.</summary>
  /// <param name="value">The value to be converted.</param>
  /// <returns>An instance of `TInteger` created from `value`.</returns>
  public static TInteger ConvertToIntegerNative<TInteger>(NFloat value);

  /// <summary>Copies the sign of a value to the sign of another value.</summary>
  /// <param name="value">The value whose magnitude is used in the result.</param>
  /// <param name="sign">The value whose sign is used in the result.</param>
  /// <returns>A value with the magnitude of `value` and the sign of `sign`.</returns>
  public static NFloat CopySign(NFloat value, NFloat sign);

  /// <summary>Computes the cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose cosine is to be computed.</param>
  /// <returns>The cosine of `x`.</returns>
  public static NFloat Cos(NFloat x);

  /// <summary>Computes the hyperbolic cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic cosine is to be computed.</param>
  /// <returns>The hyperbolic cosine of `x`.</returns>
  public static NFloat Cosh(NFloat x);

  /// <summary>Computes the cosine of a value that has been multipled by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, whose cosine is to be computed.</param>
  /// <returns>The cosine of `x` multiplied-by `pi`.</returns>
  public static NFloat CosPi(NFloat x);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static NFloat CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static NFloat CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static NFloat CreateTruncating<TOther>(TOther value);

  /// <summary>Converts a given value from degrees to radians.</summary>
  /// <param name="degrees">The value to convert to radians.</param>
  /// <returns>The value of `degrees` converted to radians.</returns>
  public static NFloat DegreesToRadians(NFloat degrees);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance.</param>
  /// <returns>`true` if `o` is an instance of `System.Runtime.InteropServices.NFloat` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value indicating whether this instance is equal to a specified `System.Runtime.InteropServices.CLong` value.</summary>
  /// <param name="other">An `System.Runtime.InteropServices.NFloat` value to compare to this instance.</param>
  /// <returns>`true` if `other` has the same value as this instance; otherwise, `false`.</returns>
  public bool Equals(NFloat other);

  /// <summary>Computes `E` raised to a given power.</summary>
  /// <param name="x">The power to which `E` is raised.</param>
  /// <returns>`E` raised to the power of `x`.</returns>
  public static NFloat Exp(NFloat x);

  /// <summary>Computes `10` raised to a given power.</summary>
  /// <param name="x">The power to which `10` is raised.</param>
  /// <returns>`10``x```</returns>
  public static NFloat Exp10(NFloat x);

  /// <summary>Computes `10` raised to a given power and subtracts one.</summary>
  /// <param name="x">The power to which `10` is raised.</param>
  /// <returns>`10``x`` - 1`</returns>
  public static NFloat Exp10M1(NFloat x);

  /// <summary>Computes `2` raised to a given power.</summary>
  /// <param name="x">The power to which `2` is raised.</param>
  /// <returns>`2``x```</returns>
  public static NFloat Exp2(NFloat x);

  /// <summary>Computes `2` raised to a given power and subtracts one.</summary>
  /// <param name="x">The power to which `2` is raised.</param>
  /// <returns>`2``x`` - 1`</returns>
  public static NFloat Exp2M1(NFloat x);

  /// <summary>Computes `E` raised to a given power and subtracts one.</summary>
  /// <param name="x">The power to which `E` is raised.</param>
  /// <returns>`E``x`` - 1`</returns>
  public static NFloat ExpM1(NFloat x);

  /// <summary>Computes the floor of a value.</summary>
  /// <param name="x">The value whose floor is to be computed.</param>
  /// <returns>The floor of `x`.</returns>
  public static NFloat Floor(NFloat x);

  /// <summary>Computes the fused multiply-add of three values.</summary>
  /// <param name="left">The value that `right` multiplies.</param>
  /// <param name="right">The value that multiplies `left`.</param>
  /// <param name="addend">The value that is added to the product of `left` and `right`.</param>
  /// <returns>The result of `left` times `right` plus `addend` computed as one ternary operation.</returns>
  public static NFloat FusedMultiplyAdd(NFloat left, NFloat right, NFloat addend);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Computes the hypotenuse given two values representing the lengths of the shorter sides in a right-angled triangle.</summary>
  /// <param name="x">The value to square and add to `y`.</param>
  /// <param name="y">The value to square and add to `x`.</param>
  /// <returns>The square root of `x`-squared plus `y`-squared.</returns>
  public static NFloat Hypot(NFloat x, NFloat y);

  /// <summary>Computes the remainder of two values as specified by IEEE 754.</summary>
  /// <param name="left">The value that `right` divides.</param>
  /// <param name="right">The value that divides `left`.</param>
  /// <returns>The remainder of `left` divided by `right` as specified by IEEE 754.</returns>
  public static NFloat Ieee754Remainder(NFloat left, NFloat right);

  /// <summary>Computes the integer logarithm of a value.</summary>
  /// <param name="x">The value whose integer logarithm is to be computed.</param>
  /// <returns>The integer logarithm of `x`.</returns>
  public static int ILogB(NFloat x);

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(NFloat value);

  /// <summary>Determines whether the specified value is finite (zero, subnormal, or normal).</summary>
  /// <param name="value">The floating-point value.</param>
  /// <returns>`true` if the value is finite (zero, subnormal or normal); `false` otherwise.</returns>
  public static bool IsFinite(NFloat value);

  /// <summary>Determines whether the specified value is infinite (positive or negative infinity).</summary>
  /// <param name="value">The floating-point value.</param>
  /// <returns>`true` if the value is infinite (positive or negative infinity); `false` otherwise.</returns>
  public static bool IsInfinity(NFloat value);

  /// <summary>Determines if a value represents an integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an integer; otherwise, `false`.</returns>
  public static bool IsInteger(NFloat value);

  /// <summary>Determines whether the specified value is NaN (not a number).</summary>
  /// <param name="value">The floating-point value.</param>
  /// <returns>`true` if the value is NaN (not a number); `false` otherwise.</returns>
  public static bool IsNaN(NFloat value);

  /// <summary>Determines whether the specified value is negative.</summary>
  /// <param name="value">The floating-point value.</param>
  /// <returns>`true` if the value is negative; `false` otherwise.</returns>
  public static bool IsNegative(NFloat value);

  /// <summary>Determines whether the specified value is negative infinity.</summary>
  /// <param name="value">The floating-point value.</param>
  /// <returns>`true` if the value is negative infinity; `false` otherwise.</returns>
  public static bool IsNegativeInfinity(NFloat value);

  /// <summary>Determines whether the specified value is normal.</summary>
  /// <param name="value">The floating-point value.</param>
  /// <returns>`true` if the value is normal; `false` otherwise.</returns>
  public static bool IsNormal(NFloat value);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(NFloat value);

  /// <summary>Determines if a value is positive.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is positive; otherwise, `false`.</returns>
  public static bool IsPositive(NFloat value);

  /// <summary>Determines whether the specified value is positive infinity.</summary>
  /// <param name="value">The floating-point value.</param>
  /// <returns>`true` if the value is positive infinity; `false` otherwise.</returns>
  public static bool IsPositiveInfinity(NFloat value);

  /// <summary>Determines if a value is a power of two.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a power of two; otherwise, `false`.</returns>
  public static bool IsPow2(NFloat value);

  /// <summary>Determines if a value represents a real number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a real number; otherwise, `false`.</returns>
  public static bool IsRealNumber(NFloat value);

  /// <summary>Determines whether the specified value is subnormal.</summary>
  /// <param name="value">The floating-point value.</param>
  /// <returns>`true` if the value is subnormal; `false` otherwise.</returns>
  public static bool IsSubnormal(NFloat value);

  /// <summary>Performs a linear interpolation between two values based on the given weight.</summary>
  /// <param name="value1">The first value, which is intended to be the lower bound.</param>
  /// <param name="value2">The second value, which is intended to be the upper bound.</param>
  /// <param name="amount">A value, intended to be between 0 and 1, that indicates the weight of the interpolation.</param>
  /// <returns>The interpolated value.</returns>
  public static NFloat Lerp(NFloat value1, NFloat value2, NFloat amount);

  /// <summary>Computes the natural (`base-E` logarithm of a value.</summary>
  /// <param name="x">The value whose natural logarithm is to be computed.</param>
  /// <returns>The natural logarithm of `x`.</returns>
  public static NFloat Log(NFloat x);

  /// <summary>Computes the logarithm of a value in the specified base.</summary>
  /// <param name="x">The value whose logarithm is to be computed.</param>
  /// <param name="newBase">The base in which the logarithm is to be computed.</param>
  /// <returns>The base-`newBase` logarithm of `x`.</returns>
  public static NFloat Log(NFloat x, NFloat newBase);

  /// <summary>Computes the base-10 logarithm of a value.</summary>
  /// <param name="x">The value whose base-10 logarithm is to be computed.</param>
  /// <returns>The base-10 logarithm of `x`.</returns>
  public static NFloat Log10(NFloat x);

  /// <summary>Computes the base-10 logarithm of a value plus one.</summary>
  /// <param name="x">The value to which one is added before computing the base-10 logarithm.</param>
  /// <returns>`log`10`(`x` + 1)`</returns>
  public static NFloat Log10P1(NFloat x);

  /// <summary>Computes the log2 of a value.</summary>
  /// <param name="value">The value whose log2 is to be computed.</param>
  /// <returns>The log2 of `value`.</returns>
  public static NFloat Log2(NFloat value);

  /// <summary>Computes the base-2 logarithm of a value plus one.</summary>
  /// <param name="x">The value to which one is added before computing the base-2 logarithm.</param>
  /// <returns>`log`2`(`x` + 1)`</returns>
  public static NFloat Log2P1(NFloat x);

  /// <summary>Computes the natural (`base-E`) logarithm of a value plus one.</summary>
  /// <param name="x">The value to which one is added before computing the natural logarithm.</param>
  /// <returns>`log`e`(`x` + 1)`</returns>
  public static NFloat LogP1(NFloat x);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static NFloat Max(NFloat x, NFloat y);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static NFloat MaxMagnitude(NFloat x, NFloat y);

  /// <summary>Compares two values to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static NFloat MaxMagnitudeNumber(NFloat x, NFloat y);

  /// <summary>Compares two values to compute which is greater using platform-specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static NFloat MaxNative(NFloat x, NFloat y);

  /// <summary>Compares two values to compute which is greater and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static NFloat MaxNumber(NFloat x, NFloat y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static NFloat Min(NFloat x, NFloat y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static NFloat MinMagnitude(NFloat x, NFloat y);

  /// <summary>Compares two values to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static NFloat MinMagnitudeNumber(NFloat x, NFloat y);

  /// <summary>Compares two values to compute which is lesser using platform-specific behavior for `NaN` and `NegativeZero`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is lesser than `y`; otherwise, `y`.</returns>
  public static NFloat MinNative(NFloat x, NFloat y);

  /// <summary>Compares two values to compute which is lesser and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static NFloat MinNumber(NFloat x, NFloat y);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The value to be multiplied with `right`.</param>
  /// <param name="right">The value to be multiplied with `left`.</param>
  /// <param name="addend">The value to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static NFloat MultiplyAddEstimate(NFloat left, NFloat right, NFloat addend);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static NFloat Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static NFloat Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Converts a character span that contains the string representation of a number in a specified style and culture-specific format to its floating-point number equivalent.</summary>
  /// <param name="s">A character span that contains the number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicate the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a number in a valid format.</exception>
  /// <returns>A floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static NFloat Parse(ReadOnlySpan<char> s, NumberStyles style = 231, IFormatProvider provider = default);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static NFloat Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the string representation of a number to its floating-point number equivalent.</summary>
  /// <param name="s">A string that contains the number to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a number in a valid format.</exception>
  /// <returns>A floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static NFloat Parse(string s);

  /// <summary>Converts the string representation of a number in a specified style to its floating-point number equivalent.</summary>
  /// <param name="s">A string that contains the number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicate the style elements that can be present in `s`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a number in a valid format.</exception>
  /// <returns>A floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static NFloat Parse(string s, NumberStyles style);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its floating-point number equivalent.</summary>
  /// <param name="s">A string that contains the number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicate the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a number in a valid format.</exception>
  /// <returns>A floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static NFloat Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified culture-specific format to its floating-point number equivalent.</summary>
  /// <param name="s">A string that contains the number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a number in a valid format.</exception>
  /// <returns>A floating-point number that is equivalent to the numeric value or symbol specified in `s`.</returns>
  public static NFloat Parse(string s, IFormatProvider provider);

  /// <summary>Computes a value raised to a given power.</summary>
  /// <param name="x">The value that's raised to the power of `x`.</param>
  /// <param name="y">The power to which `x` is raised.</param>
  /// <returns>`x` raised to the power of `y`.</returns>
  public static NFloat Pow(NFloat x, NFloat y);

  /// <summary>Converts a given value from radians to degrees.</summary>
  /// <param name="radians">The value to convert to degrees.</param>
  /// <returns>The value of `radians` converted to degrees.</returns>
  public static NFloat RadiansToDegrees(NFloat radians);

  /// <summary>Computes an estimate of the reciprocal of a value.</summary>
  /// <param name="x">The value whose estimate of the reciprocal is to be computed.</param>
  /// <returns>An estimate of the reciprocal of `x`.</returns>
  public static NFloat ReciprocalEstimate(NFloat x);

  /// <summary>Computes an estimate of the reciprocal square root of a value.</summary>
  /// <param name="x">The value whose estimate of the reciprocal square root is to be computed.</param>
  /// <returns>An estimate of the reciprocal square root of `x`.</returns>
  public static NFloat ReciprocalSqrtEstimate(NFloat x);

  /// <summary>Computes the n-th root of a value.</summary>
  /// <param name="x">The value whose `n`-th root is to be computed.</param>
  /// <param name="n">The degree of the root to be computed.</param>
  /// <returns>The `n`-th root of `x`.</returns>
  public static NFloat RootN(NFloat x, int n);

  /// <summary>Rounds a value to the nearest integer using the default rounding mode (`System.MidpointRounding.ToEven`).</summary>
  /// <param name="x">The value to round.</param>
  /// <returns>The result of rounding `x` to the nearest integer using the default rounding mode.</returns>
  public static NFloat Round(NFloat x);

  /// <summary>Rounds a value to a specified number of fractional-digits using the default rounding mode (`System.MidpointRounding.ToEven`).</summary>
  /// <param name="x">The value to round.</param>
  /// <param name="digits">The number of fractional digits to which `x` should be rounded.</param>
  /// <returns>The result of rounding `x` to `digits` fractional-digits using the default rounding mode.</returns>
  public static NFloat Round(NFloat x, int digits);

  /// <summary>Rounds a value to a specified number of fractional-digits using the default rounding mode (`System.MidpointRounding.ToEven`).</summary>
  /// <param name="x">The value to round.</param>
  /// <param name="digits">The number of fractional digits to which `x` should be rounded.</param>
  /// <param name="mode">The mode under which `x` should be rounded.</param>
  /// <returns>The result of rounding `x` to `digits` fractional-digits using `mode`.</returns>
  public static NFloat Round(NFloat x, int digits, MidpointRounding mode);

  /// <summary>Rounds a value to the nearest integer using the specified rounding mode.</summary>
  /// <param name="x">The value to round.</param>
  /// <param name="mode">The mode under which `x` should be rounded.</param>
  /// <returns>The result of rounding `x` to the nearest integer using `mode`.</returns>
  public static NFloat Round(NFloat x, MidpointRounding mode);

  /// <summary>Computes the product of a value and its base-radix raised to the specified power.</summary>
  /// <param name="x">The value that base-radix raised to the power of `n` multiplies.</param>
  /// <param name="n">The value to which base-radix is raised before multipliying `x`.</param>
  /// <returns>The product of `x` and base-radix raised to the power of `n`.</returns>
  public static NFloat ScaleB(NFloat x, int n);

  /// <summary>Computes the sign of a value.</summary>
  /// <param name="value">The value whose sign is to be computed.</param>
  /// <returns>A positive value if `value` is positive, `System.Numerics.INumberBase.Zero` if `value` is zero, and a negative value if `value` is negative.</returns>
  public static int Sign(NFloat value);

  /// <summary>Computes the sine of a value.</summary>
  /// <param name="x">The value, in radians, whose sine is to be computed.</param>
  /// <returns>The sine of `x`.</returns>
  public static NFloat Sin(NFloat x);

  /// <summary>Computes the sine and cosine of a value.</summary>
  /// <param name="x">The value, in radians, whose sine and cosine are to be computed.</param>
  /// <returns>The sine and cosine of `x`.</returns>
  public static ValueTuple<NFloat,NFloat> SinCos(NFloat x);

  /// <summary>Computes the sine and cosine of a value.</summary>
  /// <param name="x">The value, in half-revolutions, that is multipled by `pi` before computing its sine and cosine.</param>
  /// <returns>The sine and cosine of `x`.</returns>
  public static ValueTuple<NFloat,NFloat> SinCosPi(NFloat x);

  /// <summary>Computes the hyperbolic sine of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic sine is to be computed.</param>
  /// <returns>The hyperbolic sine of `x`.</returns>
  public static NFloat Sinh(NFloat x);

  /// <summary>Computes the sine of a value that has been multiplied by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, that is multipled by `pi` before computing its sine.</param>
  /// <returns>The sine of `x` multiplied-by `pi`.</returns>
  public static NFloat SinPi(NFloat x);

  /// <summary>Computes the square-root of a value.</summary>
  /// <param name="x">The value whose square-root is to be computed.</param>
  /// <returns>The square-root of `x`.</returns>
  public static NFloat Sqrt(NFloat x);

  /// <summary>Computes the tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose tangent is to be computed.</param>
  /// <returns>The tangent of `x`.</returns>
  public static NFloat Tan(NFloat x);

  /// <summary>Computes the hyperbolic tangent of a value.</summary>
  /// <param name="x">The value, in radians, whose hyperbolic tangent is to be computed.</param>
  /// <returns>The hyperbolic tangent of `x`.</returns>
  public static NFloat Tanh(NFloat x);

  /// <summary>Computes the tangent of a value that has been multipled by `pi`.</summary>
  /// <param name="x">The value, in half-revolutions, that is multipled by `pi` before computing its tangent.</param>
  /// <returns>The tangent of `x` multiplied-by `pi`.</returns>
  public static NFloat TanPi(NFloat x);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation.</summary>
  /// <returns>The string representation of the value of this instance.</returns>
  public string ToString();

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the value of this instance as specified by `provider`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified format.</summary>
  /// <param name="format">A numeric format string.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format`.</returns>
  public string ToString(string format);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified format and culture-specific format information.</summary>
  /// <param name="format">A numeric format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format` and `provider`.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Truncates a value.</summary>
  /// <param name="x">The value to truncate.</param>
  /// <returns>The truncation of `x`.</returns>
  public static NFloat Truncate(NFloat x);

  /// <summary>Tries to format the value of the current instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out NFloat result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out NFloat result);

  /// <summary>Tries to convert a UTF-8 character span containing the string representation of a number to its floating-point number equivalent.</summary>
  /// <param name="utf8Text">A read-only UTF-8 character span that contains the number to convert.</param>
  /// <param name="result">When this method returns, contains a floating-point number equivalent of the numeric value or symbol contained in `utf8Text` if the conversion succeeded or zero if the conversion failed. The conversion fails if the `utf8Text` is `System.ReadOnlySpan.Empty` or is not in a valid format. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `utf8Text` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out NFloat result);

  /// <summary>Tries to convert a character span containing the string representation of a number in a specified style and culture-specific format to its floating-point number equivalent.</summary>
  /// <param name="s">A read-only character span that contains the number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicate the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains a floating-point number equivalent of the numeric value or symbol contained in `s` if the conversion succeeded or zero if the conversion failed. The conversion fails if the `s` is `System.String.Empty` or is not in a format compliant with `style`, or if `style` is not a valid combination of `System.Globalization.NumberStyles` enumeration constants. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out NFloat result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out NFloat result);

  /// <summary>Tries to convert a character span containing the string representation of a number to its floating-point number equivalent.</summary>
  /// <param name="s">A read-only character span that contains the number to convert.</param>
  /// <param name="result">When this method returns, contains a floating-point number equivalent of the numeric value or symbol contained in `s` if the conversion succeeded or zero if the conversion failed. The conversion fails if the `s` is `System.String.Empty` or is not in a valid format. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out NFloat result);

  /// <summary>Tries to convert the string representation of a number in a specified style and culture-specific format to its floating-point number equivalent.</summary>
  /// <param name="s">A read-only character span that contains the number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicate the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains a floating-point number equivalent of the numeric value or symbol contained in `s` if the conversion succeeded or zero if the conversion failed. The conversion fails if the `s` is `null`, `System.String.Empty`, or is not in a format compliant with `style`, or if `style` is not a valid combination of `System.Globalization.NumberStyles` enumeration constants. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out NFloat result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out NFloat result);

  /// <summary>Tries to convert the string representation of a number to its floating-point number equivalent.</summary>
  /// <param name="s">A read-only character span that contains the number to convert.</param>
  /// <param name="result">When this method returns, contains a floating-point number equivalent of the numeric value or symbol contained in `s` if the conversion succeeded or zero if the conversion failed. The conversion fails if the `s` is `null`, `System.String.Empty`, or is not in a valid format. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out NFloat result);

  /// <summary>Call `NFloat.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out NFloat result, out int charsConsumed);

  /// <summary>Call `NFloat.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out NFloat result, out int bytesConsumed);

  /// <summary>Call `NFloat.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out NFloat result, out int charsConsumed);
}
