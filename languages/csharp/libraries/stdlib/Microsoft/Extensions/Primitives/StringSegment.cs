using Microsoft.Extensions.Primitives;

/// <summary>An optimized representation of a substring.</summary>
public struct StringSegment {

  /// <summary>A `Microsoft.Extensions.Primitives.StringSegment` for `System.String.Empty`.</summary>
  public static StringSegment Empty;

  /// <summary>Gets the `System.String` buffer for this `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  public string Buffer { get; }

  /// <summary>Gets whether this `Microsoft.Extensions.Primitives.StringSegment` contains a valid value.</summary>
  public bool HasValue { get; }

  /// <summary>Gets the `System.Char` at a specified position in the current `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  /// <param name="index">The offset into the `Microsoft.Extensions.Primitives.StringSegment`</param>
  /// <returns>The `System.Char` at a specified position.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is greater than or equal to `Microsoft.Extensions.Primitives.StringSegment.Length` or less than zero.</exception>
  public char Item { get; }

  /// <summary>Gets the length of this `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  public int Length { get; }

  /// <summary>Gets the offset within the buffer for this `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  public int Offset { get; }

  /// <summary>Gets the value of this segment as a `System.String`.</summary>
  public string Value { get; }

  /// <summary>Initializes an instance of the `Microsoft.Extensions.Primitives.StringSegment` struct.</summary>
  /// <param name="buffer">The original `System.String`. The `Microsoft.Extensions.Primitives.StringSegment` includes the whole `System.String`.</param>
  public StringSegment(string buffer);

  /// <summary>Initializes an instance of the `Microsoft.Extensions.Primitives.StringSegment` struct.</summary>
  /// <param name="buffer">The original `System.String` used as buffer.</param>
  /// <param name="offset">The offset of the segment within the `buffer`.</param>
  /// <param name="length">The length of the segment.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `length` is less than zero, or `offset` + `length` is greater than the number of characters in `buffer`.</exception>
  public StringSegment(string buffer, int offset, int length);

  /// <summary>Gets a `System.ReadOnlyMemory` from the current `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  /// <returns>The `System.ReadOnlyMemory` from this `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  public ReadOnlyMemory<char> AsMemory();

  /// <summary>Gets a `System.ReadOnlySpan` from the current `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  /// <returns>The `System.ReadOnlySpan` from this `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  public ReadOnlySpan<char> AsSpan();

  /// <summary>Gets a `System.ReadOnlySpan` from the current `Microsoft.Extensions.Primitives.StringSegment` that starts at the position specified by `start`, and has the remaining length.</summary>
  /// <param name="start">The zero-based starting character position in this `Microsoft.Extensions.Primitives.StringSegment`.</param>
  /// <returns>A `System.ReadOnlySpan` with the remaining chars that begins at `start` in this `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is greater than or equal to `Microsoft.Extensions.Primitives.StringSegment.Length` or less than zero.</exception>
  public ReadOnlySpan<char> AsSpan(int start);

  /// <summary>Gets a `System.ReadOnlySpan` from the current `Microsoft.Extensions.Primitives.StringSegment` that starts at the position specified by `start`, and has the specified `length`.</summary>
  /// <param name="start">The zero-based starting character position in this `Microsoft.Extensions.Primitives.StringSegment`.</param>
  /// <param name="length">The number of characters in the span.</param>
  /// <returns>A `System.ReadOnlySpan` with `length` that begins at `start` in this `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` or `length` is less than zero, or `start` + `length` is greater than `Microsoft.Extensions.Primitives.StringSegment.Length`.</exception>
  public ReadOnlySpan<char> AsSpan(int start, int length);

  /// <summary>Compares substrings of two specified `Microsoft.Extensions.Primitives.StringSegment` objects using the specified rules, and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="a">The first `Microsoft.Extensions.Primitives.StringSegment` to compare.</param>
  /// <param name="b">The second `Microsoft.Extensions.Primitives.StringSegment` to compare.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules for the comparison.</param>
  /// <returns>A 32-bit signed integer indicating the lexical relationship between the two comparands. The value is negative if `a` is less than `b`, 0 if the two comparands are equal, and positive if `a` is greater than `b`.</returns>
  public static int Compare(StringSegment a, StringSegment b, StringComparison comparisonType);

  /// <summary>Checks if the end of this `Microsoft.Extensions.Primitives.StringSegment` matches the specified `System.String` when compared using the specified `comparisonType`.</summary>
  /// <param name="text">The `System.String`to compare.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <returns>`true` if `text` matches the end of this `Microsoft.Extensions.Primitives.StringSegment`; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`text` is `null`.</exception>
  public bool EndsWith(string text, StringComparison comparisonType);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(StringSegment other);

