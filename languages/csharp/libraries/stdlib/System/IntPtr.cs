using System;

/// <summary>Represents a signed integer where the bit-width is the same as a pointer.</summary>
public struct IntPtr {

  /// <summary>A read-only field that represents a signed integer that has been initialized to zero.</summary>
  public static IntPtr Zero;

  /// <summary>Gets the largest possible value of `System.IntPtr`.</summary>
  /// <returns>The largest possible value of `System.IntPtr`.</returns>
  public static IntPtr MaxValue { get; }

  /// <summary>Gets the smallest possible value of `System.IntPtr`.</summary>
  /// <returns>The smallest possible value of `System.IntPtr`.</returns>
  public static IntPtr MinValue { get; }

  /// <summary>Gets the size of this instance.</summary>
  /// <returns>The size of a signed integer in the executing process, measured in bytes. The value of this property is 4 in a 32-bit process, and 8 in a 64-bit process. You can define the process type by setting the `/platform` switch when you compile your code with the C# and Visual Basic compilers.</returns>
  public static int Size { get; }

  /// <summary>Initializes a new instance of `System.IntPtr` using the specified 32-bit signed integer.</summary>
  /// <param name="value">A 32-bit signed integer.</param>
  public IntPtr(int value);

  /// <summary>Initializes a new instance of `System.IntPtr` using the specified 64-bit signed integer.</summary>
  /// <param name="value">A 64-bit signed integer.</param>
  /// <exception cref="T:System.OverflowException">In a 32-bit process, `value` is too large or too small to represent as an `System.IntPtr`.</exception>
  public IntPtr(long value);

  /// <summary>Initializes a new instance of `System.IntPtr` using the specified pointer to an unspecified type.</summary>
  /// <param name="value">A pointer to an unspecified type.</param>
  public IntPtr(void* value);

  /// <summary>Computes the absolute of a value.</summary>
  /// <param name="value">The value for which to get its absolute.</param>
  /// <returns>The absolute of `value`.</returns>
  public static IntPtr Abs(IntPtr value);

  /// <summary>Adds an offset to a signed integer.</summary>
  /// <param name="pointer">The signed integer to add the offset to.</param>
  /// <param name="offset">The offset to add.</param>
  /// <returns>A new signed integer that reflects the addition of `offset` to `pointer`.</returns>
  public static IntPtr Add(IntPtr pointer, int offset);

  /// <summary>Produces the full product of two unsigned native integers.</summary>
  /// <param name="left">The integer to multiply with `right`.</param>
  /// <param name="right">The integer to multiply with `left`.</param>
  /// <param name="lower">The lower half of the full product.</param>
  /// <returns>The upper half of the full product.</returns>
  public static IntPtr BigMul(IntPtr left, IntPtr right, out IntPtr lower);

  /// <summary>Clamps a value to an inclusive minimum and maximum value.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static IntPtr Clamp(IntPtr value, IntPtr min, IntPtr max);

  /// <summary>Compares the current instance with another object of the same type and returns an integer that indicates whether the current instance precedes, follows, or occurs in the same position in the sort order as the other object.</summary>
  /// <param name="value">A signed native integer to compare.</param>
  /// <returns>A value that indicates the relative order of the objects being compared. The return value has these meanings: ``` Value`` Meaning```` Less than zero`` This instance precedes `value` in the sort order.```` Zero`` This instance occurs in the same position in the sort order as `value`.```` Greater than zero`` This instance follows `value` in the sort order.```</returns>
  public int CompareTo(IntPtr value);

  /// <summary>Compares the current instance with another object of the same type and returns an integer that indicates whether the current instance precedes, follows, or occurs in the same position in the sort order as the other object.</summary>
  /// <param name="value">An object to compare, or `null`.</param>
  /// <returns>A value that indicates the relative order of the objects being compared. The return value has these meanings: ``` Value`` Meaning```` Less than zero`` This instance precedes `value` in the sort order.```` Zero`` This instance occurs in the same position in the sort order as `value`.```` Greater than zero`` This instance follows `value` in the sort order.```</returns>
  public int CompareTo(object value);

  /// <summary>Copies the sign of a value to the sign of another value.</summary>
  /// <param name="value">The value whose magnitude is used in the result.</param>
  /// <param name="sign">The value whose sign is used in the result.</param>
  /// <returns>A value with the magnitude of `value` and the sign of `sign`.</returns>
  public static IntPtr CopySign(IntPtr value, IntPtr sign);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static IntPtr CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that is used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static IntPtr CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that is used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static IntPtr CreateTruncating<TOther>(TOther value);

