/// <summary>Represents a decimal floating-point number.</summary>
public struct Decimal {

  /// <summary>Represents the largest possible value of `System.Decimal`. This field is constant and read-only.</summary>
  public static decimal MaxValue;

  /// <summary>Represents the number negative one (-1).</summary>
  public static decimal MinusOne;

  /// <summary>Represents the smallest possible value of `System.Decimal`. This field is constant and read-only.</summary>
  public static decimal MinValue;

  /// <summary>Represents the number one (1).</summary>
  public static decimal One;

  /// <summary>Represents the number zero (0).</summary>
  public static decimal Zero;

  /// <summary>Gets the scaling factor of the decimal, which is a number from 0 to 28 that represents the number of decimal digits.</summary>
  public byte Scale { get; }

  /// <summary>Initializes a new instance of `System.Decimal` to the value of the specified double-precision floating-point number.</summary>
  /// <param name="value">The value to represent as a `System.Decimal`.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Decimal.MaxValue` or less than `System.Decimal.MinValue`. -or- `value` is `System.Double.NaN`, `System.Double.PositiveInfinity`, or `System.Double.NegativeInfinity`.</exception>
  public Decimal(double value);

  /// <summary>Initializes a new instance of `System.Decimal` to the value of the specified 32-bit signed integer.</summary>
  /// <param name="value">The value to represent as a `System.Decimal`.</param>
  public Decimal(int value);

  /// <summary>Initializes a new instance of `System.Decimal` from parameters specifying the instance's constituent parts.</summary>
  /// <param name="lo">The low 32 bits of a 96-bit integer.</param>
  /// <param name="mid">The middle 32 bits of a 96-bit integer.</param>
  /// <param name="hi">The high 32 bits of a 96-bit integer.</param>
  /// <param name="isNegative">`true` to indicate a negative number; `false` to indicate a positive number.</param>
  /// <param name="scale">A power of 10 ranging from 0 to 28.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`scale` is greater than 28.</exception>
  public Decimal(int lo, int mid, int hi, bool isNegative, byte scale);

  /// <summary>Initializes a new instance of `System.Decimal` to a decimal value represented in binary and contained in a specified array.</summary>
  /// <param name="bits">An array of 32-bit signed integers containing a representation of a decimal value.</param>
  /// <exception cref="T:System.ArgumentNullException">`bits` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of the `bits` is not 4. -or- The representation of the decimal value in `bits` is not valid.</exception>
  public Decimal(int[] bits);

  /// <summary>Initializes a new instance of `System.Decimal` to the value of the specified 64-bit signed integer.</summary>
  /// <param name="value">The value to represent as a `System.Decimal`.</param>
  public Decimal(long value);

  /// <summary>Initializes a new instance of `System.Decimal` to a decimal value represented in binary and contained in the specified span.</summary>
  /// <param name="bits">A span of four `System.Int32` values that contains a binary representation of a decimal value.</param>
  /// <exception cref="T:System.ArgumentException">The length of `bits` is not 4, or the representation of the decimal value in `bits` is not valid.</exception>
  public Decimal(ReadOnlySpan<int> bits);

  /// <summary>Initializes a new instance of `System.Decimal` to the value of the specified single-precision floating-point number.</summary>
  /// <param name="value">The value to represent as a `System.Decimal`.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.Decimal.MaxValue` or less than `System.Decimal.MinValue`. -or- `value` is `System.Single.NaN`, `System.Single.PositiveInfinity`, or `System.Single.NegativeInfinity`.</exception>
  public Decimal(float value);

  /// <summary>Initializes a new instance of `System.Decimal` to the value of the specified 32-bit unsigned integer.</summary>
  /// <param name="value">The value to represent as a `System.Decimal`.</param>
  public Decimal(uint value);

  /// <summary>Initializes a new instance of `System.Decimal` to the value of the specified 64-bit unsigned integer.</summary>
  /// <param name="value">The value to represent as a `System.Decimal`.</param>
  public Decimal(ulong value);

