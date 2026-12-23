using System.Globalization;

/// <summary>Defines text properties and behaviors, such as casing, that are specific to a writing system.</summary>
public class TextInfo {

  /// <summary>Gets the American National Standards Institute (ANSI) code page used by the writing system represented by the current `System.Globalization.TextInfo`.</summary>
  /// <returns>The ANSI code page used by the writing system represented by the current `System.Globalization.TextInfo`.</returns>
  public int ANSICodePage { get; }

  /// <summary>Gets the name of the culture associated with the current `System.Globalization.TextInfo` object.</summary>
  /// <returns>The name of a culture.</returns>
  public string CultureName { get; }

  /// <summary>Gets the Extended Binary Coded Decimal Interchange Code (EBCDIC) code page used by the writing system represented by the current `System.Globalization.TextInfo`.</summary>
  /// <returns>The EBCDIC code page used by the writing system represented by the current `System.Globalization.TextInfo`.</returns>
  public int EBCDICCodePage { get; }

  /// <summary>Gets a value indicating whether the current `System.Globalization.TextInfo` object is read-only.</summary>
  /// <returns>`true` if the current `System.Globalization.TextInfo` object is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether the current `System.Globalization.TextInfo` object represents a writing system where text flows from right to left.</summary>
  /// <returns>`true` if text flows from right to left; otherwise, `false`.</returns>
  public bool IsRightToLeft { get; }

  /// <summary>Gets the culture identifier for the culture associated with the current `System.Globalization.TextInfo` object.</summary>
  /// <returns>A number that identifies the culture from which the current `System.Globalization.TextInfo` object was created.</returns>
  public int LCID { get; }

  /// <summary>Gets or sets the string that separates items in a list.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value in a set operation is null.</exception>
  /// <exception cref="T:System.InvalidOperationException">In a set operation, the current `System.Globalization.TextInfo` object is read-only.</exception>
  /// <returns>The string that separates items in a list.</returns>
  public string ListSeparator { get; set; }

  /// <summary>Gets the Macintosh code page used by the writing system represented by the current `System.Globalization.TextInfo`.</summary>
  /// <returns>The Macintosh code page used by the writing system represented by the current `System.Globalization.TextInfo`.</returns>
  public int MacCodePage { get; }

  /// <summary>Gets the original equipment manufacturer (OEM) code page used by the writing system represented by the current `System.Globalization.TextInfo`.</summary>
  /// <returns>The OEM code page used by the writing system represented by the current `System.Globalization.TextInfo`.</returns>
  public int OEMCodePage { get; }

  /// <summary>Creates a new object that is a copy of the current `System.Globalization.TextInfo` object.</summary>
  /// <returns>A new instance of `System.Object` that is the memberwise clone of the current `System.Globalization.TextInfo` object.</returns>
  public object Clone();

  /// <summary>Determines whether the specified object represents the same writing system as the current `System.Globalization.TextInfo` object.</summary>
  /// <param name="obj">The object to compare with the current `System.Globalization.TextInfo`.</param>
  /// <returns>`true` if `obj` represents the same writing system as the current `System.Globalization.TextInfo`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for the current `System.Globalization.TextInfo`, suitable for hashing algorithms and data structures, such as a hash table.</summary>
  /// <returns>A hash code for the current `System.Globalization.TextInfo`.</returns>
  public int GetHashCode();

  /// <summary>Returns a read-only version of the specified `System.Globalization.TextInfo` object.</summary>
  /// <param name="textInfo">A `System.Globalization.TextInfo` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`textInfo` is null.</exception>
  /// <returns>The `System.Globalization.TextInfo` object specified by the `textInfo` parameter, if `textInfo` is read-only. -or- A read-only memberwise clone of the `System.Globalization.TextInfo` object specified by `textInfo`, if `textInfo` is not read-only.</returns>
  public static TextInfo ReadOnly(TextInfo textInfo);

  /// <summary>Converts the specified character to lowercase.</summary>
  /// <param name="c">The character to convert to lowercase.</param>
  /// <returns>The specified character converted to lowercase.</returns>
  public char ToLower(char c);

  /// <summary>Converts the specified string to lowercase.</summary>
  /// <param name="str">The string to convert to lowercase.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is null.</exception>
  /// <returns>The specified string converted to lowercase.</returns>
  public string ToLower(string str);

  /// <summary>Returns a string that represents the current `System.Globalization.TextInfo`.</summary>
  /// <returns>A string that represents the current `System.Globalization.TextInfo`.</returns>
  public string ToString();

  /// <summary>Converts the specified string to title case (except for words that are entirely in uppercase, which are considered to be acronyms).</summary>
  /// <param name="str">The string to convert to title case.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <returns>The specified string converted to title case.</returns>
  public string ToTitleCase(string str);

  /// <summary>Converts the specified character to uppercase.</summary>
  /// <param name="c">The character to convert to uppercase.</param>
  /// <returns>The specified character converted to uppercase.</returns>
  public char ToUpper(char c);

  /// <summary>Converts the specified string to uppercase.</summary>
  /// <param name="str">The string to convert to uppercase.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is null.</exception>
  /// <returns>The specified string converted to uppercase.</returns>
  public string ToUpper(string str);

  /// <summary>Call `ToLower(value)` to obtain a `Rune` value.</summary>
  public Rune ToLower(Rune value);

  /// <summary>Call `ToUpper(value)` to obtain a `Rune` value.</summary>
  public Rune ToUpper(Rune value);
}