  /// <summary>Computes the quotient and remainder of two values.</summary>
  /// <param name="left">The value that `right` divides.</param>
  /// <param name="right">The value that divides `left`.</param>
  /// <returns>The quotient and remainder of `left` divided-by `right`.</returns>
  public static ValueTuple<IntPtr,IntPtr> DivRem(IntPtr left, IntPtr right);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(IntPtr other);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance or `null`.</param>
  /// <returns>`true` if `obj` is an instance of `System.IntPtr` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(IntPtr value);

  /// <summary>Determines if a value is negative.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is negative; otherwise, `false`.</returns>
  public static bool IsNegative(IntPtr value);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(IntPtr value);

  /// <summary>Determines if a value is positive.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is positive; otherwise, `false`.</returns>
  public static bool IsPositive(IntPtr value);

  /// <summary>Determines if a value is a power of two.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a power of two; otherwise, `false`.</returns>
  public static bool IsPow2(IntPtr value);

  /// <summary>Computes the number of leading zeros in a value.</summary>
  /// <param name="value">The value whose leading zeroes are to be counted.</param>
  /// <returns>The number of leading zeros in `value`.</returns>
  public static IntPtr LeadingZeroCount(IntPtr value);

  /// <summary>Call `IntPtr.Log10(value)` to obtain a `IntPtr` value.</summary>
  public static IntPtr Log10(IntPtr value);