  /// <summary>Computes the absolute of a value.</summary>
  /// <param name="value">The value for which to get its absolute.</param>
  /// <returns>The absolute of `value`.</returns>
  public static decimal Abs(decimal value);

  /// <summary>Adds two specified `System.Decimal` values.</summary>
  /// <param name="d1">The first value to add.</param>
  /// <param name="d2">The second value to add.</param>
  /// <exception cref="T:System.OverflowException">The sum of `d1` and `d2` is less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>The sum of `d1` and `d2`.</returns>
  public static decimal Add(decimal d1, decimal d2);

  /// <summary>Returns the smallest integral value that is greater than or equal to the specified decimal number.</summary>
  /// <param name="d">A decimal number.</param>
  /// <returns>The smallest integral value that is greater than or equal to the `d` parameter. Note that this method returns a `System.Decimal` instead of an integral type.</returns>
  public static decimal Ceiling(decimal d);

  /// <summary>Clamps a value to an inclusive minimum and maximum value.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static decimal Clamp(decimal value, decimal min, decimal max);

  /// <summary>Compares two specified `System.Decimal` values.</summary>
  /// <param name="d1">The first value to compare.</param>
  /// <param name="d2">The second value to compare.</param>
  /// <returns>A signed number indicating the relative values of `d1` and `d2`. ``` Return value`` Meaning```` Less than zero```d1` is less than `d2`.```` Zero```d1` and `d2` are equal.```` Greater than zero```d1` is greater than `d2`.```</returns>
  public static int Compare(decimal d1, decimal d2);

  /// <summary>Compares this instance to a specified `System.Decimal` object and returns a comparison of their relative values.</summary>
  /// <param name="value">The object to compare with this instance.</param>
  /// <returns>A signed number indicating the relative values of this instance and `value`. ``` Return value`` Meaning```` Less than zero`` This instance is less than `value`.```` Zero`` This instance is equal to `value`.```` Greater than zero`` This instance is greater than `value`.```</returns>
  public int CompareTo(decimal value);

  /// <summary>Compares this instance to a specified object and returns a comparison of their relative values.</summary>
  /// <param name="value">The object to compare with this instance, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`value` is not a `System.Decimal`.</exception>
  /// <returns>A signed number indicating the relative values of this instance and `value`. ``` Return value`` Meaning```` Less than zero`` This instance is less than `value`.```` Zero`` This instance is equal to `value`.```` Greater than zero`` This instance is greater than `value`, or `value` is `null`.```</returns>
  public int CompareTo(object value);

  /// <summary>Converts a value to a specified integer type using saturation on overflow</summary>
  /// <param name="value">The value to be converted.</param>
  /// <returns>An instance of `TInteger` created from `value`.</returns>
  public static TInteger ConvertToInteger<TInteger>(decimal value);

  /// <summary>Converts a value to a specified integer type using platform specific behavior on overflow.</summary>
  /// <param name="value">The value to be converted.</param>
  /// <returns>An instance of `TInteger` created from `value`.</returns>
  public static TInteger ConvertToIntegerNative<TInteger>(decimal value);

  /// <summary>Copies the sign of a value to the sign of another value.</summary>
  /// <param name="value">The value whose magnitude is used in the result.</param>
  /// <param name="sign">The value whose sign is used in the result.</param>
  /// <returns>A value with the magnitude of `value` and the sign of `sign`.</returns>
  public static decimal CopySign(decimal value, decimal sign);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static decimal CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static decimal CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static decimal CreateTruncating<TOther>(TOther value);

  /// <summary>Divides two specified `System.Decimal` values.</summary>
  /// <param name="d1">The dividend.</param>
  /// <param name="d2">The divisor.</param>
  /// <exception cref="T:System.DivideByZeroException">`d2` is zero.</exception>
  /// <exception cref="T:System.OverflowException">The return value (that is, the quotient) is less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>The result of dividing `d1` by `d2`.</returns>
  public static decimal Divide(decimal d1, decimal d2);

