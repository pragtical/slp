/// <summary>Represents an 8-bit unsigned integer.</summary>
public struct Byte {

  /// <summary>Represents the largest possible value of a `System.Byte`. This field is constant.</summary>
  public const byte MaxValue;

  /// <summary>Represents the smallest possible value of a `System.Byte`. This field is constant.</summary>
  public const byte MinValue;

  /// <summary>Clamps a value to an inclusive minimum and maximum value.</summary>
  /// <param name="value">The value to clamp.</param>
  /// <param name="min">The inclusive minimum to which `value` should clamp.</param>
  /// <param name="max">The inclusive maximum to which `value` should clamp.</param>
  /// <returns>The result of clamping `value` to the inclusive range of `min` and `max`.</returns>
  public static byte Clamp(byte value, byte min, byte max);

  /// <summary>Compares this instance to a specified 8-bit unsigned integer and returns an indication of their relative values.</summary>
  /// <param name="value">An 8-bit unsigned integer to compare.</param>
  /// <returns>A signed integer that indicates the relative order of this instance and `value`. ``` Return Value`` Description```` Less than zero`` This instance is less than `value`.```` Zero`` This instance is equal to `value`.```` Greater than zero`` This instance is greater than `value`.```</returns>
  public int CompareTo(byte value);

  /// <summary>Compares this instance to a specified object and returns an indication of their relative values.</summary>
  /// <param name="value">An object to compare, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`value` is not a `System.Byte`.</exception>
  /// <returns>A signed integer that indicates the relative order of this instance and `value`. ``` Return Value`` Description```` Less than zero`` This instance is less than `value`.```` Zero`` This instance is equal to `value`.```` Greater than zero`` This instance is greater than `value`, or `value` is `null`.```</returns>
  public int CompareTo(object value);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static byte CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static byte CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static byte CreateTruncating<TOther>(TOther value);

  /// <summary>Computes the quotient and remainder of two values.</summary>
  /// <param name="left">The value that `right` divides.</param>
  /// <param name="right">The value that divides `left`.</param>
  /// <returns>The quotient and remainder of `left` divided-by `right`.</returns>
  public static ValueTuple<byte,byte> DivRem(byte left, byte right);

  /// <summary>Returns a value indicating whether this instance and a specified `System.Byte` object represent the same value.</summary>
  /// <param name="obj">An object to compare to this instance.</param>
  /// <returns>`true` if `obj` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(byte obj);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` is an instance of `System.Byte` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.Byte`.</returns>
  public int GetHashCode();

  /// <summary>Returns the `System.TypeCode` for value type `System.Byte`.</summary>
  /// <returns>The enumerated constant, `System.TypeCode.Byte`.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(byte value);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(byte value);

  /// <summary>Determines if a value is a power of two.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a power of two; otherwise, `false`.</returns>
  public static bool IsPow2(byte value);

  /// <summary>Computes the number of leading zeros in a value.</summary>
  /// <param name="value">The value whose leading zeroes are to be counted.</param>
  /// <returns>The number of leading zeros in `value`.</returns>
  public static byte LeadingZeroCount(byte value);

  /// <summary>Call `Byte.Log10(value)` to obtain a `byte` value.</summary>
  public static byte Log10(byte value);

  /// <summary>Computes the log2 of a value.</summary>
  /// <param name="value">The value whose log2 is to be computed.</param>
  /// <returns>The log2 of `value`.</returns>
  public static byte Log2(byte value);

  /// <summary>Compares two values to compute which is greater.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is greater than `y`; otherwise, `y`.</returns>
  public static byte Max(byte x, byte y);

