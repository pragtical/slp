/// <summary>Represents a character as a UTF-16 code unit.</summary>
public struct Char {

  /// <summary>Represents the largest possible value of a `System.Char`. This field is constant.</summary>
  public const char MaxValue;

  /// <summary>Represents the smallest possible value of a `System.Char`. This field is constant.</summary>
  public const char MinValue;

  /// <summary>Compares this instance to a specified `System.Char` object and indicates whether this instance precedes, follows, or appears in the same position in the sort order as the specified `System.Char` object.</summary>
  /// <param name="value">A `System.Char` object to compare.</param>
  /// <returns>A signed number indicating the position of this instance in the sort order in relation to the `value` parameter. ``` Return Value`` Description```` Less than zero`` This instance precedes `value`.```` Zero`` This instance has the same position in the sort order as `value`.```` Greater than zero`` This instance follows `value`.```</returns>
  public int CompareTo(char value);

  /// <summary>Compares this instance to a specified object and indicates whether this instance precedes, follows, or appears in the same position in the sort order as the specified `System.Object`.</summary>
  /// <param name="value">An object to compare this instance to, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`value` is not a `System.Char` object.</exception>
  /// <returns>A signed number indicating the position of this instance in the sort order in relation to the `value` parameter. ``` Return Value`` Description```` Less than zero`` This instance precedes `value`.```` Zero`` This instance has the same position in the sort order as `value`.```` Greater than zero`` This instance follows `value`. -or- `value` is `null`.```</returns>
  public int CompareTo(object value);

  /// <summary>Converts the specified Unicode code point into a UTF-16 encoded string.</summary>
  /// <param name="utf32">A 21-bit Unicode code point.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`utf32` is not a valid 21-bit Unicode code point ranging from U+0 through U+10FFFF, excluding the surrogate pair range from U+D800 through U+DFFF.</exception>
  /// <returns>A string consisting of one `System.Char` object or a surrogate pair of `System.Char` objects equivalent to the code point specified by the `utf32` parameter.</returns>
  public static string ConvertFromUtf32(int utf32);

  /// <summary>Converts the value of a UTF-16 encoded surrogate pair into a Unicode code point.</summary>
  /// <param name="highSurrogate">A high surrogate code unit (that is, a code unit ranging from U+D800 through U+DBFF).</param>
  /// <param name="lowSurrogate">A low surrogate code unit (that is, a code unit ranging from U+DC00 through U+DFFF).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`highSurrogate` is not in the range U+D800 through U+DBFF, or `lowSurrogate` is not in the range U+DC00 through U+DFFF.</exception>
  /// <returns>The 21-bit Unicode code point represented by the `highSurrogate` and `lowSurrogate` parameters.</returns>
  public static int ConvertToUtf32(char highSurrogate, char lowSurrogate);

  /// <summary>Converts the value of a UTF-16 encoded character or surrogate pair at a specified position in a string into a Unicode code point.</summary>
  /// <param name="s">A string that contains a character or surrogate pair.</param>
  /// <param name="index">The index position of the character or surrogate pair in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a position within `s`.</exception>
  /// <exception cref="T:System.ArgumentException">The specified index position contains a surrogate pair, and either the first character in the pair is not a valid high surrogate or the second character in the pair is not a valid low surrogate.</exception>
  /// <returns>The 21-bit Unicode code point represented by the character or surrogate pair at the position in the `s` parameter specified by the `index` parameter.</returns>
  public static int ConvertToUtf32(string s, int index);

  /// <summary>Returns a value that indicates whether this instance is equal to the specified `System.Char` object.</summary>
  /// <param name="obj">An object to compare to this instance.</param>
  /// <returns>`true` if the `obj` parameter equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(char obj);

  /// <summary>Call `Equals(other, comparisonType)` to obtain a `bool` value.</summary>
  public bool Equals(char other, StringComparison comparisonType);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance or `null`.</param>
  /// <returns>`true` if `obj` is an instance of `System.Char` and equals the value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Converts the specified numeric Unicode character to a double-precision floating point number.</summary>
  /// <param name="c">The Unicode character to convert.</param>
  /// <returns>The numeric value of `c` if that character represents a number; otherwise, -1.0.</returns>
  public static double GetNumericValue(char c);

  /// <summary>Converts the numeric Unicode character at the specified position in a specified string to a double-precision floating point number.</summary>
  /// <param name="s">A `System.String`.</param>
  /// <param name="index">The character position in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>The numeric value of the character at position `index` in `s` if that character represents a number; otherwise, -1.</returns>
  public static double GetNumericValue(string s, int index);