  /// <summary>Determines whether two specified `Microsoft.Extensions.Primitives.StringSegment` objects have the same value. A parameter specifies the culture, case, and sort rules used in the comparison.</summary>
  /// <param name="a">The first `Microsoft.Extensions.Primitives.StringSegment` to compare.</param>
  /// <param name="b">The second `Microsoft.Extensions.Primitives.StringSegment` to compare.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules for the comparison.</param>
  /// <returns>`true` if the objects are equal; otherwise, `false`.</returns>
  public static bool Equals(StringSegment a, StringSegment b, StringComparison comparisonType);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(StringSegment other, StringComparison comparisonType);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="obj">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `obj`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Checks if the specified `System.String` is equal to the current `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  /// <param name="text">The `System.String` to compare with the current `Microsoft.Extensions.Primitives.StringSegment`.</param>
  /// <returns>`true` if the specified `System.String` is equal to the current `Microsoft.Extensions.Primitives.StringSegment`; otherwise, `false`.</returns>
  public bool Equals(string text);

  /// <summary>Checks if the specified `System.String` is equal to the current `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  /// <param name="text">The `System.String` to compare with the current `Microsoft.Extensions.Primitives.StringSegment`.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <returns>`true` if the specified `System.String` is equal to the current `Microsoft.Extensions.Primitives.StringSegment`; otherwise, `false`.</returns>
  public bool Equals(string text, StringComparison comparisonType);

  /// <summary>Returns a hash code for this instance.</summary>
  /// <returns>A hash code for this instance, suitable for use in hashing algorithms and data structures like a hash table.</returns>
  public int GetHashCode();

  /// <summary>Gets the zero-based index of the first occurrence of the character `c` in this `Microsoft.Extensions.Primitives.StringSegment`.</summary>
  /// <param name="c">The Unicode character to seek.</param>
  /// <returns>The zero-based index position of `c` from the beginning of the `Microsoft.Extensions.Primitives.StringSegment` if that character is found, or -1 if it is not.</returns>
  public int IndexOf(char c);

  /// <summary>Gets the zero-based index of the first occurrence of the character `c` in this `Microsoft.Extensions.Primitives.StringSegment`. The search starts at `start`.</summary>
  /// <param name="c">The Unicode character to seek.</param>
  /// <param name="start">The zero-based index position at which the search starts.</param>
  /// <returns>The zero-based index position of `c` from the beginning of the `Microsoft.Extensions.Primitives.StringSegment` if that character is found, or -1 if it is not.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is greater than or equal to `Microsoft.Extensions.Primitives.StringSegment.Length` or less than zero.</exception>
  public int IndexOf(char c, int start);

  /// <summary>Gets the zero-based index of the first occurrence of the character `c` in this `Microsoft.Extensions.Primitives.StringSegment`. The search starts at `start` and examines a specified number of `count` character positions.</summary>
  /// <param name="c">The Unicode character to seek.</param>
  /// <param name="start">The zero-based index position at which the search starts.</param>
  /// <param name="count">The number of characters to examine.</param>
  /// <returns>The zero-based index position of `c` from the beginning of the `Microsoft.Extensions.Primitives.StringSegment` if that character is found, or -1 if it is not.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` or `count` is less than zero, or `start` + `count` is greater than `Microsoft.Extensions.Primitives.StringSegment.Length`.</exception>
  public int IndexOf(char c, int start, int count);

  /// <summary>Reports the zero-based index of the first occurrence in this instance of any character in a specified array of Unicode characters.</summary>
  /// <param name="anyOf">A Unicode character array containing one or more characters to seek.</param>
  /// <returns>The zero-based index position of the first occurrence in this instance where any character in `anyOf` was found; -1 if no character in `anyOf` was found.</returns>
  public int IndexOfAny(char[] anyOf);

  /// <summary>Reports the zero-based index of the first occurrence in this instance of any character in a specified array of Unicode characters. The search starts at a specified character position.</summary>
  /// <param name="anyOf">A Unicode character array containing one or more characters to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <returns>The zero-based index position of the first occurrence in this instance where any character in `anyOf` was found; -1 if no character in `anyOf` was found.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is greater than or equal to `Microsoft.Extensions.Primitives.StringSegment.Length` or less than zero.</exception>
  public int IndexOfAny(char[] anyOf, int startIndex);

  /// <summary>Reports the zero-based index of the first occurrence in this instance of any character in a specified array of Unicode characters. The search starts at a specified character position and examines a specified number of character positions.</summary>
  /// <param name="anyOf">A Unicode character array containing one or more characters to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <param name="count">The number of character positions to examine.</param>
  /// <returns>The zero-based index position of the first occurrence in this instance where any character in `anyOf` was found; -1 if no character in `anyOf` was found.</returns>
  /// <exception cref="T:System.ArgumentNullException">`anyOf` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `count` is less than zero, or `startIndex` + `count` is greater than `Microsoft.Extensions.Primitives.StringSegment.Length`.</exception>
  public int IndexOfAny(char[] anyOf, int startIndex, int count);

  /// <summary>Indicates whether the specified `Microsoft.Extensions.Primitives.StringSegment` is null or an Empty string.</summary>
  /// <param name="value">The `Microsoft.Extensions.Primitives.StringSegment` to test.</param>
  public static bool IsNullOrEmpty(StringSegment value);

