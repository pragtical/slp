/// <summary>Represents an 8-bit signed integer.</summary>
public struct SByte {

  /// <summary>Represents the largest possible value of `System.SByte`. This field is constant.</summary>
  public const sbyte MaxValue;

  /// <summary>Represents the smallest possible value of `System.SByte`. This field is constant.</summary>
  public const sbyte MinValue;

  /// <summary>Computes the absolute of a value.</summary>
  /// <param name="value">The value for which to get its absolute.</param>
  /// <returns>The absolute of `value`.</returns>
  public static sbyte Abs(sbyte value);

  /// <summary>Clamps a value to an inclusive minimum and maximum value.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static sbyte Clamp(sbyte value, sbyte min, sbyte max);

  /// <summary>Compares this instance to a specified object and returns an indication of their relative values.</summary>
  /// <param name="obj">An object to compare, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`obj` is not an `System.SByte`.</exception>
  /// <returns>A signed number indicating the relative values of this instance and `obj`. ``` Return Value`` Description```` Less than zero`` This instance is less than `obj`.```` Zero`` This instance is equal to `obj`.```` Greater than zero`` This instance is greater than `obj`, or `obj` is `null`.```</returns>
  public int CompareTo(object obj);

  /// <summary>Compares this instance to a specified 8-bit signed integer and returns an indication of their relative values.</summary>
  /// <param name="value">An 8-bit signed integer to compare.</param>
  /// <returns>A signed integer that indicates the relative order of this instance and `value`. ``` Return Value`` Description```` Less than zero`` This instance is less than `value`.```` Zero`` This instance is equal to `value`.```` Greater than zero`` This instance is greater than `value`.```</returns>
  public int CompareTo(sbyte value);

  /// <summary>Copies the sign of a value to the sign of another value.</summary>
  /// <param name="value">The value whose magnitude is used in the result.</param>
  /// <param name="sign">The value whose sign is used in the result.</param>
  /// <returns>A value with the magnitude of `value` and the sign of `sign`.</returns>
  public static sbyte CopySign(sbyte value, sbyte sign);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static sbyte CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static sbyte CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static sbyte CreateTruncating<TOther>(TOther value);

