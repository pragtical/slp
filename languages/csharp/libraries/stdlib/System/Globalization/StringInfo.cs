using System.Globalization;

/// <summary>Provides functionality to split a string into text elements and to iterate through those text elements.</summary>
public class StringInfo {

  /// <summary>Gets the number of text elements in the current `System.Globalization.StringInfo` object.</summary>
  /// <returns>The number of base characters, surrogate pairs, and combining character sequences in this `System.Globalization.StringInfo` object.</returns>
  public int LengthInTextElements { get; }

  /// <summary>Gets or sets the value of the current `System.Globalization.StringInfo` object.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value in a set operation is `null`.</exception>
  /// <returns>The string that is the value of the current `System.Globalization.StringInfo` object.</returns>
  public string String { get; set; }

  /// <summary>Initializes a new instance of the `System.Globalization.StringInfo` class.</summary>
  public StringInfo();

  /// <summary>Initializes a new instance of the `System.Globalization.StringInfo` class to a specified string.</summary>
  /// <param name="value">A string to initialize this `System.Globalization.StringInfo` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public StringInfo(string value);

  /// <summary>Indicates whether the current `System.Globalization.StringInfo` object is equal to a specified object.</summary>
  /// <param name="value">An object.</param>
  /// <returns>`true` if the `value` parameter is a `System.Globalization.StringInfo` object and its `System.Globalization.StringInfo.String` property equals the `System.Globalization.StringInfo.String` property of this `System.Globalization.StringInfo` object; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Calculates a hash code for the value of the current `System.Globalization.StringInfo` object.</summary>
  /// <returns>A 32-bit signed integer hash code based on the string value of this `System.Globalization.StringInfo` object.</returns>
  public int GetHashCode();

  /// <summary>Gets the first text element in a specified string.</summary>
  /// <param name="str">The string from which to get the text element.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <returns>A string containing the first text element in the specified string.</returns>
  public static string GetNextTextElement(string str);

  /// <summary>Gets the text element at the specified index of the specified string.</summary>
  /// <param name="str">The string from which to get the text element.</param>
  /// <param name="index">The zero-based index at which the text element starts.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for `str`.</exception>
  /// <returns>A string containing the text element at the specified index of the specified string.</returns>
  public static string GetNextTextElement(string str, int index);

  /// <summary>Returns the length of the first text element (extended grapheme cluster) that occurs in the input span.</summary>
  /// <param name="str">The input span to analyze.</param>
  /// <returns>The length (in chars) of the substring corresponding to the first text element within `str`, or 0 if `str` is empty.</returns>
  public static int GetNextTextElementLength(ReadOnlySpan<char> str);

  /// <summary>Returns the length of the first text element (extended grapheme cluster) that occurs in the input string.</summary>
  /// <param name="str">The input string to analyze.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <returns>The length (in chars) of the substring corresponding to the first text element within `str`, or 0 if `str` is empty.</returns>
  public static int GetNextTextElementLength(string str);

  /// <summary>Returns the length of the first text element (extended grapheme cluster) that occurs in the input string starting at the specified index.</summary>
  /// <param name="str">The input string to analyze.</param>
  /// <param name="index">The char offset in `str` at which to begin analysis.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is negative or beyond the end of `str`.</exception>
  /// <returns>The length (in chars) of the substring corresponding to the first text element within `str` starting at index `index`, or 0 if `index` corresponds to the end of `str`.</returns>
  public static int GetNextTextElementLength(string str, int index);

  /// <summary>Returns an enumerator that iterates through the text elements of the entire string.</summary>
  /// <param name="str">The string to iterate through.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <returns>A `System.Globalization.TextElementEnumerator` for the entire string.</returns>
  public static TextElementEnumerator GetTextElementEnumerator(string str);

  /// <summary>Returns an enumerator that iterates through the text elements of the string, starting at the specified index.</summary>
  /// <param name="str">The string to iterate through.</param>
  /// <param name="index">The zero-based index at which to start iterating.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for `str`.</exception>
  /// <returns>A `System.Globalization.TextElementEnumerator` for the string starting at `index`.</returns>
  public static TextElementEnumerator GetTextElementEnumerator(string str, int index);

  /// <summary>Returns the indexes of each base character, high surrogate, or control character within the specified string.</summary>
  /// <param name="str">The string to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <returns>An array of integers that contains the zero-based indexes of each base character, high surrogate, or control character within the specified string.</returns>
  public static int[] ParseCombiningCharacters(string str);

  /// <summary>Retrieves a substring of text elements from the current `System.Globalization.StringInfo` object starting from a specified text element and continuing through the last text element.</summary>
  /// <param name="startingTextElement">The zero-based index of a text element in this `System.Globalization.StringInfo` object.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startingTextElement` is less than zero. -or- The string that is the value of the current `System.Globalization.StringInfo` object is the empty string ("").</exception>
  /// <returns>A substring of text elements in this `System.Globalization.StringInfo` object, starting from the text element index specified by the `startingTextElement` parameter and continuing through the last text element in this object.</returns>
  public string SubstringByTextElements(int startingTextElement);

  /// <summary>Retrieves a substring of text elements from the current `System.Globalization.StringInfo` object starting from a specified text element and continuing through the specified number of text elements.</summary>
  /// <param name="startingTextElement">The zero-based index of a text element in this `System.Globalization.StringInfo` object.</param>
  /// <param name="lengthInTextElements">The number of text elements to retrieve.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startingTextElement` is less than zero. -or- `startingTextElement` is greater than or equal to the length of the string that is the value of the current `System.Globalization.StringInfo` object. -or- `lengthInTextElements` is less than zero. -or- The string that is the value of the current `System.Globalization.StringInfo` object is the empty string (""). -or- `startingTextElement` + `lengthInTextElements` specify an index that is greater than the number of text elements in this `System.Globalization.StringInfo` object.</exception>
  /// <returns>A substring of text elements in this `System.Globalization.StringInfo` object. The substring consists of the number of text elements specified by the `lengthInTextElements` parameter and starts from the text element index specified by the `startingTextElement` parameter.</returns>
  public string SubstringByTextElements(int startingTextElement, int lengthInTextElements);
}
