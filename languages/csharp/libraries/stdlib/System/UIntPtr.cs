using System;

/// <summary>Represents an unsigned integer where the bit-width is the same as a pointer.</summary>
public struct UIntPtr {

  /// <summary>A read-only field that represents an unsigned integer that has been initialized to zero.</summary>
  public static UIntPtr Zero;

  /// <summary>Represents the largest possible value of `System.UIntPtr`.</summary>
  /// <returns>The largest possible value of `System.UIntPtr`.</returns>
  public static UIntPtr MaxValue { get; }

  /// <summary>Represents the smallest possible value of `System.UIntPtr`.</summary>
  /// <returns>The smallest possible value of `System.UIntPtr`.</returns>
  public static UIntPtr MinValue { get; }

  /// <summary>Gets the size of this instance.</summary>
  /// <returns>The size of an unsigned integer in the executing process, measured in bytes. The value of this property is 4 in a 32-bit process, and 8 in a 64-bit process. You can define the process type by setting the `/platform` switch when you compile your code with the C# and Visual Basic compilers.</returns>
  public static int Size { get; }

  /// <summary>Initializes a new instance of the `System.UIntPtr` structure using the specified 32-bit unsigned integer.</summary>
  /// <param name="value">A 32-bit unsigned integer.</param>
  public UIntPtr(uint value);

  /// <summary>Initializes a new instance of `System.UIntPtr` using the specified 64-bit unsigned integer.</summary>
  /// <param name="value">A 64-bit unsigned integer.</param>
  /// <exception cref="T:System.OverflowException">In a 32-bit process, `value` is too large to represent as an `System.UIntPtr`.</exception>
  public UIntPtr(ulong value);

  /// <summary>Initializes a new instance of `System.UIntPtr` using the specified pointer to an unspecified type.</summary>
  /// <param name="value">A pointer to an unspecified type.</param>
  public UIntPtr(void* value);

  /// <summary>Adds an offset to an unsigned integer.</summary>
  /// <param name="pointer">The unsigned integer to add the offset to.</param>
  /// <param name="offset">The offset to add.</param>
  /// <returns>A new unsigned integer that reflects the addition of `offset` to `pointer`.</returns>
  public static UIntPtr Add(UIntPtr pointer, int offset);

  /// <summary>Produces the full product of two unsigned native integers.</summary>
  /// <param name="left">The integer to multiply with `right`.</param>
  /// <param name="right">The integer to multiply with `left`.</param>
  /// <param name="lower">The lower half of the full product.</param>
  /// <returns>The upper half of the full product.</returns>
  public static UIntPtr BigMul(UIntPtr left, UIntPtr right, out UIntPtr lower);

  /// <summary>Clamps a value to an inclusive minimum and maximum value.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static UIntPtr Clamp(UIntPtr value, UIntPtr min, UIntPtr max);

  /// <summary>Compares the current instance with another object of the same type and returns an integer that indicates whether the current instance precedes, follows, or occurs in the same position in the sort order as the other object.</summary>
  /// <param name="value">An object to compare, or `null`.</param>
  /// <returns>A value that indicates the relative order of the objects being compared. The return value has these meanings: ``` Value`` Meaning```` Less than zero`` This instance precedes `value` in the sort order.```` Zero`` This instance occurs in the same position in the sort order as `value`.```` Greater than zero`` This instance follows `value` in the sort order.```</returns>
  public int CompareTo(object value);

  /// <summary>Compares the current instance with another object of the same type and returns an integer that indicates whether the current instance precedes, follows, or occurs in the same position in the sort order as the other object.</summary>
  /// <param name="value">An unsigned native integer to compare.</param>
  /// <returns>A value that indicates the relative order of the objects being compared. The return value has these meanings: ``` Value`` Meaning```` Less than zero`` This instance precedes `value` in the sort order.```` Zero`` This instance occurs in the same position in the sort order as `value`.```` Greater than zero`` This instance follows `value` in the sort order.```</returns>
  public int CompareTo(UIntPtr value);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static UIntPtr CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that is used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static UIntPtr CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that is used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static UIntPtr CreateTruncating<TOther>(TOther value);