  /// <summary>Computes the quotient and remainder of two values.</summary>
  /// <param name="left">The value that `right` divides.</param>
  /// <param name="right">The value that divides `left`.</param>
  /// <returns>The quotient and remainder of `left` divided-by `right`.</returns>
  public static ValueTuple<sbyte,sbyte> DivRem(sbyte left, sbyte right);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance.</param>
  /// <returns>`true` if `obj` is an instance of `System.SByte` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value indicating whether this instance is equal to a specified `System.SByte` value.</summary>
  /// <param name="obj">An `System.SByte` value to compare to this instance.</param>
  /// <returns>`true` if `obj` has the same value as this instance; otherwise, `false`.</returns>
  public bool Equals(sbyte obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the `System.TypeCode` for value type `System.SByte`.</summary>
  /// <returns>The enumerated constant, `System.TypeCode.SByte`.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(sbyte value);

  /// <summary>Determines if a value is negative.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is negative; otherwise, `false`.</returns>
  public static bool IsNegative(sbyte value);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(sbyte value);

  /// <summary>Determines if a value is positive.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is positive; otherwise, `false`.</returns>
  public static bool IsPositive(sbyte value);

  /// <summary>Determines if a value is a power of two.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a power of two; otherwise, `false`.</returns>
  public static bool IsPow2(sbyte value);

  /// <summary>Computes the number of leading zeros in a value.</summary>
  /// <param name="value">The value whose leading zeroes are to be counted.</param>
  /// <returns>The number of leading zeros in `value`.</returns>
  public static sbyte LeadingZeroCount(sbyte value);

  /// <summary>Call `SByte.Log10(value)` to obtain a `sbyte` value.</summary>
  public static sbyte Log10(sbyte value);

  /// <summary>Computes the log2 of a value.</summary>
  /// <param name="value">The value whose log2 is to be computed.</param>
  /// <returns>The log2 of `value`.</returns>
  public static sbyte Log2(sbyte value);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static sbyte Max(sbyte x, sbyte y);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static sbyte MaxMagnitude(sbyte x, sbyte y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static sbyte Min(sbyte x, sbyte y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static sbyte MinMagnitude(sbyte x, sbyte y);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static sbyte Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static sbyte Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Converts the span representation of a number that is in a specified style and culture-specific format to its 8-bit signed equivalent.</summary>
  /// <param name="s">A span containing the characters representing the number to convert. The span is interpreted by using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`. If `provider` is `null`, the thread current culture is used.</param>
  /// <returns>An 8-bit signed byte value that is equivalent to the number specified in the `s` parameter.</returns>
  public static sbyte Parse(ReadOnlySpan<char> s, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static sbyte Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the string representation of a number to its 8-bit signed integer equivalent.</summary>
  /// <param name="s">A string that represents a number to convert. The string is interpreted using the `System.Globalization.NumberStyles.Integer` style.</param>
  /// <exception cref="T:System.ArgumentException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not consist of an optional sign followed by a sequence of digits (zero through nine).</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to the number contained in the `s` parameter.</returns>
  public static sbyte Parse(string s);

  /// <summary>Converts the string representation of a number in a specified style to its 8-bit signed integer equivalent.</summary>
  /// <param name="s">A string that contains a number to convert. The string is interpreted using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in a format that is compliant with `style`.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`. -or- `s` includes non-zero, fractional digits.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to the number specified in `s`.</returns>
  public static sbyte Parse(string s, NumberStyles style);

  /// <summary>Converts the string representation of a number that is in a specified style and culture-specific format to its 8-bit signed equivalent.</summary>
  /// <param name="s">A string that contains the number to convert. The string is interpreted by using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of the enumeration values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`. If `provider` is `null`, the thread current culture is used.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in a format that is compliant with `style`.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number that is less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`. -or- `s` includes non-zero, fractional digits.</exception>
  /// <returns>An 8-bit signed byte value that is equivalent to the number specified in the `s` parameter.</returns>
  public static sbyte Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified culture-specific format to its 8-bit signed integer equivalent.</summary>
  /// <param name="s">A string that represents a number to convert. The string is interpreted using the `System.Globalization.NumberStyles.Integer` style.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`. If `provider` is `null`, the thread current culture is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An 8-bit signed integer that is equivalent to the number specified in `s`.</returns>
  public static sbyte Parse(string s, IFormatProvider provider);

  /// <summary>Computes the number of bits that are set in a value.</summary>
  /// <param name="value">The value whose set bits are to be counted.</param>
  /// <returns>The number of set bits in `value`.</returns>
  public static sbyte PopCount(sbyte value);

  /// <summary>Rotates a value left by a given amount.</summary>
  /// <param name="value">The value that is rotated left by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated left.</param>
  /// <returns>The result of rotating `value` left by `rotateAmount`.</returns>
  public static sbyte RotateLeft(sbyte value, int rotateAmount);

  /// <summary>Rotates a value right by a given amount.</summary>
  /// <param name="value">The value that is rotated right by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated right.</param>
  /// <returns>The result of rotating `value` right by `rotateAmount`.</returns>
  public static sbyte RotateRight(sbyte value, int rotateAmount);

  /// <summary>Computes the sign of a value.</summary>
  /// <param name="value">The value whose sign is to be computed.</param>
  /// <returns>A positive value if `value` is positive, `System.Numerics.INumberBase.Zero` if `value` is zero, and a negative value if `value` is negative.</returns>
  public static int Sign(sbyte value);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation.</summary>
  /// <returns>The string representation of the value of this instance, consisting of a negative sign if the value is negative, and a sequence of digits ranging from 0 to 9 with no leading zeroes.</returns>
  public string ToString();

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the value of this instance, as specified by `provider`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation, using the specified format.</summary>
  /// <param name="format">A standard or custom numeric format string.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format`.</returns>
  public string ToString(string format);

  /// <summary>Converts the numeric value of this instance to its equivalent string representation using the specified format and culture-specific format information.</summary>
  /// <param name="format">A standard or custom numeric format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`format` is invalid.</exception>
  /// <returns>The string representation of the value of this instance as specified by `format` and `provider`.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Computes the number of trailing zeros in a value.</summary>
  /// <param name="value">The value whose trailing zeroes are to be counted.</param>
  /// <returns>The number of trailing zeros in `value`.</returns>
  public static sbyte TrailingZeroCount(sbyte value);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current 8-bit signed integer instance into the provided span of characters.</summary>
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
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out sbyte result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out sbyte result);

  /// <summary>Tries to convert a UTF-8 character span containing the string representation of a number to its 8-bit signed integer equivalent.</summary>
  /// <param name="utf8Text">A span containing the UTF-8 characters representing the number to convert.</param>
  /// <param name="result">When this method returns, contains the 8-bit signed integer value equivalent to the number contained in `utf8Text` if the conversion succeeded, or zero if the conversion failed. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `utf8Text` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out sbyte result);

  /// <summary>Tries to convert the span representation of a number in a specified style and culture-specific format to its `System.SByte` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters that represent the number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the 8-bit signed integer value equivalent to the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty`, is not in a format compliant with `style`, or represents a number less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out sbyte result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out sbyte result);

  /// <summary>Tries to convert the span representation of a number to its `System.SByte` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing the number to convert.</param>
  /// <param name="result">When this method returns, contains the 8-bit signed integer value that is equivalent to the number contained in `s` if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty`, is not in the correct format, or represents a number that is less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out sbyte result);

  /// <summary>Tries to convert the string representation of a number in a specified style and culture-specific format to its `System.SByte` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string representing a number to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the permitted format of `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the 8-bit signed integer value equivalent to the number contained in `s`, if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty`, is not in a format compliant with `style`, or represents a number less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out sbyte result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out sbyte result);

  /// <summary>Tries to convert the string representation of a number to its `System.SByte` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string that contains a number to convert.</param>
  /// <param name="result">When this method returns, contains the 8-bit signed integer value that is equivalent to the number contained in `s` if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty`, is not in the correct format, or represents a number that is less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out sbyte result);

  /// <summary>Call `SByte.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out sbyte result, out int charsConsumed);

  /// <summary>Call `SByte.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out sbyte result, out int bytesConsumed);

  /// <summary>Call `SByte.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out sbyte result, out int charsConsumed);
}