  /// <summary>Returns the `System.TypeCode` for value type `System.Char`.</summary>
  /// <returns>The enumerated constant, `System.TypeCode.Char`.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Categorizes a specified Unicode character into a group identified by one of the `System.Globalization.UnicodeCategory` values.</summary>
  /// <param name="c">The Unicode character to categorize.</param>
  /// <returns>A `System.Globalization.UnicodeCategory` value that identifies the group that contains `c`.</returns>
  public static UnicodeCategory GetUnicodeCategory(char c);

  /// <summary>Categorizes the character at the specified position in a specified string into a group identified by one of the `System.Globalization.UnicodeCategory` values.</summary>
  /// <param name="s">A `System.String`.</param>
  /// <param name="index">The character position in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>A `System.Globalization.UnicodeCategory` enumerated constant that identifies the group that contains the character at position `index` in `s`.</returns>
  public static UnicodeCategory GetUnicodeCategory(string s, int index);

  /// <summary>Returns `true` if `c` is an ASCII character ([ U+0000..U+007F ]).</summary>
  /// <param name="c">The character to analyze.</param>
  /// <returns>`true` if `c` is an ASCII character; `false` otherwise.</returns>
  public static bool IsAscii(char c);

  /// <summary>Indicates whether a character is categorized as an ASCII digit.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <returns>`true` if `c` is an ASCII digit; otherwise, `false`.</returns>
  public static bool IsAsciiDigit(char c);

  /// <summary>Indicates whether a character is categorized as an ASCII hexademical digit.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <returns>`true` if `c` is a hexademical digit; otherwise, `false`.</returns>
  public static bool IsAsciiHexDigit(char c);

  /// <summary>Indicates whether a character is categorized as an ASCII lower-case hexademical digit.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <returns>`true` if `c` is a lower-case hexademical digit; otherwise, `false`.</returns>
  public static bool IsAsciiHexDigitLower(char c);

  /// <summary>Indicates whether a character is categorized as an ASCII upper-case hexademical digit.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <returns>`true` if `c` is a hexademical digit; otherwise, `false`.</returns>
  public static bool IsAsciiHexDigitUpper(char c);

  /// <summary>Indicates whether a character is categorized as an ASCII letter.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <returns>`true` if `c` is an ASCII letter; otherwise, `false`.</returns>
  public static bool IsAsciiLetter(char c);

  /// <summary>Indicates whether a character is categorized as a lowercase ASCII letter.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <returns>`true` if `c` is a lowercase ASCII letter; otherwise, `false`.</returns>
  public static bool IsAsciiLetterLower(char c);

  /// <summary>Indicates whether a character is categorized as an ASCII letter or digit.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <returns>`true` if `c` is an ASCII letter or digit; otherwise, `false`.</returns>
  public static bool IsAsciiLetterOrDigit(char c);

  /// <summary>Indicates whether a character is categorized as an uppercase ASCII letter.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <returns>`true` if `c` is an uppercase ASCII letter; otherwise, `false`.</returns>
  public static bool IsAsciiLetterUpper(char c);

  /// <summary>Indicates whether a character is within the specified inclusive range.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <param name="minInclusive">The lower bound, inclusive.</param>
  /// <param name="maxInclusive">The upper bound, inclusive.</param>
  /// <returns>`true` if `c` is within the specified range; otherwise, `false`.</returns>
  public static bool IsBetween(char c, char minInclusive, char maxInclusive);

