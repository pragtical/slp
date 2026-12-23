using System.Globalization;

/// <summary>Supports the use of non-ASCII characters for Internet domain names. This class cannot be inherited.</summary>
public class IdnMapping {

  /// <summary>Gets or sets a value that indicates whether unassigned Unicode code points are used in operations performed by members of the current `System.Globalization.IdnMapping` object.</summary>
  /// <returns>`true` if unassigned code points are used in operations; otherwise, `false`.</returns>
  public bool AllowUnassigned { get; set; }

  /// <summary>Gets or sets a value that indicates whether standard or relaxed naming conventions are used in operations performed by members of the current `System.Globalization.IdnMapping` object.</summary>
  /// <returns>`true` if standard naming conventions are used in operations; otherwise, `false`.</returns>
  public bool UseStd3AsciiRules { get; set; }

  /// <summary>Initializes a new instance of the `System.Globalization.IdnMapping` class.</summary>
  public IdnMapping();

  /// <summary>Indicates whether a specified object and the current `System.Globalization.IdnMapping` object are equal.</summary>
  /// <param name="obj">The object to compare to the current object.</param>
  /// <returns>`true` if the object specified by the `obj` parameter is derived from `System.Globalization.IdnMapping` and its `System.Globalization.IdnMapping.AllowUnassigned` and `System.Globalization.IdnMapping.UseStd3AsciiRules` properties are equal; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Encodes a string of domain name labels that consist of Unicode characters to a string of displayable Unicode characters in the US-ASCII character range. The string is formatted according to the IDNA standard.</summary>
  /// <param name="unicode">The string to convert, which consists of one or more domain name labels delimited with label separators.</param>
  /// <exception cref="T:System.ArgumentNullException">`unicode` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`unicode` is invalid based on the `System.Globalization.IdnMapping.AllowUnassigned` and `System.Globalization.IdnMapping.UseStd3AsciiRules` properties, and the IDNA standard.</exception>
  /// <returns>The equivalent of the string specified by the `unicode` parameter, consisting of displayable Unicode characters in the US-ASCII character range (U+0020 to U+007E) and formatted according to the IDNA standard.</returns>
  public string GetAscii(string unicode);

  /// <summary>Encodes a substring of domain name labels that include Unicode characters outside the US-ASCII character range. The substring is converted to a string of displayable Unicode characters in the US-ASCII character range and is formatted according to the IDNA standard.</summary>
  /// <param name="unicode">The string to convert, which consists of one or more domain name labels delimited with label separators.</param>
  /// <param name="index">A zero-based offset into `unicode` that specifies the start of the substring to convert. The conversion operation continues to the end of the `unicode` string.</param>
  /// <exception cref="T:System.ArgumentNullException">`unicode` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than the length of `unicode`.</exception>
  /// <exception cref="T:System.ArgumentException">`unicode` is invalid based on the `System.Globalization.IdnMapping.AllowUnassigned` and `System.Globalization.IdnMapping.UseStd3AsciiRules` properties, and the IDNA standard.</exception>
  /// <returns>The equivalent of the substring specified by the `unicode` and `index` parameters, consisting of displayable Unicode characters in the US-ASCII character range (U+0020 to U+007E) and formatted according to the IDNA standard.</returns>
  public string GetAscii(string unicode, int index);

  /// <summary>Encodes the specified number of characters in a substring of domain name labels that include Unicode characters outside the US-ASCII character range. The substring is converted to a string of displayable Unicode characters in the US-ASCII character range and is formatted according to the IDNA standard.</summary>
  /// <param name="unicode">The string to convert, which consists of one or more domain name labels delimited with label separators.</param>
  /// <param name="index">A zero-based offset into `unicode` that specifies the start of the substring.</param>
  /// <param name="count">The number of characters to convert in the substring that starts at the position specified by `index` in the `unicode` string.</param>
  /// <exception cref="T:System.ArgumentNullException">`unicode` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` is greater than the length of `unicode`. -or- `index` is greater than the length of `unicode` minus `count`.</exception>
  /// <exception cref="T:System.ArgumentException">`unicode` is invalid based on the `System.Globalization.IdnMapping.AllowUnassigned` and `System.Globalization.IdnMapping.UseStd3AsciiRules` properties, and the IDNA standard.</exception>
  /// <returns>The equivalent of the substring specified by the `unicode`, `index`, and `count` parameters, consisting of displayable Unicode characters in the US-ASCII character range (U+0020 to U+007E) and formatted according to the IDNA standard.</returns>
  public string GetAscii(string unicode, int index, int count);

