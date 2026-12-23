using System.Numerics;

/// <summary>Represents an arbitrarily large signed integer.</summary>
public struct BigInteger {

  /// <summary>Indicates whether the value of the current `System.Numerics.BigInteger` object is an even number.</summary>
  /// <returns>`true` if the value of the `System.Numerics.BigInteger` object is an even number; otherwise, `false`.</returns>
  public bool IsEven { get; }

  /// <summary>Indicates whether the value of the current `System.Numerics.BigInteger` object is `System.Numerics.BigInteger.One`.</summary>
  /// <returns>`true` if the value of the `System.Numerics.BigInteger` object is `System.Numerics.BigInteger.One`; otherwise, `false`.</returns>
  public bool IsOne { get; }

  /// <summary>Indicates whether the value of the current `System.Numerics.BigInteger` object is a power of two.</summary>
  /// <returns>`true` if the value of the `System.Numerics.BigInteger` object is a power of two; otherwise, `false`.</returns>
  public bool IsPowerOfTwo { get; }

  /// <summary>Indicates whether the value of the current `System.Numerics.BigInteger` object is `System.Numerics.BigInteger.Zero`.</summary>
  /// <returns>`true` if the value of the `System.Numerics.BigInteger` object is `System.Numerics.BigInteger.Zero`; otherwise, `false`.</returns>
  public bool IsZero { get; }

  /// <summary>Gets a value that represents the number negative one (-1).</summary>
  /// <returns>An integer whose value is negative one (-1).</returns>
  public static BigInteger MinusOne { get; }

  /// <summary>Gets a value that represents the number one (1).</summary>
  /// <returns>An object whose value is one (1).</returns>
  public static BigInteger One { get; }

  /// <summary>Gets a number that indicates the sign (negative, positive, or zero) of the current `System.Numerics.BigInteger` object.</summary>
  /// <returns>A number that indicates the sign of the `System.Numerics.BigInteger` object, as shown in the following table. ``` Number`` Description```` -1`` The value of this object is negative.```` 0`` The value of this object is 0 (zero).```` 1`` The value of this object is positive.```</returns>
  public int Sign { get; }

  /// <summary>Gets a value that represents the number 0 (zero).</summary>
  /// <returns>An integer whose value is 0 (zero).</returns>
  public static BigInteger Zero { get; }

  /// <summary>Initializes a new instance of the `System.Numerics.BigInteger` structure using the values in a byte array.</summary>
  /// <param name="value">An array of byte values in little-endian order.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public BigInteger(byte[] value);

  /// <summary>Initializes a new instance of the `System.Numerics.BigInteger` structure using a `System.Decimal` value.</summary>
  /// <param name="value">A decimal number.</param>
  public BigInteger(decimal value);

  /// <summary>Initializes a new instance of the `System.Numerics.BigInteger` structure using a double-precision floating-point value.</summary>
  /// <param name="value">A double-precision floating-point value.</param>
  /// <exception cref="T:System.OverflowException">`value` is `System.Double.NaN`, `System.Double.NegativeInfinity`, or `System.Double.PositiveInfinity`.</exception>
  public BigInteger(double value);

  /// <summary>Initializes a new instance of the `System.Numerics.BigInteger` structure using a 32-bit signed integer value.</summary>
  /// <param name="value">A 32-bit signed integer.</param>
  public BigInteger(int value);

  /// <summary>Initializes a new instance of the `System.Numerics.BigInteger` structure using a 64-bit signed integer value.</summary>
  /// <param name="value">A 64-bit signed integer.</param>
  public BigInteger(long value);

  /// <summary>Initializes a new instance of the `System.Numerics.BigInteger` structure using the values in a read-only span of bytes, and optionally indicating the signing encoding and the endianness byte order.</summary>
  /// <param name="value">A read-only span of bytes representing the big integer.</param>
  /// <param name="isUnsigned">`true` to indicate `value` uses unsigned encoding; otherwise, `false` (the default value).</param>
  /// <param name="isBigEndian">`true` to indicate `value` is in big-endian byte order; otherwise, `false` (the default value).</param>
  public BigInteger(ReadOnlySpan<byte> value, bool isUnsigned = false, bool isBigEndian = false);

