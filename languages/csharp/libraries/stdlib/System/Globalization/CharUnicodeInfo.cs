using System.Globalization;

/// <summary>Retrieves information about a Unicode character. This class cannot be inherited.</summary>
public class CharUnicodeInfo {

  /// <summary>Gets the decimal digit value of the specified numeric character.</summary>
  /// <param name="ch">The Unicode character for which to get the decimal digit value.</param>
  /// <returns>The decimal digit value of the specified numeric character. -or- -1, if the specified character is not a decimal digit.</returns>
  public static int GetDecimalDigitValue(char ch);

  /// <summary>Gets the decimal digit value of the numeric character at the specified index of the specified string.</summary>
  /// <param name="s">The `System.String` containing the Unicode character for which to get the decimal digit value.</param>
  /// <param name="index">The index of the Unicode character for which to get the decimal digit value.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes in `s`.</exception>
  /// <returns>The decimal digit value of the numeric character at the specified index of the specified string. -or- -1, if the character at the specified index of the specified string is not a decimal digit.</returns>
  public static int GetDecimalDigitValue(string s, int index);

  /// <summary>Gets the digit value of the specified numeric character.</summary>
  /// <param name="ch">The Unicode character for which to get the digit value.</param>
  /// <returns>The digit value of the specified numeric character. -or- -1, if the specified character is not a digit.</returns>
  public static int GetDigitValue(char ch);

  /// <summary>Gets the digit value of the numeric character at the specified index of the specified string.</summary>
  /// <param name="s">The `System.String` containing the Unicode character for which to get the digit value.</param>
  /// <param name="index">The index of the Unicode character for which to get the digit value.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes in `s`.</exception>
  /// <returns>The digit value of the numeric character at the specified index of the specified string. -or- -1, if the character at the specified index of the specified string is not a digit.</returns>
  public static int GetDigitValue(string s, int index);

  /// <summary>Gets the numeric value associated with the specified character.</summary>
  /// <param name="ch">The Unicode character for which to get the numeric value.</param>
  /// <returns>The numeric value associated with the specified character. -or- -1, if the specified character is not a numeric character.</returns>
  public static double GetNumericValue(char ch);

  /// <summary>Gets the numeric value associated with the character at the specified index of the specified string.</summary>
  /// <param name="s">The `System.String` containing the Unicode character for which to get the numeric value.</param>
  /// <param name="index">The index of the Unicode character for which to get the numeric value.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes in `s`.</exception>
  /// <returns>The numeric value associated with the character at the specified index of the specified string. -or- -1, if the character at the specified index of the specified string is not a numeric character.</returns>
  public static double GetNumericValue(string s, int index);

  /// <summary>Gets the Unicode category of the specified character.</summary>
  /// <param name="ch">The Unicode character for which to get the Unicode category.</param>
  /// <returns>A `System.Globalization.UnicodeCategory` value indicating the category of the specified character.</returns>
  public static UnicodeCategory GetUnicodeCategory(char ch);

  /// <summary>Gets the Unicode category of the specified character.</summary>
  /// <param name="codePoint">A number representing the 32-bit code point value of the Unicode character.</param>
  /// <returns>A `System.Globalization.UnicodeCategory` value indicating the category of the specified character.</returns>
  public static UnicodeCategory GetUnicodeCategory(int codePoint);

  /// <summary>Gets the Unicode category of the character at the specified index of the specified string.</summary>
  /// <param name="s">The `System.String` containing the Unicode character for which to get the Unicode category.</param>
  /// <param name="index">The index of the Unicode character for which to get the Unicode category.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes in `s`.</exception>
  /// <returns>A `System.Globalization.UnicodeCategory` value indicating the category of the character at the specified index of the specified string.</returns>
  public static UnicodeCategory GetUnicodeCategory(string s, int index);
}
