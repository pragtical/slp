using System.Numerics;

/// <summary>Defines the base of other number types.</summary>
public interface INumberBase<TSelf> {

  /// <summary>Gets the value `1` for the type.</summary>
  public static TSelf One { get; }

  /// <summary>Gets the radix, or base, for the type.</summary>
  public static int Radix { get; }

  /// <summary>Gets the value `0` for the type.</summary>
  public static TSelf Zero { get; }

  /// <summary>Computes the absolute of a value.</summary>
  /// <param name="value">The value for which to get its absolute.</param>
  /// <exception cref="T:System.OverflowException">The absolute of `value` is not representable by `TSelf`.</exception>
  /// <returns>The absolute of `value`.</returns>
  public static TSelf Abs(TSelf value);

  /// <summary>Creates an instance of the current type from a value, throwing an overflow exception for any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that's used to create the instance of `TSelf`.</param>
  /// <exception cref="T:System.NotSupportedException">`TOther` is not supported.</exception>
  /// <exception cref="T:System.OverflowException">`value` is not representable by `TSelf`.</exception>
  /// <returns>An instance of `TSelf` created from `value`.</returns>
  public static TSelf CreateChecked<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, saturating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that is used to create the instance of `TSelf`.</param>
  /// <exception cref="T:System.NotSupportedException">`TOther` is not supported.</exception>
  /// <returns>An instance of `TSelf` created from `value`, saturating if `value` falls outside the representable range of `TSelf`.</returns>
  public static TSelf CreateSaturating<TOther>(TOther value);

  /// <summary>Creates an instance of the current type from a value, truncating any values that fall outside the representable range of the current type.</summary>
  /// <param name="value">The value that is used to create the instance of `TSelf`.</param>
  /// <exception cref="T:System.NotSupportedException">`TOther` is not supported.</exception>
  /// <returns>An instance of `TSelf` created from `value`, truncating if `value` falls outside the representable range of `TSelf`.</returns>
  public static TSelf CreateTruncating<TOther>(TOther value);

  /// <summary>Determines if a value is in its canonical representation.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is in its canonical representation; otherwise, `false`.</returns>
  public static bool IsCanonical(TSelf value);

  /// <summary>Determines if a value represents a complex number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a complex number; otherwise, `false`.</returns>
  public static bool IsComplexNumber(TSelf value);

  /// <summary>Determines if a value represents an even integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an even integer; otherwise, `false`.</returns>
  public static bool IsEvenInteger(TSelf value);

  /// <summary>Determines if a value is finite.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is finite; otherwise, `false`.</returns>
  public static bool IsFinite(TSelf value);

  /// <summary>Determines if a value represents a pure imaginary number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a pure imaginary number; otherwise, `false`.</returns>
  public static bool IsImaginaryNumber(TSelf value);

  /// <summary>Determines if a value is infinite.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is infinite; otherwise, `false`.</returns>
  public static bool IsInfinity(TSelf value);

  /// <summary>Determines if a value represents an integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an integer; otherwise, `false`.</returns>
  public static bool IsInteger(TSelf value);

  /// <summary>Determines if a value is NaN.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is NaN; otherwise, `false`.</returns>
  public static bool IsNaN(TSelf value);

  /// <summary>Determines if a value represents a negative real number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` represents negative zero or a negative real number; otherwise, `false`.</returns>
  public static bool IsNegative(TSelf value);

  /// <summary>Determines if a value is negative infinity.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is negative infinity; otherwise, `false`.</returns>
  public static bool IsNegativeInfinity(TSelf value);

  /// <summary>Determines if a value is normal.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is normal; otherwise, `false`.</returns>
  public static bool IsNormal(TSelf value);

  /// <summary>Determines if a value represents an odd integral number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is an odd integer; otherwise, `false`.</returns>
  public static bool IsOddInteger(TSelf value);

  /// <summary>Determines if a value represents zero or a positive real number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` represents (positive) zero or a positive real number; otherwise, `false`.</returns>
  public static bool IsPositive(TSelf value);