  /// <summary>Computes the quotient and remainder of two values.</summary>
  /// <param name="left">The value that `right` divides.</param>
  /// <param name="right">The value that divides `left`.</param>
  /// <returns>The quotient and remainder of `left` divided-by `right`.</returns>
  public static ValueTuple<UIntPtr,UIntPtr> DivRem(UIntPtr left, UIntPtr right);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance or `null`.</param>
  /// <returns>`true` if `obj` is an instance of `System.UIntPtr` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(UIntPtr other);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(UIntPtr value);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(UIntPtr value);

  /// <summary>Determines if a value is a power of two.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a power of two; otherwise, `false`.</returns>
  public static bool IsPow2(UIntPtr value);

  /// <summary>Computes the number of leading zeros in a value.</summary>
  /// <param name="value">The value whose leading zeroes are to be counted.</param>
  /// <returns>The number of leading zeros in `value`.</returns>
  public static UIntPtr LeadingZeroCount(UIntPtr value);

  /// <summary>Call `UIntPtr.Log10(value)` to obtain a `UIntPtr` value.</summary>
  public static UIntPtr Log10(UIntPtr value);

  /// <summary>Computes the log2 of a value.</summary>
  /// <param name="value">The value whose log2 is to be computed.</param>
  /// <returns>The log2 of `value`.</returns>
  public static UIntPtr Log2(UIntPtr value);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static UIntPtr Max(UIntPtr x, UIntPtr y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static UIntPtr Min(UIntPtr x, UIntPtr y);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static UIntPtr Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static UIntPtr Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Converts the read-only span of characters representation of a number in optionally specified style and optionally specified culture-specific format to its unsigned native integer equivalent.</summary>
  /// <param name="s">A read-only span of characters containing a number to convert.</param>
  /// <param name="style">An optional bitwise combination of the enumeration values that indicates the style elements that can be present in `s`. The default value is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information about `s`. The default value is `default`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value or `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.UIntPtr.MinValue` or greater than `System.UIntPtr.MaxValue`.</exception>
  /// <returns>An unsigned native integer equivalent to the number contained in `s`.</returns>
  public static UIntPtr Parse(ReadOnlySpan<char> s, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static UIntPtr Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the string representation of a number to its unsigned native integer equivalent.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.UIntPtr.MinValue` or greater than `System.UIntPtr.MaxValue`.</exception>
  /// <returns>An unsigned native integer equivalent to the number contained in `s`.</returns>
  public static UIntPtr Parse(string s);

  /// <summary>Converts the string representation of a number in a specified style to its unsigned native integer equivalent.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value or `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.UIntPtr.MinValue` or greater than `System.UIntPtr.MaxValue`.</exception>
  /// <returns>An unsigned native integer equivalent to the number contained in `s`.</returns>
  public static UIntPtr Parse(string s, NumberStyles style);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its unsigned native integer equivalent.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value or `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.UIntPtr.MinValue` or greater than `System.UIntPtr.MaxValue`.</exception>
  /// <returns>An unsigned native integer equivalent to the number contained in `s`.</returns>
  public static UIntPtr Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified culture-specific format to its unsigned native integer equivalent.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.UIntPtr.MinValue` or greater than `System.UIntPtr.MaxValue`.</exception>
  /// <returns>An unsigned native integer equivalent to the number contained in `s`.</returns>
  public static UIntPtr Parse(string s, IFormatProvider provider);

  /// <summary>Computes the number of bits that are set in a value.</summary>
  /// <param name="value">The value whose set bits are to be counted.</param>
  /// <returns>The number of set bits in `value`.</returns>
  public static UIntPtr PopCount(UIntPtr value);

  /// <summary>Rotates a value left by a given amount.</summary>
  /// <param name="value">The value that is rotated left by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated left.</param>
  /// <returns>The result of rotating `value` left by `rotateAmount`.</returns>
  public static UIntPtr RotateLeft(UIntPtr value, int rotateAmount);

  /// <summary>Rotates a value right by a given amount.</summary>
  /// <param name="value">The value that is rotated right by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated right.</param>
  /// <returns>The result of rotating `value` right by `rotateAmount`.</returns>
  public static UIntPtr RotateRight(UIntPtr value, int rotateAmount);

  /// <summary>Computes the sign of a value.</summary>
  /// <param name="value">The value whose sign is to be computed.</param>
  /// <returns>A positive value if `value` is positive, `System.Numerics.INumberBase.Zero` if `value` is zero, and a negative value if `value` is negative.</returns>
  public static int Sign(UIntPtr value);

  /// <summary>Subtracts an offset from an unsigned integer.</summary>
  /// <param name="pointer">The unsigned integer to subtract the offset from.</param>
  /// <param name="offset">The offset to subtract.</param>
  /// <returns>A new unsigned integer that reflects the subtraction of `offset` from `pointer`.</returns>
  public static UIntPtr Subtract(UIntPtr pointer, int offset);

  /// <summary>Converts the value of this instance to a pointer to an unspecified type.</summary>
  /// <returns>A pointer to `System.Void`; that is, a pointer to memory containing data of an unspecified type.</returns>
  public void* ToPointer();

  /// <summary>Converts the numeric value of this instance to its equivalent string representation.</summary>
  /// <returns>The string representation of the value of this instance.</returns>
  public string ToString();

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified format and culture-specific format information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the value of this instance as specified by `provider`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation, using the specified format.</summary>
  /// <param name="format">A standard or custom numeric format string.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid or not supported.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format`.</returns>
  public string ToString(string format);

  /// <summary>Formats the value of the current instance using the specified format.</summary>
  /// <param name="format">The format to use. -or- A `null` reference (`Nothing` in Visual Basic) to use the default format defined for the type of the `System.IFormattable` implementation.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid or not supported.</exception>
  /// <returns>The value of the current instance in the specified format.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Converts the value of this instance to a 32-bit unsigned integer.</summary>
  /// <exception cref="T:System.OverflowException">In a 64-bit process, the value of this instance is too large to represent as a 32-bit unsigned integer.</exception>
  /// <returns>A 32-bit unsigned integer equal to the value of this instance.</returns>
  public uint ToUInt32();

  /// <summary>Converts the value of this instance to a 64-bit unsigned integer.</summary>
  /// <returns>A 64-bit unsigned integer equal to the value of this instance.</returns>
  public ulong ToUInt64();

  /// <summary>Computes the number of trailing zeros in a value.</summary>
  /// <param name="value">The value whose trailing zeroes are to be counted.</param>
  /// <returns>The number of trailing zeros in `value`.</returns>
  public static UIntPtr TrailingZeroCount(UIntPtr value);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out UIntPtr result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out UIntPtr result);

  /// <summary>Tries to convert a UTF-8 character span containing the string representation of a number to its unsigned integer equivalent.</summary>
  /// <param name="utf8Text">A span containing the UTF-8 characters representing the number to convert.</param>
  /// <param name="result">When this method returns, contains the unsigned integer value equivalent to the number contained in `utf8Text` if the conversion succeeded, or zero if the conversion failed. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `utf8Text` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out UIntPtr result);

  /// <summary>Converts the read-only span of characters representation of a number in a specified style and culture-specific format to its unsigned native integer equivalent. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="s">A read-only span of characters containing a number to convert. The span is interpreted using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the unsigned native integer value equivalent of the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is empty, is not of the correct format, or represents a number less than `System.UIntPtr.MinValue` or greater than `System.UIntPtr.MaxValue`. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out UIntPtr result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">A read-only span of characters containing a number to convert.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out UIntPtr result);

  /// <summary>Converts the read-only span of characters representation of a number to its unsigned native integer equivalent. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="s">A read-only span of characters containing a number to convert.</param>
  /// <param name="result">When this method returns, contains the unsigned native integer value equivalent of the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is empty, is not of the correct format, or represents a number less than `System.UIntPtr.MinValue` or greater than `System.UIntPtr.MaxValue`. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out UIntPtr result);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its unsigned native integer equivalent. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing a number to convert. The string is interpreted using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `s`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the unsigned native integer value equivalent of the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or empty, is not of the correct format, or represents a number less than `System.UIntPtr.MinValue` or greater than `System.UIntPtr.MaxValue`. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out UIntPtr result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out UIntPtr result);

  /// <summary>Converts the string representation of a number to its unsigned native integer equivalent. A return value indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string containing a number to convert.</param>
  /// <param name="result">When this method returns, contains the unsigned native integer value equivalent of the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or empty, is not of the correct format, or represents a number less than `System.UIntPtr.MinValue` or greater than `System.UIntPtr.MaxValue`. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out UIntPtr result);

  /// <summary>Call `UIntPtr.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out UIntPtr result, out int charsConsumed);

  /// <summary>Call `UIntPtr.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out UIntPtr result, out int bytesConsumed);

  /// <summary>Call `UIntPtr.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out UIntPtr result, out int charsConsumed);
}