  /// <summary>Returns a hash code for this `System.Globalization.IdnMapping` object.</summary>
  /// <returns>One of four 32-bit signed constants derived from the properties of an `System.Globalization.IdnMapping` object. The return value has no special meaning and is not suitable for use in a hash code algorithm.</returns>
  public int GetHashCode();

  /// <summary>Decodes a string of one or more domain name labels, encoded according to the IDNA standard, to a string of Unicode characters.</summary>
  /// <param name="ascii">The string to decode, which consists of one or more labels in the US-ASCII character range (U+0020 to U+007E) encoded according to the IDNA standard.</param>
  /// <exception cref="T:System.ArgumentNullException">`ascii` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`ascii` is invalid based on the `System.Globalization.IdnMapping.AllowUnassigned` and `System.Globalization.IdnMapping.UseStd3AsciiRules` properties, and the IDNA standard.</exception>
  /// <returns>The Unicode equivalent of the IDNA substring specified by the `ascii` parameter.</returns>
  public string GetUnicode(string ascii);

  /// <summary>Decodes a substring of one or more domain name labels, encoded according to the IDNA standard, to a string of Unicode characters.</summary>
  /// <param name="ascii">The string to decode, which consists of one or more labels in the US-ASCII character range (U+0020 to U+007E) encoded according to the IDNA standard.</param>
  /// <param name="index">A zero-based offset into `ascii` that specifies the start of the substring to decode. The decoding operation continues to the end of the `ascii` string.</param>
  /// <exception cref="T:System.ArgumentNullException">`ascii` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than the length of `ascii`.</exception>
  /// <exception cref="T:System.ArgumentException">`ascii` is invalid based on the `System.Globalization.IdnMapping.AllowUnassigned` and `System.Globalization.IdnMapping.UseStd3AsciiRules` properties, and the IDNA standard.</exception>
  /// <returns>The Unicode equivalent of the IDNA substring specified by the `ascii` and `index` parameters.</returns>
  public string GetUnicode(string ascii, int index);

  /// <summary>Decodes a substring of a specified length that contains one or more domain name labels, encoded according to the IDNA standard, to a string of Unicode characters.</summary>
  /// <param name="ascii">The string to decode, which consists of one or more labels in the US-ASCII character range (U+0020 to U+007E) encoded according to the IDNA standard.</param>
  /// <param name="index">A zero-based offset into `ascii` that specifies the start of the substring.</param>
  /// <param name="count">The number of characters to convert in the substring that starts at the position specified by `index` in the `ascii` string.</param>
  /// <exception cref="T:System.ArgumentNullException">`ascii` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than zero. -or- `index` is greater than the length of `ascii`. -or- `index` is greater than the length of `ascii` minus `count`.</exception>
  /// <exception cref="T:System.ArgumentException">`ascii` is invalid based on the `System.Globalization.IdnMapping.AllowUnassigned` and `System.Globalization.IdnMapping.UseStd3AsciiRules` properties, and the IDNA standard.</exception>
  /// <returns>The Unicode equivalent of the IDNA substring specified by the `ascii`, `index`, and `count` parameters.</returns>
  public string GetUnicode(string ascii, int index, int count);

  /// <summary>Call `TryGetAscii(unicode, destination, charsWritten)` to obtain a `bool` value.</summary>
  public bool TryGetAscii(ReadOnlySpan<char> unicode, Span<char> destination, out int charsWritten);

  /// <summary>Call `TryGetUnicode(ascii, destination, charsWritten)` to obtain a `bool` value.</summary>
  public bool TryGetUnicode(ReadOnlySpan<char> ascii, Span<char> destination, out int charsWritten);
}