  /// <summary>Returns a value indicating whether this instance and a specified `System.Decimal` object represent the same value.</summary>
  /// <param name="value">An object to compare to this instance.</param>
  /// <returns>`true` if `value` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(decimal value);

  /// <summary>Returns a value indicating whether two specified instances of `System.Decimal` represent the same value.</summary>
  /// <param name="d1">The first value to compare.</param>
  /// <param name="d2">The second value to compare.</param>
  /// <returns>`true` if `d1` and `d2` are equal; otherwise, `false`.</returns>
  public static bool Equals(decimal d1, decimal d2);

  /// <summary>Returns a value indicating whether this instance and a specified `System.Object` represent the same type and value.</summary>
  /// <param name="value">The object to compare with this instance.</param>
  /// <returns>`true` if `value` is a `System.Decimal` and equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Rounds a specified `System.Decimal` number to the closest integer toward negative infinity.</summary>
  /// <param name="d">The value to round.</param>
  /// <returns>If `d` has a fractional part, the next whole `System.Decimal` number toward negative infinity that is less than `d`. -or- If `d` doesn't have a fractional part, `d` is returned unchanged. Note that the method returns an integral value of type `System.Decimal`.</returns>
  public static decimal Floor(decimal d);

  /// <summary>Converts the specified 64-bit signed integer, which contains an OLE Automation Currency value, to the equivalent `System.Decimal` value.</summary>
  /// <param name="cy">An OLE Automation Currency value.</param>
  /// <returns>A `System.Decimal` that contains the equivalent of `cy`.</returns>
  public static decimal FromOACurrency(long cy);

  /// <summary>Converts the value of a specified instance of `System.Decimal` to its equivalent binary representation.</summary>
  /// <param name="d">The value to convert.</param>
  /// <returns>A 32-bit signed integer array with four elements that contain the binary representation of `d`.</returns>
  public static int[] GetBits(decimal d);

  /// <summary>Converts the value of a specified instance of `System.Decimal` to its equivalent binary representation.</summary>
  /// <param name="d">The value to convert.</param>
  /// <param name="destination">The span into which to store the four-integer binary representation.</param>
  /// <exception cref="T:System.ArgumentException">The destination span was not long enough to store the binary representation.</exception>
  /// <returns>`4`, which is the number of integers in the binary representation.</returns>
  public static int GetBits(decimal d, Span<int> destination);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the `System.TypeCode` for value type `System.Decimal`.</summary>
  /// <returns>The enumerated constant `System.TypeCode.Decimal`.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Determines if a value is in its canonical representation.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is in its canonical representation; otherwise, `false`.</returns>
  public static bool IsCanonical(decimal value);

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(decimal value);

  /// <summary>Determines if a value represents an integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an integer; otherwise, `false`.</returns>
  public static bool IsInteger(decimal value);

  /// <summary>Determines if a value is negative.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is negative; otherwise, `false`.</returns>
  public static bool IsNegative(decimal value);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(decimal value);