  /// <summary>Indicates whether the specified Unicode character is categorized as a control character.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is a control character; otherwise, `false`.</returns>
  public static bool IsControl(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as a control character.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a control character; otherwise, `false`.</returns>
  public static bool IsControl(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as a decimal digit.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is a decimal digit; otherwise, `false`.</returns>
  public static bool IsDigit(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as a decimal digit.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a decimal digit; otherwise, `false`.</returns>
  public static bool IsDigit(string s, int index);

  /// <summary>Indicates whether the specified `System.Char` object is a high surrogate.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if the numeric value of the `c` parameter ranges from U+D800 through U+DBFF; otherwise, `false`.</returns>
  public static bool IsHighSurrogate(char c);

  /// <summary>Indicates whether the `System.Char` object at the specified position in a string is a high surrogate.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a position within `s`.</exception>
  /// <returns>`true` if the numeric value of the specified character in the `s` parameter ranges from U+D800 through U+DBFF; otherwise, `false`.</returns>
  public static bool IsHighSurrogate(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as a Unicode letter.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is a letter; otherwise, `false`.</returns>
  public static bool IsLetter(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as a Unicode letter.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a letter; otherwise, `false`.</returns>
  public static bool IsLetter(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as a letter or a decimal digit.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is a letter or a decimal digit; otherwise, `false`.</returns>
  public static bool IsLetterOrDigit(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as a letter or a decimal digit.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a letter or a decimal digit; otherwise, `false`.</returns>
  public static bool IsLetterOrDigit(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as a lowercase letter.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is a lowercase letter; otherwise, `false`.</returns>
  public static bool IsLower(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as a lowercase letter.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a lowercase letter; otherwise, `false`.</returns>
  public static bool IsLower(string s, int index);

  /// <summary>Indicates whether the specified `System.Char` object is a low surrogate.</summary>
  /// <param name="c">The character to evaluate.</param>
  /// <returns>`true` if the numeric value of the `c` parameter ranges from U+DC00 through U+DFFF; otherwise, `false`.</returns>
  public static bool IsLowSurrogate(char c);

  /// <summary>Indicates whether the `System.Char` object at the specified position in a string is a low surrogate.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a position within `s`.</exception>
  /// <returns>`true` if the numeric value of the specified character in the `s` parameter ranges from U+DC00 through U+DFFF; otherwise, `false`.</returns>
  public static bool IsLowSurrogate(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as a number.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is a number; otherwise, `false`.</returns>
  public static bool IsNumber(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as a number.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a number; otherwise, `false`.</returns>
  public static bool IsNumber(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as a punctuation mark.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is a punctuation mark; otherwise, `false`.</returns>
  public static bool IsPunctuation(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as a punctuation mark.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a punctuation mark; otherwise, `false`.</returns>
  public static bool IsPunctuation(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as a separator character.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is a separator character; otherwise, `false`.</returns>
  public static bool IsSeparator(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as a separator character.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a separator character; otherwise, `false`.</returns>
  public static bool IsSeparator(string s, int index);

  /// <summary>Indicates whether the specified character has a surrogate code unit.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is either a high surrogate or a low surrogate; otherwise, `false`.</returns>
  public static bool IsSurrogate(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string has a surrogate code unit.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a either a high surrogate or a low surrogate; otherwise, `false`.</returns>
  public static bool IsSurrogate(string s, int index);

  /// <summary>Indicates whether the two specified `System.Char` objects form a surrogate pair.</summary>
  /// <param name="highSurrogate">The character to evaluate as the high surrogate of a surrogate pair.</param>
  /// <param name="lowSurrogate">The character to evaluate as the low surrogate of a surrogate pair.</param>
  /// <returns>`true` if the numeric value of the `highSurrogate` parameter ranges from U+D800 through U+DBFF, and the numeric value of the `lowSurrogate` parameter ranges from U+DC00 through U+DFFF; otherwise, `false`.</returns>
  public static bool IsSurrogatePair(char highSurrogate, char lowSurrogate);

  /// <summary>Indicates whether two adjacent `System.Char` objects at a specified position in a string form a surrogate pair.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The starting position of the pair of characters to evaluate within `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a position within `s`.</exception>
  /// <returns>`true` if the `s` parameter includes adjacent characters at positions `index` and `index` + 1, and the numeric value of the character at position `index` ranges from U+D800 through U+DBFF, and the numeric value of the character at position `index`+1 ranges from U+DC00 through U+DFFF; otherwise, `false`.</returns>
  public static bool IsSurrogatePair(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as a symbol character.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is a symbol character; otherwise, `false`.</returns>
  public static bool IsSymbol(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as a symbol character.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is a symbol character; otherwise, `false`.</returns>
  public static bool IsSymbol(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as an uppercase letter.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is an uppercase letter; otherwise, `false`.</returns>
  public static bool IsUpper(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as an uppercase letter.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is an uppercase letter; otherwise, `false`.</returns>
  public static bool IsUpper(string s, int index);

  /// <summary>Indicates whether the specified Unicode character is categorized as white space.</summary>
  /// <param name="c">The Unicode character to evaluate.</param>
  /// <returns>`true` if `c` is white space; otherwise, `false`.</returns>
  public static bool IsWhiteSpace(char c);

  /// <summary>Indicates whether the character at the specified position in a specified string is categorized as white space.</summary>
  /// <param name="s">A string.</param>
  /// <param name="index">The position of the character to evaluate in `s`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero or greater than the last position in `s`.</exception>
  /// <returns>`true` if the character at position `index` in `s` is white space; otherwise, `false`.</returns>
  public static bool IsWhiteSpace(string s, int index);

  /// <summary>Converts the value of the specified string to its equivalent Unicode character.</summary>
  /// <param name="s">A string that contains a single character, or `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The length of `s` is not 1.</exception>
  /// <returns>A Unicode character equivalent to the sole character in `s`.</returns>
  public static char Parse(string s);

  /// <summary>Converts the value of a Unicode character to its lowercase equivalent.</summary>
  /// <param name="c">The Unicode character to convert.</param>
  /// <returns>The lowercase equivalent of `c`, or the unchanged value of `c`, if `c` is already lowercase or not alphabetic.</returns>
  public static char ToLower(char c);

  /// <summary>Converts the value of a specified Unicode character to its lowercase equivalent using specified culture-specific formatting information.</summary>
  /// <param name="c">The Unicode character to convert.</param>
  /// <param name="culture">An object that supplies culture-specific casing rules.</param>
  /// <exception cref="T:System.ArgumentNullException">`culture` is `null`.</exception>
  /// <returns>The lowercase equivalent of `c`, modified according to `culture`, or the unchanged value of `c`, if `c` is already lowercase or not alphabetic.</returns>
  public static char ToLower(char c, CultureInfo culture);

  /// <summary>Converts the value of a Unicode character to its lowercase equivalent using the casing rules of the invariant culture.</summary>
  /// <param name="c">The Unicode character to convert.</param>
  /// <returns>The lowercase equivalent of the `c` parameter, or the unchanged value of `c`, if `c` is already lowercase or not alphabetic.</returns>
  public static char ToLowerInvariant(char c);

  /// <summary>Call `Char.ToLowerOrdinal(c)` to obtain a `char` value.</summary>
  public static char ToLowerOrdinal(char c);

  /// <summary>Converts the value of this instance to its equivalent string representation.</summary>
  /// <returns>The string representation of the value of this instance.</returns>
  public string ToString();

  /// <summary>Converts the specified Unicode character to its equivalent string representation.</summary>
  /// <param name="c">The Unicode character to convert.</param>
  /// <returns>The string representation of the value of `c`.</returns>
  public static string ToString(char c);

  /// <summary>Converts the value of this instance to its equivalent string representation using the specified culture-specific format information.</summary>
  /// <param name="provider">(Reserved) An object that supplies culture-specific formatting information.</param>
  /// <returns>The string representation of the value of this instance as specified by `provider`.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Converts the value of a Unicode character to its uppercase equivalent.</summary>
  /// <param name="c">The Unicode character to convert.</param>
  /// <returns>The uppercase equivalent of `c`, or the unchanged value of `c` if `c` is already uppercase, has no uppercase equivalent, or is not alphabetic.</returns>
  public static char ToUpper(char c);

  /// <summary>Converts the value of a specified Unicode character to its uppercase equivalent using specified culture-specific formatting information.</summary>
  /// <param name="c">The Unicode character to convert.</param>
  /// <param name="culture">An object that supplies culture-specific casing rules.</param>
  /// <exception cref="T:System.ArgumentNullException">`culture` is `null`.</exception>
  /// <returns>The uppercase equivalent of `c`, modified according to `culture`, or the unchanged value of `c` if `c` is already uppercase, has no uppercase equivalent, or is not alphabetic.</returns>
  public static char ToUpper(char c, CultureInfo culture);

  /// <summary>Converts the value of a Unicode character to its uppercase equivalent using the casing rules of the invariant culture.</summary>
  /// <param name="c">The Unicode character to convert.</param>
  /// <returns>The uppercase equivalent of the `c` parameter, or the unchanged value of `c`, if `c` is already uppercase or not alphabetic.</returns>
  public static char ToUpperInvariant(char c);

  /// <summary>Call `Char.ToUpperOrdinal(c)` to obtain a `char` value.</summary>
  public static char ToUpperOrdinal(char c);

  /// <summary>Converts the value of the specified string to its equivalent Unicode character. A return code indicates whether the conversion succeeded or failed.</summary>
  /// <param name="s">A string that contains a single character, or `null`.</param>
  /// <param name="result">When this method returns, contains a Unicode character equivalent to the sole character in `s`, if the conversion succeeded, or an undefined value if the conversion failed. The conversion fails if the `s` parameter is `null` or the length of `s` is not 1. This parameter is passed uninitialized.</param>
  /// <returns>`true` if the `s` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string s, out char result);
}