  /// <summary>Initializes a new instance of the `System.Numerics.BigInteger` structure using a single-precision floating-point value.</summary>
  /// <param name="value">A single-precision floating-point value.</param>
  /// <exception cref="T:System.OverflowException">`value` is `System.Single.NaN`, `System.Single.NegativeInfinity`, or `System.Single.PositiveInfinity`.</exception>
  public BigInteger(float value);

  /// <summary>Initializes a new instance of the `System.Numerics.BigInteger` structure using an unsigned 32-bit integer value.</summary>
  /// <param name="value">An unsigned 32-bit integer value.</param>
  public BigInteger(uint value);

  /// <summary>Initializes a new instance of the `System.Numerics.BigInteger` structure with an unsigned 64-bit integer value.</summary>
  /// <param name="value">An unsigned 64-bit integer.</param>
  public BigInteger(ulong value);

  /// <summary>Gets the absolute value of a `System.Numerics.BigInteger` object.</summary>
  /// <param name="value">A number.</param>
  /// <returns>The absolute value of `value`.</returns>
  public static BigInteger Abs(BigInteger value);

  /// <summary>Adds two `System.Numerics.BigInteger` values and returns the result.</summary>
  /// <param name="left">The first value to add.</param>
  /// <param name="right">The second value to add.</param>
  /// <returns>The sum of `left` and `right`.</returns>
  public static BigInteger Add(BigInteger left, BigInteger right);

  /// <summary>Clamps a value to an inclusive minimum and maximum value.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static BigInteger Clamp(BigInteger value, BigInteger min, BigInteger max);

  /// <summary>Compares two `System.Numerics.BigInteger` values and returns an integer that indicates whether the first value is less than, equal to, or greater than the second value.</summary>
  /// <param name="left">The first value to compare.</param>
  /// <param name="right">The second value to compare.</param>
  /// <returns>A signed integer that indicates the relative values of `left` and `right`, as shown in the following table. ``` Value`` Condition```` Less than zero```left` is less than `right`.```` Zero```left` equals `right`.```` Greater than zero```left` is greater than `right`.```</returns>
  public static int Compare(BigInteger left, BigInteger right);

  /// <summary>Compares this instance to a signed 64-bit integer and returns an integer that indicates whether the value of this instance is less than, equal to, or greater than the value of the signed 64-bit integer.</summary>
  /// <param name="other">The signed 64-bit integer to compare.</param>
  /// <returns>A signed integer value that indicates the relationship of this instance to `other`, as shown in the following table. ``` Return value`` Description```` Less than zero`` The current instance is less than `other`.```` Zero`` The current instance equals `other`.```` Greater than zero`` The current instance is greater than `other`.```</returns>
  public int CompareTo(long other);

  /// <summary>Compares this instance to a second `System.Numerics.BigInteger` and returns an integer that indicates whether the value of this instance is less than, equal to, or greater than the value of the specified object.</summary>
  /// <param name="other">The object to compare.</param>
  /// <returns>A signed integer value that indicates the relationship of this instance to `other`, as shown in the following table. ``` Return value`` Description```` Less than zero`` The current instance is less than `other`.```` Zero`` The current instance equals `other`.```` Greater than zero`` The current instance is greater than `other`.```</returns>
  public int CompareTo(BigInteger other);

  /// <summary>Compares this instance to a specified object and returns an integer that indicates whether the value of this instance is less than, equal to, or greater than the value of the specified object.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <exception cref="T:System.ArgumentException">`obj` is not a `System.Numerics.BigInteger`.</exception>
  /// <returns>A signed integer that indicates the relationship of the current instance to the `obj` parameter, as shown in the following table. ``` Return value`` Description```` Less than zero`` The current instance is less than `obj`.```` Zero`` The current instance equals `obj`.```` Greater than zero`` The current instance is greater than `obj`, or the `obj` parameter is `null`.```</returns>
  public int CompareTo(object obj);