  /// <summary>Determines if a value is positive.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is positive; otherwise, `false`.</returns>
  public static bool IsPositive(decimal value);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static decimal Max(decimal x, decimal y);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static decimal MaxMagnitude(decimal x, decimal y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static decimal Min(decimal x, decimal y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static decimal MinMagnitude(decimal x, decimal y);

  /// <summary>Multiplies two specified `System.Decimal` values.</summary>
  /// <param name="d1">The multiplicand.</param>
  /// <param name="d2">The multiplier.</param>
  /// <exception cref="T:System.OverflowException">The return value is less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>The result of multiplying `d1` and `d2`.</returns>
  public static decimal Multiply(decimal d1, decimal d2);

  /// <summary>Returns the result of multiplying the specified `System.Decimal` value by negative one.</summary>
  /// <param name="d">The value to negate.</param>
  /// <returns>A decimal number with the value of `d`, but the opposite sign. -or- Zero, if `d` is zero.</returns>
  public static decimal Negate(decimal d);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static decimal Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 111, IFormatProvider provider = default);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static decimal Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Converts the span representation of a number to its `System.Decimal` equivalent using the specified style and culture-specific format.</summary>
  /// <param name="s">The span containing the characters representing the number to convert.</param>
  /// <param name="style">A bitwise combination of `System.Globalization.NumberStyles` values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Number`.</param>
  /// <param name="provider">An `System.IFormatProvider` object that supplies culture-specific information about the format of `s`.</param>
  /// <returns>The `System.Decimal` number equivalent to the number contained in `s` as specified by `style` and `provider`.</returns>
  public static decimal Parse(ReadOnlySpan<char> s, NumberStyles style = 111, IFormatProvider provider = default);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static decimal Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the string representation of a number to its `System.Decimal` equivalent.</summary>
  /// <param name="s">The string representation of the number to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>The equivalent to the number contained in `s`.</returns>
  public static decimal Parse(string s);

  /// <summary>Converts the string representation of a number in a specified style to its `System.Decimal` equivalent.</summary>
  /// <param name="s">The string representation of the number to convert.</param>
  /// <param name="style">A bitwise combination of `System.Globalization.NumberStyles` values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Number`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`</exception>
  /// <returns>The `System.Decimal` number equivalent to the number contained in `s` as specified by `style`.</returns>
  public static decimal Parse(string s, NumberStyles style);

  /// <summary>Converts the string representation of a number to its `System.Decimal` equivalent using the specified style and culture-specific format.</summary>
  /// <param name="s">The string representation of the number to convert.</param>
  /// <param name="style">A bitwise combination of `System.Globalization.NumberStyles` values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Number`.</param>
  /// <param name="provider">An `System.IFormatProvider` object that supplies culture-specific information about the format of `s`.</param>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <returns>The `System.Decimal` number equivalent to the number contained in `s` as specified by `style` and `provider`.</returns>
  public static decimal Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Converts the string representation of a number to its `System.Decimal` equivalent using the specified culture-specific format information.</summary>
  /// <param name="s">The string representation of the number to convert.</param>
  /// <param name="provider">An `System.IFormatProvider` that supplies culture-specific parsing information about `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not of the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>The `System.Decimal` number equivalent to the number contained in `s` as specified by `provider`.</returns>
  public static decimal Parse(string s, IFormatProvider provider);

  /// <summary>Computes the remainder after dividing two `System.Decimal` values.</summary>
  /// <param name="d1">The dividend.</param>
  /// <param name="d2">The divisor.</param>
  /// <exception cref="T:System.DivideByZeroException">`d2` is zero.</exception>
  /// <exception cref="T:System.OverflowException">The return value is less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>The remainder after dividing `d1` by `d2`.</returns>
  public static decimal Remainder(decimal d1, decimal d2);

  /// <summary>Rounds a decimal value to the nearest integer.</summary>
  /// <param name="d">A decimal number to round.</param>
  /// <exception cref="T:System.OverflowException">The result is outside the range of a `System.Decimal` value.</exception>
  /// <returns>The integer that is nearest to the `d` parameter. If `d` is halfway between two integers, one of which is even and the other odd, the even number is returned.</returns>
  public static decimal Round(decimal d);

  /// <summary>Rounds a `System.Decimal` value to a specified number of decimal places.</summary>
  /// <param name="d">A decimal number to round.</param>
  /// <param name="decimals">A value from 0 to 28 that specifies the number of decimal places to round to.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`decimals` is not a value from 0 to 28.</exception>
  /// <returns>The decimal number equivalent to `d` rounded to `decimals` decimal places.</returns>
  public static decimal Round(decimal d, int decimals);

  /// <summary>Rounds a decimal value to the specified precision using the specified rounding strategy.</summary>
  /// <param name="d">A decimal number to round.</param>
  /// <param name="decimals">The number of significant decimal places (precision) in the return value.</param>
  /// <param name="mode">One of the enumeration values that specifies which rounding strategy to use.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`decimals` is less than 0 or greater than 28.</exception>
  /// <exception cref="T:System.ArgumentException">`mode` is not a `System.MidpointRounding` value.</exception>
  /// <exception cref="T:System.OverflowException">The result is outside the range of a `System.Decimal` object.</exception>
  /// <returns>The number that `d` is rounded to using the `mode` rounding strategy and with a precision of `decimals`. If the precision of `d` is less than `decimals`, `d` is returned unchanged.</returns>
  public static decimal Round(decimal d, int decimals, MidpointRounding mode);

  /// <summary>Rounds a decimal value to an integer using the specified rounding strategy.</summary>
  /// <param name="d">A decimal number to round.</param>
  /// <param name="mode">One of the enumeration values that specifies which rounding strategy to use.</param>
  /// <exception cref="T:System.ArgumentException">`mode` is not a `System.MidpointRounding` value.</exception>
  /// <exception cref="T:System.OverflowException">The result is outside the range of a `System.Decimal` object.</exception>
  /// <returns>The integer that `d` is rounded to using the `mode` rounding strategy.</returns>
  public static decimal Round(decimal d, MidpointRounding mode);

  /// <summary>Computes the sign of a value.</summary>
  /// <param name="d">The value whose sign is to be computed.</param>
  /// <returns>A positive value if `d` is positive, `System.Numerics.INumberBase.Zero` if `d` is zero, and a negative value if `d` is negative.</returns>
  public static int Sign(decimal d);

  /// <summary>Subtracts a specified `System.Decimal` value from another.</summary>
  /// <param name="d1">The minuend.</param>
  /// <param name="d2">The subtrahend.</param>
  /// <exception cref="T:System.OverflowException">The return value is less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>The result of subtracting `d2` from `d1`.</returns>
  public static decimal Subtract(decimal d1, decimal d2);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent 8-bit unsigned integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>An 8-bit unsigned integer equivalent to `value`.</returns>
  public static byte ToByte(decimal value);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent double-precision floating-point number.</summary>
  /// <param name="d">The decimal number to convert.</param>
  /// <returns>A double-precision floating-point number equivalent to `d`.</returns>
  public static double ToDouble(decimal d);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent 16-bit signed integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.Int16.MinValue` or greater than `System.Int16.MaxValue`.</exception>
  /// <returns>A 16-bit signed integer equivalent to `value`.</returns>
  public static short ToInt16(decimal value);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent 32-bit signed integer.</summary>
  /// <param name="d">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`d` is less than `System.Int32.MinValue` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A 32-bit signed integer equivalent to the value of `d`.</returns>
  public static int ToInt32(decimal d);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent 64-bit signed integer.</summary>
  /// <param name="d">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`d` is less than `System.Int64.MinValue` or greater than `System.Int64.MaxValue`.</exception>
  /// <returns>A 64-bit signed integer equivalent to the value of `d`.</returns>
  public static long ToInt64(decimal d);

  /// <summary>Converts the specified `System.Decimal` value to the equivalent OLE Automation Currency value, which is contained in a 64-bit signed integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <returns>A 64-bit signed integer that contains the OLE Automation equivalent of `value`.</returns>
  public static long ToOACurrency(decimal value);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent 8-bit signed integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer equivalent to `value`.</returns>
  public static sbyte ToSByte(decimal value);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent single-precision floating-point number.</summary>
  /// <param name="d">The decimal number to convert.</param>
  /// <returns>A single-precision floating-point number equivalent to the value of `d`.</returns>
  public static float ToSingle(decimal d);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation.</summary>
  /// <returns>A string that represents the value of this instance.</returns>
  public string ToString();

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the value of this instance as specified by `provider`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation, using the specified format.</summary>
  /// <param name="format">A standard or custom numeric format string.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format`.</returns>
  public string ToString(string format);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified format and culture-specific format information.</summary>
  /// <param name="format">A numeric format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format` and `provider`.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent 16-bit unsigned integer.</summary>
  /// <param name="value">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`value` is greater than `System.UInt16.MaxValue` or less than `System.UInt16.MinValue`.</exception>
  /// <returns>A 16-bit unsigned integer equivalent to the value of `value`.</returns>
  public static ushort ToUInt16(decimal value);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent 32-bit unsigned integer.</summary>
  /// <param name="d">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`d` is negative or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>A 32-bit unsigned integer equivalent to the value of `d`.</returns>
  public static uint ToUInt32(decimal d);

  /// <summary>Converts the value of the specified `System.Decimal` to the equivalent 64-bit unsigned integer.</summary>
  /// <param name="d">The decimal number to convert.</param>
  /// <exception cref="T:System.OverflowException">`d` is negative or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>A 64-bit unsigned integer equivalent to the value of `d`.</returns>
  public static ulong ToUInt64(decimal d);

  /// <summary>Returns the integral digits of the specified `System.Decimal`; any fractional digits are discarded.</summary>
  /// <param name="d">The decimal number to truncate.</param>
  /// <returns>The result of `d` rounded toward zero, to the nearest whole number.</returns>
  public static decimal Truncate(decimal d);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current decimal instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to convert the value of a specified instance of `System.Decimal` to its equivalent binary representation.</summary>
  /// <param name="d">The value to convert.</param>
  /// <param name="destination">The span into which to store the binary representation.</param>
  /// <param name="valuesWritten">When this method returns, contains the number of integers written to the destination.</param>
  /// <returns>`true` if the decimal's binary representation was written to the destination; `false` if the destination wasn't long enough.</returns>
  public static bool TryGetBits(decimal d, Span<int> destination, out int valuesWritten);

  /// <summary>Tries to convert a UTF-8 character span containing the string representation of a number to its signed decimal equivalent.</summary>
  /// <param name="utf8Text">A span containing the UTF-8 characters representing the number to convert.</param>
  /// <param name="result">When this method returns, contains the signed decimal value equivalent to the number contained in `utf8Text` if the conversion succeeded, or zero if the conversion failed. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `utf8Text` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out decimal result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out decimal result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out decimal result);

  /// <summary>Converts the span representation of a number to its `System.Decimal` equivalent using the culture-specific format. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">A span containing the characters representing the number to convert.</param>
  /// <param name="result">When this method returns, contains the `System.Decimal` number that is equivalent to the numeric value contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty` or represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`. This parameter is passed uininitialized; any value originally supplied in `result` is overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out decimal result);

  /// <summary>Converts the span representation of a number to its `System.Decimal` equivalent using the specified style and culture-specific format. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">A span containing the characters representing the number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.NumberStyles.Number`.</param>
  /// <param name="provider">An object that supplies culture-specific parsing information about `s`.</param>
  /// <param name="result">When this method returns, contains the `System.Decimal` number that is equivalent to the numeric value contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty`, is not a number in a format compliant with `style`, or represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`. This parameter is passed uininitialized; any value originally supplied in `result` is overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out decimal result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out decimal result);

  /// <summary>Converts the string representation of a number to its `System.Decimal` equivalent. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">The string representation of the number to convert.</param>
  /// <param name="result">When this method returns, contains the `System.Decimal` number that is equivalent to the numeric value contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty`, is not a number in a valid format, or represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`. This parameter is passed uininitialized; any value originally supplied in `result` is overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out decimal result);

  /// <summary>Converts the string representation of a number to its `System.Decimal` equivalent using the specified style and culture-specific format. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">The string representation of the number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.NumberStyles.Number`.</param>
  /// <param name="provider">An object that supplies culture-specific parsing information about `s`.</param>
  /// <param name="result">When this method returns, contains the `System.Decimal` number that is equivalent to the numeric value contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty`, is not a number in a format compliant with `style`, or represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`. This parameter is passed uininitialized; any value originally supplied in `result` is overwritten.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is the `System.Globalization.NumberStyles.AllowHexSpecifier` value.</exception>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out decimal result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out decimal result);

  /// <summary>Call `Decimal.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out decimal result, out int charsConsumed);

  /// <summary>Call `Decimal.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out decimal result, out int bytesConsumed);

  /// <summary>Call `Decimal.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out decimal result, out int charsConsumed);
}