  /// <summary>Compares two values to compute which is lesser.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it is less than `y`; otherwise, `y`.</returns>
  public static byte Min(byte x, byte y);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static byte Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static byte Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Converts the span representation of a number in a specified style and culture-specific format to its `System.Byte` equivalent.</summary>
  /// <param name="s">A span containing the characters representing the value to convert.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific information about the format of `s`. If `provider` is `null`, the thread current culture is used.</param>
  /// <returns>A byte value that is equivalent to the number contained in `s`.</returns>
  public static byte Parse(ReadOnlySpan<char> s, NumberStyles style = 7, IFormatProvider provider = default);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static byte Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the string representation of a number to its `System.Byte` equivalent.</summary>
  /// <param name="s">A string that contains a number to convert. The string is interpreted using the `System.Globalization.NumberStyles.Integer` style.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not of the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>A byte value that is equivalent to the number contained in `s`.</returns>
  public static byte Parse(string s);

  /// <summary>Converts the string representation of a number in a specified style to its `System.Byte` equivalent.</summary>
  /// <param name="s">A string that contains a number to convert. The string is interpreted using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not of the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`. -or- `s` includes non-zero, fractional digits.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <returns>A byte value that's equivalent to the number contained in `s`.</returns>
  public static byte Parse(string s, NumberStyles style);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its `System.Byte` equivalent.</summary>
  /// <param name="s">A string that contains a number to convert. The string is interpreted using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific information about the format of `s`. If `provider` is `null`, the thread current culture is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not of the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`. -or- `s` includes non-zero, fractional digits.</exception>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <returns>A byte value that is equivalent to the number contained in `s`.</returns>
  public static byte Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Converts the string representation of a number in a specified culture-specific format to its `System.Byte` equivalent.</summary>
  /// <param name="s">A string that contains a number to convert. The string is interpreted using the `System.Globalization.NumberStyles.Integer` style.</param>
  /// <param name="provider">An object that supplies culture-specific parsing information about `s`. If `provider` is `null`, the thread current culture is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not of the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>A byte value that is equivalent to the number contained in `s`.</returns>
  public static byte Parse(string s, IFormatProvider provider);

  /// <summary>Computes the number of bits that are set in a value.</summary>
  /// <param name="value">The value whose set bits are to be counted.</param>
  /// <returns>The number of set bits in `value`.</returns>
  public static byte PopCount(byte value);

  /// <summary>Rotates a value left by a given amount.</summary>
  /// <param name="value">The value that is rotated left by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated left.</param>
  /// <returns>The result of rotating `value` left by `rotateAmount`.</returns>
  public static byte RotateLeft(byte value, int rotateAmount);

  /// <summary>Rotates a value right by a given amount.</summary>
  /// <param name="value">The value that is rotated right by `rotateAmount`.</param>
  /// <param name="rotateAmount">The amount by which `value` is rotated right.</param>
  /// <returns>The result of rotating `value` right by `rotateAmount`.</returns>
  public static byte RotateRight(byte value, int rotateAmount);

  /// <summary>Computes the sign of a value.</summary>
  /// <param name="value">The value whose sign is to be computed.</param>
  /// <returns>A positive value if `value` is positive, `System.Numerics.INumberBase.Zero` if `value` is zero, and a negative value if `value` is negative.</returns>
  public static int Sign(byte value);

  /// <summary>Converts the value of the current `System.Byte` object to its equivalent string representation.</summary>
  /// <returns>The string representation of the value of this object, which consists of a sequence of digits that range from 0 to 9 with no leading zeroes.</returns>
  public string ToString();

  /// <summary>Converts the numeric value of the current `System.Byte` object to its equivalent string representation using the specified culture-specific formatting information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the value of this object in the format specified by the `provider` parameter.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the value of the current `System.Byte` object to its equivalent string representation using the specified format.</summary>
  /// <param name="format">A numeric format string.</param>
  /// <exception cref="T:System.FormatException">`format` includes an unsupported specifier. Supported format specifiers are listed in the Remarks section.</exception>
  /// <returns>The string representation of the current `System.Byte` object, formatted as specified by the `format` parameter.</returns>
  public string ToString(string format);