  /// <summary>Compares this instance to an unsigned 64-bit integer and returns an integer that indicates whether the value of this instance is less than, equal to, or greater than the value of the unsigned 64-bit integer.</summary>
  /// <param name="other">The unsigned 64-bit integer to compare.</param>
  /// <returns>A signed integer that indicates the relative value of this instance and `other`, as shown in the following table. ```Return value``Description````Less than zero``The current instance is less than `other`.````Zero``The current instance equals `other`.````Greater than zero``The current instance is greater than `other`.```</returns>
  public int CompareTo(ulong other);

  /// <summary>Copies the sign of a value to the sign of another value.</summary>
  /// <param name="value">The value whose magnitude is used in the result.</param>
  /// <param name="sign">The value whose sign is used in the result.</param>
  /// <returns>A value with the magnitude of `value` and the sign of `sign`.</returns>
  public static BigInteger CopySign(BigInteger value, BigInteger sign);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static BigInteger CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static BigInteger CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static BigInteger CreateTruncating<TOther>(TOther value);

  /// <summary>Divides one `System.Numerics.BigInteger` value by another and returns the result.</summary>
  /// <param name="dividend">The value to be divided.</param>
  /// <param name="divisor">The value to divide by.</param>
  /// <exception cref="T:System.DivideByZeroException">`divisor` is 0 (zero).</exception>
  /// <returns>The quotient of the division.</returns>
  public static BigInteger Divide(BigInteger dividend, BigInteger divisor);

  /// <summary>Computes the quotient and remainder of two values.</summary>
  /// <param name="left">The value that `right` divides.</param>
  /// <param name="right">The value that divides `left`.</param>
  /// <returns>The quotient and remainder of `left` divided-by `right`.</returns>
  public static ValueTuple<BigInteger,BigInteger> DivRem(BigInteger left, BigInteger right);

  /// <summary>Divides one `System.Numerics.BigInteger` value by another, returns the result, and returns the remainder in an output parameter.</summary>
  /// <param name="dividend">The value to be divided.</param>
  /// <param name="divisor">The value to divide by.</param>
  /// <param name="remainder">When this method returns, contains a `System.Numerics.BigInteger` value that represents the remainder from the division. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.DivideByZeroException">`divisor` is 0 (zero).</exception>
  /// <returns>The quotient of the division.</returns>
  public static BigInteger DivRem(BigInteger dividend, BigInteger divisor, out BigInteger remainder);

  /// <summary>Returns a value that indicates whether the current instance and a signed 64-bit integer have the same value.</summary>
  /// <param name="other">The signed 64-bit integer value to compare.</param>
  /// <returns>`true` if the signed 64-bit integer and the current instance have the same value; otherwise, `false`.</returns>
  public bool Equals(long other);

  /// <summary>Returns a value that indicates whether the current instance and a specified `System.Numerics.BigInteger` object have the same value.</summary>
  /// <param name="other">The object to compare.</param>
  /// <returns>`true` if this `System.Numerics.BigInteger` object and `other` have the same value; otherwise, `false`.</returns>
  public bool Equals(BigInteger other);

  /// <summary>Returns a value that indicates whether the current instance and a specified object have the same value.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if the `obj` argument is a `System.Numerics.BigInteger` object, and its value is equal to the value of the current `System.Numerics.BigInteger` instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value that indicates whether the current instance and an unsigned 64-bit integer have the same value.</summary>
  /// <param name="other">The unsigned 64-bit integer to compare.</param>
  /// <returns>`true` if the current instance and the unsigned 64-bit integer have the same value; otherwise, `false`.</returns>
  public bool Equals(ulong other);

  /// <summary>Gets the number of bits required for shortest two's complement representation of the current instance without the sign bit.</summary>
  /// <returns>The minimum non-negative number of bits in two's complement notation without the sign bit.</returns>
  public long GetBitLength();

  /// <summary>Gets the number of bytes that will be output by `System.Numerics.BigInteger.ToByteArray(System.Boolean,System.Boolean)` and `System.Numerics.BigInteger.TryWriteBytes(System.Span{System.Byte},System.Int32@,System.Boolean,System.Boolean)`.</summary>
  /// <param name="isUnsigned">`true` to use unsigned encoding; otherwise, `false`.</param>
  /// <returns>The number of bytes.</returns>
  public int GetByteCount(bool isUnsigned = false);