  /// <summary>Reports the zero-based index position of the last occurrence of a specified Unicode character within this instance.</summary>
  /// <param name="value">The Unicode character to seek.</param>
  /// <returns>The zero-based index position of value if that character is found, or -1 if it is not.</returns>
  public int LastIndexOf(char value);

  /// <summary>Splits a string into `Microsoft.Extensions.Primitives.StringSegment`s that are based on the characters in an array.</summary>
  /// <param name="chars">A character array that delimits the substrings in this string, an empty array that contains no delimiters, or null.</param>
  /// <returns>An `Microsoft.Extensions.Primitives.StringTokenizer` whose elements contain the `Microsoft.Extensions.Primitives.StringSegment`s from this instance that are delimited by one or more characters in `chars`.</returns>
  public StringTokenizer Split(char[] chars);

  /// <summary>Checks if the beginning of this `Microsoft.Extensions.Primitives.StringSegment` matches the specified `System.String` when compared using the specified `comparisonType`.</summary>
  /// <param name="text">The `System.String`to compare.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <returns>`true` if `text` matches the beginning of this `Microsoft.Extensions.Primitives.StringSegment`; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`text` is `null`.</exception>
  public bool StartsWith(string text, StringComparison comparisonType);

  /// <summary>Retrieves a `Microsoft.Extensions.Primitives.StringSegment` that represents a substring from this `Microsoft.Extensions.Primitives.StringSegment`. The `Microsoft.Extensions.Primitives.StringSegment` starts at the position specified by `offset`.</summary>
  /// <param name="offset">The zero-based starting character position of a substring in this `Microsoft.Extensions.Primitives.StringSegment`.</param>
  /// <returns>A `Microsoft.Extensions.Primitives.StringSegment` that begins at `offset` in this `Microsoft.Extensions.Primitives.StringSegment` whose length is the remainder.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is greater than or equal to `Microsoft.Extensions.Primitives.StringSegment.Length` or less than zero.</exception>
  public StringSegment Subsegment(int offset);

  /// <summary>Retrieves a `Microsoft.Extensions.Primitives.StringSegment` that represents a substring from this `Microsoft.Extensions.Primitives.StringSegment`. The `Microsoft.Extensions.Primitives.StringSegment` starts at the position specified by `offset` and has the specified `length`.</summary>
  /// <param name="offset">The zero-based starting character position of a substring in this `Microsoft.Extensions.Primitives.StringSegment`.</param>
  /// <param name="length">The number of characters in the substring.</param>
  /// <returns>A `Microsoft.Extensions.Primitives.StringSegment` that is equivalent to the substring of `length` that begins at `offset` in this `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `length` is less than zero, or `offset` + `length` is greater than `Microsoft.Extensions.Primitives.StringSegment.Length`.</exception>
  public StringSegment Subsegment(int offset, int length);

  /// <summary>Retrieves a substring from this `Microsoft.Extensions.Primitives.StringSegment`. The substring starts at the position specified by `offset` and has the remaining length.</summary>
  /// <param name="offset">The zero-based starting character position of a substring in this `Microsoft.Extensions.Primitives.StringSegment`.</param>
  /// <returns>A `System.String` that is equivalent to the substring of remaining length that begins at `offset` in this `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is greater than or equal to `Microsoft.Extensions.Primitives.StringSegment.Length` or less than zero.</exception>
  public string Substring(int offset);

  /// <summary>Retrieves a substring from this `Microsoft.Extensions.Primitives.StringSegment`. The substring starts at the position specified by `offset` and has the specified `length`.</summary>
  /// <param name="offset">The zero-based starting character position of a substring in this `Microsoft.Extensions.Primitives.StringSegment`.</param>
  /// <param name="length">The number of characters in the substring.</param>
  /// <returns>A `System.String` that is equivalent to the substring of `length` that begins at `offset` in this `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `length` is less than zero, or `offset` + `length` is greater than `Microsoft.Extensions.Primitives.StringSegment.Length`.</exception>
  public string Substring(int offset, int length);

  /// <summary>Returns the `System.String` represented by this `Microsoft.Extensions.Primitives.StringSegment` or `System.String.Empty` if the `Microsoft.Extensions.Primitives.StringSegment` does not contain a value.</summary>
  /// <returns>The `System.String` represented by this `Microsoft.Extensions.Primitives.StringSegment` or `System.String.Empty` if the `Microsoft.Extensions.Primitives.StringSegment` does not contain a value.</returns>
  public string ToString();

  /// <summary>Removes all leading and trailing whitespaces.</summary>
  /// <returns>The trimmed `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  public StringSegment Trim();

  /// <summary>Removes all trailing whitespaces.</summary>
  /// <returns>The trimmed `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  public StringSegment TrimEnd();

  /// <summary>Removes all leading whitespaces.</summary>
  /// <returns>The trimmed `Microsoft.Extensions.Primitives.StringSegment`.</returns>
  public StringSegment TrimStart();
}