  /// <summary>Converts the value of the current `System.Byte` object to its equivalent string representation using the specified format and culture-specific formatting information.</summary>
  /// <param name="format">A standard or custom numeric format string.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">`format` includes an unsupported specifier. Supported format specifiers are listed in the Remarks section.</exception>
  /// <returns>The string representation of the current `System.Byte` object, formatted as specified by the `format` and `provider` parameters.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Computes the number of trailing zeros in a value.</summary>
  /// <param name="value">The value whose trailing zeroes are to be counted.</param>
  /// <returns>The number of trailing zeros in `value`.</returns>
  public static byte TrailingZeroCount(byte value);

  /// <summary>Tries to format the value of the current instance as UTF-8 into the provided span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <param name="format">A span containing the characters that represent a standard or custom format string that defines the acceptable format for `utf8Destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to format the value of the current 8-bit unsigned integer instance into the provided span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, the number of characters that were written in `destination`.</param>
  /// <param name="format">A span containing the charactes that represent a standard or custom format string that defines the acceptable format for `destination`.</param>
  /// <param name="provider">An optional object that supplies culture-specific formatting information for `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default, IFormatProvider provider = default);

  /// <summary>Tries to convert a UTF-8 character span containing the string representation of a number to its 8-bit unsigned integer equivalent.</summary>
  /// <param name="utf8Text">A span containing the UTF-8 characters representing the number to convert.</param>
  /// <param name="result">When this method returns, contains the 8-bit unsigned integer value equivalent to the number contained in `utf8Text` if the conversion succeeded, or zero if the conversion failed. This parameter is passed uninitialized; any value originally supplied in result will be overwritten.</param>
  /// <returns>`true` if `utf8Text` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out byte result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out byte result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out byte result);

  /// <summary>Tries to convert the span representation of a number to its `System.Byte` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A span containing the characters representing the number to convert.</param>
  /// <param name="result">When this method returns, contains the `System.Byte` value equivalent to the number contained in `s` if the conversion succeeded, or zero if the conversion failed. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, out byte result);

  /// <summary>Converts the span representation of a number in a specified style and culture-specific format to its `System.Byte` equivalent. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">A span containing the characters representing the number to convert. The span is interpreted using the `System.Globalization.NumberStyles.Integer` style.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`. If `provider` is `null`, the thread current culture is used.</param>
  /// <param name="result">When this method returns, contains the 8-bit unsigned integer value equivalent to the number contained in `s` if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty`, is not of the correct format, or represents a number less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out byte result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out byte result);

  /// <summary>Tries to convert the string representation of a number to its `System.Byte` equivalent, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="s">A string that contains a number to convert.</param>
  /// <param name="result">When this method returns, contains the `System.Byte` value equivalent to the number contained in `s` if the conversion succeeded, or zero if the conversion failed. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out byte result);

  /// <summary>Converts the string representation of a number in a specified style and culture-specific format to its `System.Byte` equivalent. A return value indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">A string containing a number to convert. The string is interpreted using the style specified by `style`.</param>
  /// <param name="style">A bitwise combination of enumeration values that indicates the style elements that can be present in `s`. A typical value to specify is `System.Globalization.NumberStyles.Integer`.</param>
  /// <param name="provider">An object that supplies culture-specific formatting information about `s`. If `provider` is `null`, the thread current culture is used.</param>
  /// <param name="result">When this method returns, contains the 8-bit unsigned integer value equivalent to the number contained in `s` if the conversion succeeded, or zero if the conversion failed. The conversion fails if the `s` parameter is `null` or `System.String.Empty`, is not of the correct format, or represents a number less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`. This parameter is passed uninitialized; any value originally supplied in `result` will be overwritten.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a `System.Globalization.NumberStyles` value. -or- `style` is not a combination of `System.Globalization.NumberStyles.AllowHexSpecifier` and `System.Globalization.NumberStyles.HexNumber` values.</exception>
  /// <returns>`true` if `s` was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out byte result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out byte result);

  /// <summary>Call `Byte.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out byte result, out int charsConsumed);

  /// <summary>Call `Byte.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out byte result, out int bytesConsumed);

  /// <summary>Call `Byte.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out byte result, out int charsConsumed);
}