  /// <summary>Returns the hash code for the current `System.Numerics.BigInteger` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Finds the greatest common divisor of two `System.Numerics.BigInteger` values.</summary>
  /// <param name="left">The first value.</param>
  /// <param name="right">The second value.</param>
  /// <returns>The greatest common divisor of `left` and `right`.</returns>
  public static BigInteger GreatestCommonDivisor(BigInteger left, BigInteger right);

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(BigInteger value);

  /// <summary>Determines if a value is negative.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is negative; otherwise, `false`.</returns>
  public static bool IsNegative(BigInteger value);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(BigInteger value);

  /// <summary>Determines if a value is positive.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is positive; otherwise, `false`.</returns>
  public static bool IsPositive(BigInteger value);

  /// <summary>Determines if a value is a power of two.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a power of two; otherwise, `false`.</returns>
  public static bool IsPow2(BigInteger value);

  /// <summary>Computes the number of leading zeros in a value.</summary>
  /// <param name="value">The value whose leading zeroes are to be counted.</param>
  /// <returns>The number of leading zeros in `value`.</returns>
  public static BigInteger LeadingZeroCount(BigInteger value);

  /// <summary>Returns the natural (base `e`) logarithm of a specified number.</summary>
  /// <param name="value">The number whose logarithm is to be found.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The natural log of `value` is out of range of the `System.Double` data type.</exception>
  /// <returns>The natural (base `e`) logarithm of `value`, as shown in the table in the Remarks section.</returns>
  public static double Log(BigInteger value);

  /// <summary>Returns the logarithm of a specified number in a specified base.</summary>
  /// <param name="value">A number whose logarithm is to be found.</param>
  /// <param name="baseValue">The base of the logarithm.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The log of `value` is out of range of the `System.Double` data type.</exception>
  /// <returns>The base `baseValue` logarithm of `value`, as shown in the table in the Remarks section.</returns>
  public static double Log(BigInteger value, double baseValue);

  /// <summary>Returns the base 10 logarithm of a specified number.</summary>
  /// <param name="value">A number whose logarithm is to be found.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The base 10 log of `value` is out of range of the `System.Double` data type.</exception>
  /// <returns>The base 10 logarithm of `value`, as shown in the table in the Remarks section.</returns>
  public static double Log10(BigInteger value);

  /// <summary>Computes the log2 of a value.</summary>
  /// <param name="value">The value whose log2 is to be computed.</param>
  /// <returns>The log2 of `value`.</returns>
  public static BigInteger Log2(BigInteger value);

  /// <summary>Returns the larger of two `System.Numerics.BigInteger` values.</summary>
  /// <param name="left">The first value to compare.</param>
  /// <param name="right">The second value to compare.</param>
  /// <returns>The `left` or `right` parameter, whichever is larger.</returns>
  public static BigInteger Max(BigInteger left, BigInteger right);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static BigInteger MaxMagnitude(BigInteger x, BigInteger y);

  /// <summary>Returns the smaller of two `System.Numerics.BigInteger` values.</summary>
  /// <param name="left">The first value to compare.</param>
  /// <param name="right">The second value to compare.</param>
  /// <returns>The `left` or `right` parameter, whichever is smaller.</returns>
  public static BigInteger Min(BigInteger left, BigInteger right);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static BigInteger MinMagnitude(BigInteger x, BigInteger y);

  /// <summary>Performs modulus division on a number raised to the power of another number.</summary>
  /// <param name="value">The number to raise to the `exponent` power.</param>
  /// <param name="exponent">The exponent to raise `value` by.</param>
  /// <param name="modulus">The number by which to divide `value` raised to the `exponent` power.</param>
  /// <exception cref="T:System.DivideByZeroException">`modulus` is zero.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`exponent` is negative.</exception>
  /// <returns>The remainder after dividing `value`exponent by `modulus`.</returns>
  public static BigInteger ModPow(BigInteger value, BigInteger exponent, BigInteger modulus);