  /// <summary>Computes the log2 of a value.</summary>
  /// <param name="value">The value whose log2 is to be computed.</param>
  /// <returns>The log2 of `value`.</returns>
  public static IntPtr Log2(IntPtr value);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static IntPtr Max(IntPtr x, IntPtr y);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static IntPtr MaxMagnitude(IntPtr x, IntPtr y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static IntPtr Min(IntPtr x, IntPtr y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static IntPtr MinMagnitude(IntPtr x, IntPtr y);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static IntPtr Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static IntPtr Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Converts the read-only span of characters representation of a number in a specified style and culture-specific format to its signed native integer equivalent.</summary>
  /// <param name="s">A read-only span of characters containing a number to convert.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value or `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.IntPtr.MinValue` or greater than `System.IntPtr.MaxValue`.</exception>
  /// <returns>A signed native integer equivalent to the number contained in `s`.</returns>
  public static IntPtr Parse(ReadOnlySpan<char> s, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static IntPtr Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the string representation of a number to its signed native integer equivalent.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.IntPtr.MinValue` or greater than `System.IntPtr.MaxValue`.</exception>
  /// <returns>A signed native integer equivalent to the number contained in `s`.</returns>
  public static IntPtr Parse(string s);

  /// <summary>Converts the string representation of a number in a specified style to its signed native integer equivalent.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value or `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.IntPtr.MinValue` or greater than `System.IntPtr.MaxValue`.</exception>
  /// <returns>A signed native integer equivalent to the number contained in `s`.</returns>
  public static IntPtr Parse(string s, NumberStyles style);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its signed native integer equivalent.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value or `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.IntPtr.MinValue` or greater than `System.IntPtr.MaxValue`.</exception>
  /// <returns>A signed native integer equivalent to the number contained in `s`.</returns>
  public static IntPtr Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified culture-specific format to its signed native integer equivalent.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.IntPtr.MinValue` or greater than `System.IntPtr.MaxValue`.</exception>
  /// <returns>A signed native integer equivalent to the number contained in `s`.</returns>
  public static IntPtr Parse(string s, IFormatProvider provider);

  /// <summary>Computes the number of bits that are set in a value.</summary>
  /// <param name="value">The value whose set bits are to be counted.</param>
  /// <returns>The number of set bits in `value`.</returns>
  public static IntPtr PopCount(IntPtr value);

  /// <summary>Rotates a value left by a given amount.</summary>
  /// <param name="value">The value that is rotated left by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated left.</param>
  /// <returns>The result of rotating `value` left by `rotateAmount`.</returns>
  public static IntPtr RotateLeft(IntPtr value, int rotateAmount);

  /// <summary>Rotates a value right by a given amount.</summary>
  /// <param name="value">The value that is rotated right by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated right.</param>
  /// <returns>The result of rotating `value` right by `rotateAmount`.</returns>
  public static IntPtr RotateRight(IntPtr value, int rotateAmount);

  /// <summary>Computes the sign of a value.</summary>
  /// <param name="value">The value whose sign is to be computed.</param>
  /// <returns>A positive value if `value` is positive, `System.Numerics.INumberBase.Zero` if `value` is zero, and a negative value if `value` is negative.</returns>
  public static int Sign(IntPtr value);

  /// <summary>Subtracts an offset from a signed integer.</summary>
  /// <param name="pointer">The signed integer to subtract the offset from.</param>
  /// <param name="offset">The offset to subtract.</param>
  /// <returns>A new signed integer that reflects the subtraction of `offset` from `pointer`.</returns>
  public static IntPtr Subtract(IntPtr pointer, int offset);

  /// <summary>Converts the value of this instance to a 32-bit signed integer.</summary>
  /// <exception cref="T:System.OverflowException">In a 64-bit process, the value of this instance is too large or too small to represent as a 32-bit signed integer.</exception>
  /// <returns>A 32-bit signed integer equal to the value of this instance.</returns>
  public int ToInt32();

  /// <summary>Converts the value of this instance to a 64-bit signed integer.</summary>
  /// <returns>A 64-bit signed integer equal to the value of this instance.</returns>
  public long ToInt64();

  /// <summary>Converts the value of this instance to a pointer to an unspecified type.</summary>
  /// <returns>A pointer to `System.Void`; that is, a pointer to memory containing data of an unspecified type.</returns>
  public void* ToPointer();

  /// <summary>Converts the numeric value of the current `System.IntPtr` object to its equivalent string representation.</summary>
  /// <returns>The string representation of the value of this instance.</returns>
  public string ToString();

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified format and culture-specific format information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the value of this instance as specified by `provider`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the numeric value of the current `System.IntPtr` object to its equivalent string representation.</summary>
  /// <param name="format">A format specification that governs how the current `System.IntPtr` object is converted.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid or not supported.</exception>
  /// <returns>The string representation of the value of the current `System.IntPtr` object.</returns>
  public string ToString(string format);

  /// <summary>Formats the value of the current instance using the specified format.</summary>
  /// <param name="format">The format to use. -or- A `null` reference (`Nothing` in Visual Basic) to use the default format defined for the type of the `System.IFormattable` implementation.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The value of the current instance in the specified format.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Computes the number of trailing zeros in a value.</summary>
  /// <param name="value">The value whose trailing zeroes are to be counted.</param>
  /// <returns>The number of trailing zeros in `value`.</returns>
  public static IntPtr TrailingZeroCount(IntPtr value);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current instance into the provided span of characters.</summary>
  /// <param name="destination">The span where this instance's value formatted as a span of characters should be written.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">The characters that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out IntPtr result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out IntPtr result);

  /// <summary>Tries to convert a UTF-8 character span containing the string representation of a number to its signed integer equivalent.</summary>
  /// <param name="utf8Text">A span containing the UTF-8 characters representing the number to convert.</param>
  /// <param name="result">When this method returns, contains the signed integer value equivalent to the number contained in `utf8Text` if the conversion succeeded, or zero if the conversion failed. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `utf8Text` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out IntPtr result);

  /// <summary>Converts the read-only span of characters representation of a number in a specified style and culture-specific format to its signed native integer equivalent. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="s">A read-only span of characters containing a number to convert. The string is interpreted using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the signed native integer value equivalent of the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is empty, is not of the correct format, or represents a number less than `System.IntPtr.MinValue` or greater than `System.IntPtr.MaxValue`. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out IntPtr result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">A read-only span of characters containing a number to convert.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out IntPtr result);

  /// <summary>Converts the read-only span of characters representation of a number to its signed native integer equivalent. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="s">A read-only span of characters containing a number to convert.</param>
  /// <param name="result">When this method returns, contains the signed native integer equivalent of the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is empty, is not of the correct format, or represents a number less than `System.IntPtr.MinValue` or greater than `System.IntPtr.MaxValue`. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out IntPtr result);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its signed native integer equivalent. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing a number to convert. The string is interpreted using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the signed native integer value equivalent of the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or empty, is not of the correct format, or represents a number less than `System.IntPtr.MinValue` or greater than `System.IntPtr.MaxValue`. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out IntPtr result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out IntPtr result);

  /// <summary>Converts the string representation of a number to its signed native integer equivalent. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="result">When this method returns, contains the signed native integer value equivalent of the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or empty, is not of the correct format, or represents a number less than `System.IntPtr.MinValue` or greater than `System.IntPtr.MaxValue`. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out IntPtr result);

  /// <summary>Call `IntPtr.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out IntPtr result, out int charsConsumed);

  /// <summary>Call `IntPtr.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out IntPtr result, out int bytesConsumed);

  /// <summary>Call `IntPtr.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out IntPtr result, out int charsConsumed);
}