  /// <summary>Determines if a value is positive infinity.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is positive infinity; otherwise, `false`.</returns>
  public static bool IsPositiveInfinity(TSelf value);

  /// <summary>Determines if a value represents a real number.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is a real number; otherwise, `false`.</returns>
  public static bool IsRealNumber(TSelf value);

  /// <summary>Determines if a value is subnormal.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is subnormal; otherwise, `false`.</returns>
  public static bool IsSubnormal(TSelf value);

  /// <summary>Determines if a value is zero.</summary>
  /// <param name="value">The value to be checked.</param>
  /// <returns>`true` if `value` is zero; otherwise, `false`.</returns>
  public static bool IsZero(TSelf value);

  /// <summary>Compares two values to compute which has the greater magnitude.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it has a greater magnitude than `y`; otherwise, `y`.</returns>
  public static TSelf MaxMagnitude(TSelf x, TSelf y);

  /// <summary>Compares two values to compute which has the greater magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it has a greater magnitude than `y`; otherwise, `y`.</returns>
  public static TSelf MaxMagnitudeNumber(TSelf x, TSelf y);

  /// <summary>Compares two values to compute which has the lesser magnitude.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it has a lesser magnitude than `y`; otherwise, `y`.</returns>
  public static TSelf MinMagnitude(TSelf x, TSelf y);

  /// <summary>Compares two values to compute which has the lesser magnitude and returning the other value if an input is `NaN`.</summary>
  /// <param name="x">The value to compare with `y`.</param>
  /// <param name="y">The value to compare with `x`.</param>
  /// <returns>`x` if it has a lesser magnitude than `y`; otherwise, `y`.</returns>
  public static TSelf MinMagnitudeNumber(TSelf x, TSelf y);

  /// <summary>Computes an estimate of (`left` * `right`) + `addend`.</summary>
  /// <param name="left">The value to be multiplied with `right`.</param>
  /// <param name="right">The value to be multiplied with `left`.</param>
  /// <param name="addend">The value to be added to the result of `left` multiplied by `right`.</param>
  /// <returns>An estimate of (`left` * `right`) + `addend`.</returns>
  public static TSelf MultiplyAddEstimate(TSelf left, TSelf right, TSelf addend);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a supported `System.Globalization.NumberStyles` value.</exception>
  /// <exception cref="T:System.FormatException">`utf8Text` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`utf8Text` is not representable by `TSelf`.</exception>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static TSelf Parse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `s`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a supported `System.Globalization.NumberStyles` value.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` is not representable by `TSelf`.</exception>
  /// <returns>The result of parsing `s`.</returns>
  public static TSelf Parse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider);

  /// <summary>Parses a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `s`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a supported `System.Globalization.NumberStyles` value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` is not representable by `TSelf`.</exception>
  /// <returns>The result of parsing `s`.</returns>
  public static TSelf Parse(string s, NumberStyles style, IFormatProvider provider);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `utf8Text`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a supported `System.Globalization.NumberStyles` value.</exception>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out TSelf result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `s`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">On return, contains the result of succesfully parsing `s` or an undefined value on failure.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a supported `System.Globalization.NumberStyles` value.</exception>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out TSelf result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="style">A bitwise combination of number styles that can be present in `s`.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">On return, contains the result of succesfully parsing `s` or an undefined value on failure.</param>
  /// <exception cref="T:System.ArgumentException">`style` is not a supported `System.Globalization.NumberStyles` value.</exception>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, NumberStyles style, IFormatProvider provider, out TSelf result);

  /// <summary>Call `INumberBase.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(string s, NumberStyles style, IFormatProvider provider, out TSelf result, out int charsConsumed);

  /// <summary>Call `INumberBase.TryParsePartial(utf8Text, style, provider, result, bytesConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<byte> utf8Text, NumberStyles style, IFormatProvider provider, out TSelf result, out int bytesConsumed);

  /// <summary>Call `INumberBase.TryParsePartial(s, style, provider, result, charsConsumed)` to obtain a `bool` value.</summary>
  public static bool TryParsePartial(ReadOnlySpan<char> s, NumberStyles style, IFormatProvider provider, out TSelf result, out int charsConsumed);
}