  /// <summary>Returns the product of two `System.Numerics.BigInteger` values.</summary>
  /// <param name="left">The first number to multiply.</param>
  /// <param name="right">The second number to multiply.</param>
  /// <returns>The product of the `left` and `right` parameters.</returns>
  public static BigInteger Multiply(BigInteger left, BigInteger right);

  /// <summary>Negates a specified `System.Numerics.BigInteger` value.</summary>
  /// <param name="value">The value to negate.</param>
  /// <returns>The result of the `value` parameter multiplied by negative one (-1).</returns>
  public static BigInteger Negate(BigInteger value);

  /// <summary>Call `BigInteger.Parse(utf8Text, style, provider)` to obtain a `BigInteger` value.</summary>
  public static BigInteger Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Call `BigInteger.Parse(utf8Text, provider)` to obtain a `BigInteger` value.</summary>
  public static BigInteger Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Converts the representation of a number, contained in the specified read-only span of characters, in a specified style to its `System.Numerics.BigInteger` equivalent.</summary>
  /// <param name="value">A read-only span of characters that contains the number to convert.</param>
  /// <param name="style">A bitwise combination of the enumeration values that specify the permitted format of `value`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `value`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` or `System.Globalization.NumberStyles.HexNumber` flag along with another value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`value` does not comply with the input pattern specified by `style`.</exception>
  /// <returns>A value that is equivalent to the number specified in the `value` parameter.</returns>
  public static BigInteger Parse(ReadOnlySpan<char> value, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static BigInteger Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the string representation of a number to its `System.Numerics.BigInteger` equivalent.</summary>
  /// <param name="value">A string that contains the number to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`value` is not in the correct format.</exception>
  /// <returns>A value that is equivalent to the number specified in the `value` parameter.</returns>
  public static BigInteger Parse(string value);

  /// <summary>Converts the string representation of a number in a specified style to its `System.Numerics.BigInteger` equivalent.</summary>
  /// <param name="value">A string that contains a number to convert.</param>
  /// <param name="style">A bitwise combination of the enumeration values that specify the permitted format of `value`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` or `System.Globalization.NumberStyles.HexNumber` flag along with another value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`value` does not comply with the input pattern specified by `System.Globalization.NumberStyles`.</exception>
  /// <returns>A value that is equivalent to the number specified in the `value` parameter.</returns>
  public static BigInteger Parse(string value, NumberStyles style);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its `System.Numerics.BigInteger` equivalent.</summary>
  /// <param name="value">A string that contains a number to convert.</param>
  /// <param name="style">A bitwise combination of the enumeration values that specify the permitted format of `value`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `value`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` or `System.Globalization.NumberStyles.HexNumber` flag along with another value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`value` does not comply with the input pattern specified by `style`.</exception>
  /// <returns>A value that is equivalent to the number specified in the `value` parameter.</returns>
  public static BigInteger Parse(string value, NumberStyles style, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified culture-specific format to its `System.Numerics.BigInteger` equivalent.</summary>
  /// <param name="value">A string that contains a number to convert.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `value`.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`value` is not in the correct format.</exception>
  /// <returns>A value that is equivalent to the number specified in the `value` parameter.</returns>
  public static BigInteger Parse(string value, IFormatProvider provider);

  /// <summary>Computes the number of bits that are set in a value.</summary>
  /// <param name="value">The value whose set bits are to be counted.</param>
  /// <returns>The number of set bits in `value`.</returns>
  public static BigInteger PopCount(BigInteger value);

  /// <summary>Raises a `System.Numerics.BigInteger` value to the power of a specified value.</summary>
  /// <param name="value">The number to raise to the `exponent` power.</param>
  /// <param name="exponent">The exponent to raise `value` by.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`exponent` is negative.</exception>
  /// <returns>The result of raising `value` to the `exponent` power.</returns>
  public static BigInteger Pow(BigInteger value, int exponent);

  /// <summary>Performs integer division on two `System.Numerics.BigInteger` values and returns the remainder.</summary>
  /// <param name="dividend">The value to be divided.</param>
  /// <param name="divisor">The value to divide by.</param>
  /// <exception cref="T:System.DivideByZeroException">`divisor` is 0 (zero).</exception>
  /// <returns>The remainder after dividing `dividend` by `divisor`.</returns>
  public static BigInteger Remainder(BigInteger dividend, BigInteger divisor);

  /// <summary>Rotates a value left by a given amount.</summary>
  /// <param name="value">The value that's rotated left by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated left.</param>
  /// <returns>The result of rotating `value` left by `rotateAmount`.</returns>
  public static BigInteger RotateLeft(BigInteger value, int rotateAmount);

  /// <summary>Rotates a value right by a given amount.</summary>
  /// <param name="value">The value that's rotated right by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated right.</param>
  /// <returns>The result of rotating `value` right by `rotateAmount`.</returns>
  public static BigInteger RotateRight(BigInteger value, int rotateAmount);

  /// <summary>Subtracts one `System.Numerics.BigInteger` value from another and returns the result.</summary>
  /// <param name="left">The value to subtract from (the minuend).</param>
  /// <param name="right">The value to subtract (the subtrahend).</param>
  /// <returns>The result of subtracting `right` from `left`.</returns>
  public static BigInteger Subtract(BigInteger left, BigInteger right);

  /// <summary>Converts a `System.Numerics.BigInteger` value to a byte array.</summary>
  /// <returns>The value of the current `System.Numerics.BigInteger` object converted to an array of bytes.</returns>
  public byte[] ToByteArray();

  /// <summary>Returns the value of this `System.Numerics.BigInteger` as a byte array using the fewest number of bytes possible. If the value is zero, returns an array of one byte whose element is 0x00.</summary>
  /// <param name="isUnsigned">`true` to use unsigned encoding; otherwise, `false`.</param>
  /// <param name="isBigEndian">`true` to write the bytes in a big-endian byte order; otherwise, `false`.</param>
  /// <exception cref="T:System.OverflowException">If `isUnsigned` is `true` and `System.Numerics.BigInteger.Sign` is negative.</exception>
  /// <returns>The value of the current `System.Numerics.BigInteger` object converted to an array of bytes.</returns>
  public byte[] ToByteArray(bool isUnsigned = false, bool isBigEndian = false);

  /// <summary>Converts the numeric value of the current `System.Numerics.BigInteger` object to its equivalent string representation.</summary>
  /// <returns>The string representation of the current `System.Numerics.BigInteger` value.</returns>
  public string ToString();

  /// <summary>Converts the numeric value of the current `System.Numerics.BigInteger` object to its equivalent string representation by using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the current `System.Numerics.BigInteger` value in the format specified by the `provider` parameter.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the numeric value of the current `System.Numerics.BigInteger` object to its equivalent string representation by using the specified format.</summary>
  /// <param name="format">A standard or custom numeric format string.</param>
  /// <exception cref="T:System.FormatException">`format` is not a valid format string.</exception>
  /// <returns>The string representation of the current `System.Numerics.BigInteger` value in the format specified by the `format` parameter.</returns>
  public string ToString(string format);

  /// <summary>Converts the numeric value of the current `System.Numerics.BigInteger` object to its equivalent string representation by using the specified format and culture-specific format information.</summary>
  /// <param name="format">A standard or custom numeric format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`format` is not a valid format string.</exception>
  /// <returns>The string representation of the current `System.Numerics.BigInteger` value as specified by the `format` and `provider` parameters.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Computes the number of trailing zeros in a value.</summary>
  /// <param name="value">The value whose trailing zeroes are to be counted.</param>
  /// <returns>The number of trailing zeros in `value`.</returns>
  public static BigInteger TrailingZeroCount(BigInteger value);

  /// <summary>Call `TryFormat(utf8Destination, bytesWritten, format, provider)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Formats this big integer instance into a span of characters.</summary>
  /// <param name="destination">The span of characters into which this instance will be written.</param>
  /// <param name="charsWritten">When the method returns, contains the length of the span in number of characters.</param>
  /// <param name="format">A read-only span of characters that specifies the format for the formatting operation.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>`true` if the formatting operation succeeds; `false` otherwise.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Call `BigInteger.TryParse(utf8Text, style, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out BigInteger result);

  /// <summary>Call `BigInteger.TryParse(utf8Text, provider, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out BigInteger result);

  /// <summary>Call `BigInteger.TryParse(utf8Text, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out BigInteger result);

  /// <summary>Tries to convert the string representation of a number to its `System.Numerics.BigInteger` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="value">The representation of a number as a read-only span of characters.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `value`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `value`.</param>
  /// <param name="result">When this method returns, contains the `System.Numerics.BigInteger` equivalent to the number that is contained in `value`, or `System.Numerics.BigInteger.Zero` if the conversion failed. The conversion fails if the `value` parameter is an empty character span or is not in a format that is compliant with `style`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` or `System.Globalization.NumberStyles.HexNumber` flag along with another value.</exception>
  /// <returns>`true` if `value` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> value, NumberStyles style, IFormatProvider provider, out BigInteger result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out BigInteger result);

  /// <summary>Tries to convert the representation of a number contained in the specified read-only character span, to its `System.Numerics.BigInteger` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="value">The representation of a number as a read-only span of characters.</param>
  /// <param name="result">When this method returns, contains the `System.Numerics.BigInteger` equivalent to the number that is contained in `value`, or zero (0) if the conversion fails. The conversion fails if the `value` parameter is an empty character span or is not of the correct format. This parameter is passed uninitialized.</param>
  /// <returns>`true` if `value` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> value, out BigInteger result);

  /// <summary>Tries to convert the string representation of a number in a specified style and culture-specific format to its `System.Numerics.BigInteger` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="value">The string representation of a number. The string is interpreted using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `value`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `value`.</param>
  /// <param name="result">When this method returns, contains the `System.Numerics.BigInteger` equivalent to the number that is contained in `value`, or `System.Numerics.BigInteger.Zero` if the conversion failed. The conversion fails if the `value` parameter is `null` or is not in a format that is compliant with `style`. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` includes the `System.Globalization.NumberStyles.AllowHexSpecifier` or `System.Globalization.NumberStyles.HexNumber` flag along with another value.</exception>
  /// <returns>`true` if the `value` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string value, NumberStyles style, IFormatProvider provider, out BigInteger result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out BigInteger result);

  /// <summary>Tries to convert the string representation of a number to its `System.Numerics.BigInteger` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="value">The string representation of a number.</param>
  /// <param name="result">When this method returns, contains the `System.Numerics.BigInteger` equivalent to the number that is contained in `value`, or zero (0) if the conversion fails. The conversion fails if the `value` parameter is `null` or is not of the correct format. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if `value` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string value, out BigInteger result);

  /// <summary>Call `BigInteger.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out BigInteger result, out int charsConsumed);

  /// <summary>Call `BigInteger.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out BigInteger result, out int bytesConsumed);

  /// <summary>Call `BigInteger.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out BigInteger result, out int charsConsumed);

  /// <summary>Copies the value of this `System.Numerics.BigInteger` as little-endian twos-complement bytes, using the fewest number of bytes possible. If the value is zero, outputs one byte whose element is 0x00.</summary>
  /// <param name="destination">The destination span to which the resulting bytes should be written.</param>
  /// <param name="bytesWritten">The number of bytes written to `destination`.</param>
  /// <param name="isUnsigned">`true` to use unsigned encoding; otherwise, `false`.</param>
  /// <param name="isBigEndian">`true` to write the bytes in a big-endian byte order; otherwise, `false`.</param>
  /// <exception cref="T:System.OverflowException">`isUnsigned` is `true` and `System.Numerics.BigInteger.Sign` is negative.</exception>
  /// <returns>`true` if the bytes fit in `destination`; `false` if not all bytes could be written due to lack of space.</returns>
  public bool TryWriteBytes(Span<byte> destination, out int bytesWritten, bool isUnsigned = false, bool isBigEndian = false);
}
