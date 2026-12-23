using System.Globalization;

/// <summary>Implements a set of methods for culture-sensitive string comparisons.</summary>
public class CompareInfo {

  /// <summary>Gets the properly formed culture identifier for the current `System.Globalization.CompareInfo`.</summary>
  /// <returns>The properly formed culture identifier for the current `System.Globalization.CompareInfo`.</returns>
  public int LCID { get; }

  /// <summary>Gets the name of the culture used for sorting operations by this `System.Globalization.CompareInfo` object.</summary>
  /// <returns>The name of a culture.</returns>
  public string Name { get; }

  /// <summary>Gets information about the version of Unicode used for comparing and sorting strings.</summary>
  /// <returns>An object that contains information about the Unicode version used for comparing and sorting strings.</returns>
  public SortVersion Version { get; }

  /// <summary>Compares two read-only spans of characters.</summary>
  /// <param name="string1">The first read-only span of characters to compare.</param>
  /// <param name="string2">The second read-only span of characters to compare.</param>
  /// <param name="options">An optional combination of `System.Globalization.CompareOptions` enumeration values to use during the comparison. The default value is `System.Globalization.CompareOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>Zero if `string1` and `string2` are equal; or a negative value if `string1` sorts before `string2`; or a positive value if `string1` sorts after `string2`.</returns>
  public int Compare(ReadOnlySpan<char> string1, ReadOnlySpan<char> string2, CompareOptions options = 0);

  /// <summary>Compares a section of one string with a section of another string.</summary>
  /// <param name="string1">The first string to compare.</param>
  /// <param name="offset1">The zero-based index of the character in `string1` at which to start comparing.</param>
  /// <param name="length1">The number of consecutive characters in `string1` to compare.</param>
  /// <param name="string2">The second string to compare.</param>
  /// <param name="offset2">The zero-based index of the character in `string2` at which to start comparing.</param>
  /// <param name="length2">The number of consecutive characters in `string2` to compare.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset1` or `length1` or `offset2` or `length2` is less than zero. -or- `offset1` is greater than or equal to the number of characters in `string1`. -or- `offset2` is greater than or equal to the number of characters in `string2`. -or- `length1` is greater than the number of characters from `offset1` to the end of `string1`. -or- `length2` is greater than the number of characters from `offset2` to the end of `string2`.</exception>
  /// <returns>A 32-bit signed integer indicating the lexical relationship between the two comparands. ``` Value`` Condition```` zero`` The two strings are equal.```` less than zero`` The specified section of `string1` is less than the specified section of `string2`.```` greater than zero`` The specified section of `string1` is greater than the specified section of `string2`.```</returns>
  public int Compare(string string1, int offset1, int length1, string string2, int offset2, int length2);

  /// <summary>Compares a section of one string with a section of another string using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="string1">The first string to compare.</param>
  /// <param name="offset1">The zero-based index of the character in `string1` at which to start comparing.</param>
  /// <param name="length1">The number of consecutive characters in `string1` to compare.</param>
  /// <param name="string2">The second string to compare.</param>
  /// <param name="offset2">The zero-based index of the character in `string2` at which to start comparing.</param>
  /// <param name="length2">The number of consecutive characters in `string2` to compare.</param>
  /// <param name="options">A value that defines how `string1` and `string2` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, `System.Globalization.CompareOptions.IgnoreKanaType`, and `System.Globalization.CompareOptions.StringSort`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset1` or `length1` or `offset2` or `length2` is less than zero. -or- `offset1` is greater than or equal to the number of characters in `string1`. -or- `offset2` is greater than or equal to the number of characters in `string2`. -or- `length1` is greater than the number of characters from `offset1` to the end of `string1`. -or- `length2` is greater than the number of characters from `offset2` to the end of `string2`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>A 32-bit signed integer indicating the lexical relationship between the two comparands. ``` Value`` Condition```` zero`` The two strings are equal.```` less than zero`` The specified section of `string1` is less than the specified section of `string2`.```` greater than zero`` The specified section of `string1` is greater than the specified section of `string2`.```</returns>
  public int Compare(string string1, int offset1, int length1, string string2, int offset2, int length2, CompareOptions options);

  /// <summary>Compares the end section of a string with the end section of another string.</summary>
  /// <param name="string1">The first string to compare.</param>
  /// <param name="offset1">The zero-based index of the character in `string1` at which to start comparing.</param>
  /// <param name="string2">The second string to compare.</param>
  /// <param name="offset2">The zero-based index of the character in `string2` at which to start comparing.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset1` or `offset2` is less than zero. -or- `offset1` is greater than or equal to the number of characters in `string1`. -or- `offset2` is greater than or equal to the number of characters in `string2`.</exception>
  /// <returns>A 32-bit signed integer indicating the lexical relationship between the two comparands. ``` Value`` Condition```` zero`` The two strings are equal.```` less than zero`` The specified section of `string1` is less than the specified section of `string2`.```` greater than zero`` The specified section of `string1` is greater than the specified section of `string2`.```</returns>
  public int Compare(string string1, int offset1, string string2, int offset2);

  /// <summary>Compares the end section of a string with the end section of another string using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="string1">The first string to compare.</param>
  /// <param name="offset1">The zero-based index of the character in `string1` at which to start comparing.</param>
  /// <param name="string2">The second string to compare.</param>
  /// <param name="offset2">The zero-based index of the character in `string2` at which to start comparing.</param>
  /// <param name="options">A value that defines how `string1` and `string2` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, `System.Globalization.CompareOptions.IgnoreKanaType`, and `System.Globalization.CompareOptions.StringSort`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset1` or `offset2` is less than zero. -or- `offset1` is greater than or equal to the number of characters in `string1`. -or- `offset2` is greater than or equal to the number of characters in `string2`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>A 32-bit signed integer indicating the lexical relationship between the two comparands. ``` Value`` Condition```` zero`` The two strings are equal.```` less than zero`` The specified section of `string1` is less than the specified section of `string2`.```` greater than zero`` The specified section of `string1` is greater than the specified section of `string2`.```</returns>
  public int Compare(string string1, int offset1, string string2, int offset2, CompareOptions options);

  /// <summary>Compares two strings.</summary>
  /// <param name="string1">The first string to compare.</param>
  /// <param name="string2">The second string to compare.</param>
  /// <returns>A 32-bit signed integer indicating the lexical relationship between the two comparands. ``` Value`` Condition```` zero`` The two strings are equal.```` less than zero```string1` is less than `string2`.```` greater than zero```string1` is greater than `string2`.```</returns>
  public int Compare(string string1, string string2);

  /// <summary>Compares two strings using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="string1">The first string to compare.</param>
  /// <param name="string2">The second string to compare.</param>
  /// <param name="options">A value that defines how `string1` and `string2` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, `System.Globalization.CompareOptions.IgnoreKanaType`, and `System.Globalization.CompareOptions.StringSort`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>A 32-bit signed integer indicating the lexical relationship between the two comparands. ``` Value`` Condition```` zero`` The two strings are equal.```` less than zero```string1` is less than `string2`.```` greater than zero```string1` is greater than `string2`.```</returns>
  public int Compare(string string1, string string2, CompareOptions options);

  /// <summary>Determines whether the specified object is equal to the current `System.Globalization.CompareInfo` object.</summary>
  /// <param name="value">The object to compare with the current `System.Globalization.CompareInfo`.</param>
  /// <returns>`true` if the specified object is equal to the current `System.Globalization.CompareInfo`; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Initializes a new `System.Globalization.CompareInfo` object that is associated with the culture with the specified identifier.</summary>
  /// <param name="culture">An integer representing the culture identifier.</param>
  /// <returns>A new `System.Globalization.CompareInfo` object associated with the culture with the specified identifier and using string comparison methods in the current `System.Reflection.Assembly`.</returns>
  public static CompareInfo GetCompareInfo(int culture);

  /// <summary>Initializes a new `System.Globalization.CompareInfo` object that is associated with the specified culture and that uses string comparison methods in the specified `System.Reflection.Assembly`.</summary>
  /// <param name="culture">An integer representing the culture identifier.</param>
  /// <param name="assembly">An `System.Reflection.Assembly` that contains the string comparison methods to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`assembly` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`assembly` is of an invalid type.</exception>
  /// <returns>A new `System.Globalization.CompareInfo` object associated with the culture with the specified identifier and using string comparison methods in the current `System.Reflection.Assembly`.</returns>
  public static CompareInfo GetCompareInfo(int culture, Assembly assembly);

  /// <summary>Initializes a new `System.Globalization.CompareInfo` object that is associated with the culture with the specified name.</summary>
  /// <param name="name">A string representing the culture name.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an invalid culture name.</exception>
  /// <returns>A new `System.Globalization.CompareInfo` object associated with the culture with the specified identifier and using string comparison methods in the current `System.Reflection.Assembly`.</returns>
  public static CompareInfo GetCompareInfo(string name);

  /// <summary>Initializes a new `System.Globalization.CompareInfo` object that is associated with the specified culture and that uses string comparison methods in the specified `System.Reflection.Assembly`.</summary>
  /// <param name="name">A string representing the culture name.</param>
  /// <param name="assembly">An `System.Reflection.Assembly` that contains the string comparison methods to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `assembly` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an invalid culture name. -or- `assembly` is of an invalid type.</exception>
  /// <returns>A new `System.Globalization.CompareInfo` object associated with the culture with the specified identifier and using string comparison methods in the current `System.Reflection.Assembly`.</returns>
  public static CompareInfo GetCompareInfo(string name, Assembly assembly);

  /// <summary>Serves as a hash function for the current `System.Globalization.CompareInfo` for hashing algorithms and data structures, such as a hash table.</summary>
  /// <returns>A hash code for the current `System.Globalization.CompareInfo`.</returns>
  public int GetHashCode();

  /// <summary>Gets the hash code for a character span based on specified comparison options.</summary>
  /// <param name="source">The character span whose hash code is to be returned.</param>
  /// <param name="options">A value that determines how strings are compared.</param>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode(ReadOnlySpan<char> source, CompareOptions options);

  /// <summary>Gets the hash code for a string based on specified comparison options.</summary>
  /// <param name="source">The string whose hash code is to be returned.</param>
  /// <param name="options">A value that determines how strings are compared.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode(string source, CompareOptions options);

  /// <summary>Computes a sort key for the specified input.</summary>
  /// <param name="source">The text to get the sort key for.</param>
  /// <param name="destination">The buffer into which the resulting sort key bytes are stored.</param>
  /// <param name="options">An optional combination of `System.Globalization.CompareOptions` enumeration values to use for computing the sort key. The default value is `System.Globalization.CompareOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`destination` is too small to contain the resulting sort key; or `options` contains an unsupported flag; or `source` cannot be processed using the desired `System.Globalization.CompareOptions` under the current `System.Globalization.CompareInfo`.</exception>
  /// <returns>The number of bytes written to `destination`.</returns>
  public int GetSortKey(ReadOnlySpan<char> source, Span<byte> destination, CompareOptions options = 0);

  /// <summary>Gets the sort key for the specified string.</summary>
  /// <param name="source">The string for which a `System.Globalization.SortKey` object is obtained.</param>
  /// <returns>The `System.Globalization.SortKey` object that contains the sort key for the specified string.</returns>
  public SortKey GetSortKey(string source);

  /// <summary>Gets a `System.Globalization.SortKey` object for the specified string using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string for which a `System.Globalization.SortKey` object is obtained.</param>
  /// <param name="options">A bitwise combination of one or more of the following enumeration values that define how the sort key is calculated: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, `System.Globalization.CompareOptions.IgnoreKanaType`, and `System.Globalization.CompareOptions.StringSort`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The `System.Globalization.SortKey` object that contains the sort key for the specified string.</returns>
  public SortKey GetSortKey(string source, CompareOptions options);

  /// <summary>Gets the total number of sort key bytes that would be produced from the specified input.</summary>
  /// <param name="source">The text to get the sort key for.</param>
  /// <param name="options">An optional combination of `System.Globalization.CompareOptions` enumeration values to use for computing the sort key. The default value is `System.Globalization.CompareOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported flag. -or- `source` cannot be processed using the desired `System.Globalization.CompareOptions` under the current `System.Globalization.CompareInfo`.</exception>
  /// <returns>The length, in bytes, of the sort key.</returns>
  public int GetSortKeyLength(ReadOnlySpan<char> source, CompareOptions options = 0);

  /// <summary>Searches for the first occurrence of a substring within the specified read-only span of characters.</summary>
  /// <param name="source">The string to search within.</param>
  /// <param name="value">The substring to locate within `source`.</param>
  /// <param name="options">An optional combination of `System.Globalization.CompareOptions` enumeration values to use during the search. The default value is `System.Globalization.CompareOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>The zero-based index into `source` where the substring `value` first appears; or a negative value if `value` cannot be found within `source`.</returns>
  public int IndexOf(ReadOnlySpan<char> source, ReadOnlySpan<char> value, CompareOptions options = 0);

  /// <summary>Searches for the first occurrence of a substring within a source string.</summary>
  /// <param name="source">The read-only span of characters to search within.</param>
  /// <param name="value">The read-only span of characters containing the substring to locate within `source`.</param>
  /// <param name="options">The `System.Globalization.CompareOptions` to use during the search.</param>
  /// <param name="matchLength">When this method returns, contains the number of characters of `source` that matched the desired value. This may be different than the length of `value` if a linguistic comparison is performed. Set to 0 if `value` is not found within `source`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>The zero-based index into `source` where the substring `value` first appears; or a negative value if `value` cannot be found within `source`.</returns>
  public int IndexOf(ReadOnlySpan<char> source, ReadOnlySpan<char> value, CompareOptions options, out int matchLength);

  /// <summary>Searches for the first occurrence of a `System.Text.Rune` within the specified read-only span of characters.</summary>
  /// <param name="source">The read-only span of characters to search within.</param>
  /// <param name="value">The `System.Text.Rune` to locate within `source`.</param>
  /// <param name="options">An optional combination of `System.Globalization.CompareOptions` enumeration values to use during the search. The default value is `System.Globalization.CompareOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>The zero-based index into `source` where `value` first appears; or a negative value if `value` cannot be found within `source`.</returns>
  public int IndexOf(ReadOnlySpan<char> source, Rune value, CompareOptions options = 0);

  /// <summary>Searches for the specified character and returns the zero-based index of the first occurrence within the entire source string.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within `source`; otherwise, -1. Returns 0 (zero) if `value` is an ignorable character.</returns>
  public int IndexOf(string source, char value);

  /// <summary>Searches for the specified character and returns the zero-based index of the first occurrence within the entire source string using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="options">A value that defines how the strings should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within `source`, using the specified comparison options; otherwise, -1. Returns 0 (zero) if `value` is an ignorable character.</returns>
  public int IndexOf(string source, char value, CompareOptions options);

  /// <summary>Searches for the specified character and returns the zero-based index of the first occurrence within the section of the source string that extends from the specified index to the end of the string.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within the section of `source` that extends from `startIndex` to the end of `source`; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int IndexOf(string source, char value, int startIndex);

  /// <summary>Searches for the specified character and returns the zero-based index of the first occurrence within the section of the source string that extends from the specified index to the end of the string using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within the section of `source` that extends from `startIndex` to the end of `source`, using the specified comparison options; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int IndexOf(string source, char value, int startIndex, CompareOptions options);

  /// <summary>Searches for the specified character and returns the zero-based index of the first occurrence within the section of the source string that starts at the specified index and contains the specified number of elements.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `source`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within the section of `source` that starts at `startIndex` and contains the number of elements specified by `count`; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int IndexOf(string source, char value, int startIndex, int count);

  /// <summary>Searches for the specified character and returns the zero-based index of the first occurrence within the section of the source string that starts at the specified index and contains the specified number of elements using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `source`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within the section of `source` that starts at `startIndex` and contains the number of elements specified by `count`, using the specified comparison options; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int IndexOf(string source, char value, int startIndex, int count, CompareOptions options);

  /// <summary>Searches for the specified substring and returns the zero-based index of the first occurrence within the entire source string.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within `source`; otherwise, -1. Returns 0 (zero) if `value` is an ignorable character.</returns>
  public int IndexOf(string source, string value);

  /// <summary>Searches for the specified substring and returns the zero-based index of the first occurrence within the entire source string using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within `source`, using the specified comparison options; otherwise, -1. Returns 0 (zero) if `value` is an ignorable character.</returns>
  public int IndexOf(string source, string value, CompareOptions options);

  /// <summary>Searches for the specified substring and returns the zero-based index of the first occurrence within the section of the source string that extends from the specified index to the end of the string.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within the section of `source` that extends from `startIndex` to the end of `source`; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int IndexOf(string source, string value, int startIndex);

  /// <summary>Searches for the specified substring and returns the zero-based index of the first occurrence within the section of the source string that extends from the specified index to the end of the string using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within the section of `source` that extends from `startIndex` to the end of `source`, using the specified comparison options; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int IndexOf(string source, string value, int startIndex, CompareOptions options);

  /// <summary>Searches for the specified substring and returns the zero-based index of the first occurrence within the section of the source string that starts at the specified index and contains the specified number of elements.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `source`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within the section of `source` that starts at `startIndex` and contains the number of elements specified by `count`; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int IndexOf(string source, string value, int startIndex, int count);

  /// <summary>Searches for the specified substring and returns the zero-based index of the first occurrence within the section of the source string that starts at the specified index and contains the specified number of elements using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `source`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the first occurrence of `value`, if found, within the section of `source` that starts at `startIndex` and contains the number of elements specified by `count`, using the specified comparison options; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int IndexOf(string source, string value, int startIndex, int count, CompareOptions options);

  /// <summary>Determines whether a read-only span of characters starts with a specific prefix.</summary>
  /// <param name="source">The read-only span of characters to search within.</param>
  /// <param name="prefix">The prefix to attempt to match at the start of `source`.</param>
  /// <param name="options">An optional combination of `System.Globalization.CompareOptions` enumeration values to use during the match. The default value is `System.Globalization.CompareOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>`true` if `prefix` occurs at the start of `source`; otherwise, `false`.</returns>
  public bool IsPrefix(ReadOnlySpan<char> source, ReadOnlySpan<char> prefix, CompareOptions options = 0);

  /// <summary>Determines whether a string starts with a specific prefix.</summary>
  /// <param name="source">The read-only span of characters to search within.</param>
  /// <param name="prefix">The read-only span of characters containing the prefix to attempt to match at the start of `source`.</param>
  /// <param name="options">The `System.Globalization.CompareOptions` to use during the match.</param>
  /// <param name="matchLength">When this method returns, contains the number of characters of `source` that matched the desired prefix. This may be different than the length of `prefix` if a linguistic comparison is performed. Set to 0 if the prefix did not match.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>`true` if `prefix` occurs at the start of `source`; otherwise, `false`.</returns>
  public bool IsPrefix(ReadOnlySpan<char> source, ReadOnlySpan<char> prefix, CompareOptions options, out int matchLength);

  /// <summary>Determines whether the specified source string starts with the specified prefix.</summary>
  /// <param name="source">The string to search in.</param>
  /// <param name="prefix">The string to compare with the beginning of `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `prefix` is `null`.</exception>
  /// <returns>`true` if the length of `prefix` is less than or equal to the length of `source` and `source` starts with `prefix`; otherwise, `false`.</returns>
  public bool IsPrefix(string source, string prefix);

  /// <summary>Determines whether the specified source string starts with the specified prefix using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search in.</param>
  /// <param name="prefix">The string to compare with the beginning of `source`.</param>
  /// <param name="options">A value that defines how `source` and `prefix` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `prefix` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>`true` if the length of `prefix` is less than or equal to the length of `source` and `source` starts with `prefix`; otherwise, `false`.</returns>
  public bool IsPrefix(string source, string prefix, CompareOptions options);

  /// <summary>Indicates whether a specified Unicode character is sortable.</summary>
  /// <param name="ch">A Unicode character.</param>
  /// <returns>`true` if the `ch` parameter is sortable; otherwise, `false`.</returns>
  public static bool IsSortable(char ch);

  /// <summary>Indicates whether a specified Unicode read-only span of characters is sortable.</summary>
  /// <param name="text">A read-only span of characters of zero or more Unicode characters.</param>
  /// <returns>`true` if `text` is non-empty and contains only sortable Unicode characters; otherwise, `false`.</returns>
  public static bool IsSortable(ReadOnlySpan<char> text);

  /// <summary>Indicates whether a specified Unicode string is sortable.</summary>
  /// <param name="text">A string of zero or more Unicode characters.</param>
  /// <exception cref="T:System.ArgumentNullException">`text` is `null`.</exception>
  /// <returns>`true` if the `text` parameter is not an empty string ("") and all the Unicode characters in `text` are sortable; otherwise, `false`.</returns>
  public static bool IsSortable(string text);

  /// <summary>Indicates whether a specified `System.Text.Rune` is sortable.</summary>
  /// <param name="value">A Unicode scalar value.</param>
  /// <returns>`true` if `value` is a sortable Unicode scalar value; otherwise, `false`.</returns>
  public static bool IsSortable(Rune value);

  /// <summary>Determines whether a read-only span of characters ends with a specific suffix.</summary>
  /// <param name="source">The read-only span of characters to search within.</param>
  /// <param name="suffix">The suffix to attempt to match at the end of `source`.</param>
  /// <param name="options">An optional combination of `System.Globalization.CompareOptions` enumeration values to use during the match. The default value is `System.Globalization.CompareOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>`true` if `suffix` occurs at the end of `source`; otherwise, `false`.</returns>
  public bool IsSuffix(ReadOnlySpan<char> source, ReadOnlySpan<char> suffix, CompareOptions options = 0);

  /// <summary>Determines whether a string ends with a specific suffix.</summary>
  /// <param name="source">The read-only span of characters to search within.</param>
  /// <param name="suffix">The read-only span of characters containing the suffix to attempt to match at the end of `source`.</param>
  /// <param name="options">The `System.Globalization.CompareOptions` to use during the match.</param>
  /// <param name="matchLength">When this method returns, contains the number of characters of `source` that matched the desired suffix. This may be different than the length of `suffix` if a linguistic comparison is performed. Set to 0 if the suffix did not match.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>`true` if `suffix` occurs at the end of `source`; otherwise, `false`.</returns>
  public bool IsSuffix(ReadOnlySpan<char> source, ReadOnlySpan<char> suffix, CompareOptions options, out int matchLength);

  /// <summary>Determines whether the specified source string ends with the specified suffix.</summary>
  /// <param name="source">The string to search in.</param>
  /// <param name="suffix">The string to compare with the end of `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `suffix` is `null`.</exception>
  /// <returns>`true` if the length of `suffix` is less than or equal to the length of `source` and `source` ends with `suffix`; otherwise, `false`.</returns>
  public bool IsSuffix(string source, string suffix);

  /// <summary>Determines whether the specified source string ends with the specified suffix using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search in.</param>
  /// <param name="suffix">The string to compare with the end of `source`.</param>
  /// <param name="options">A value that defines how `source` and `suffix` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal` used by itself, or the bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `suffix` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>`true` if the length of `suffix` is less than or equal to the length of `source` and `source` ends with `suffix`; otherwise, `false`.</returns>
  public bool IsSuffix(string source, string suffix, CompareOptions options);

  /// <summary>Searches for the last occurrence of a substring within the specified read-only span of characters.</summary>
  /// <param name="source">The read-only span of characters to search within.</param>
  /// <param name="value">The substring to locate within `source`.</param>
  /// <param name="options">An optional combination of `System.Globalization.CompareOptions` enumeration values to use during the search. The default value is `System.Globalization.CompareOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>The zero-based index into `source` where the substring `value` last appears; or a negative value if `value` cannot be found within `source`.</returns>
  public int LastIndexOf(ReadOnlySpan<char> source, ReadOnlySpan<char> value, CompareOptions options = 0);

  /// <summary>Searches for the last occurrence of a substring within a source string.</summary>
  /// <param name="source">The read-only span of characters to search within.</param>
  /// <param name="value">The read-only span of characters containing the substring to locate within `source`.</param>
  /// <param name="options">The `System.Globalization.CompareOptions` to use during the search.</param>
  /// <param name="matchLength">When this method returns, contains the number of characters of `source` that matched the desired value. This may be different than the length of `value` if a linguistic comparison is performed. Set to 0 if `value` is not found within `source`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>The zero-based index into `source` where the substring `value` last appears; or a negative number if `value` cannot be found within `source`.</returns>
  public int LastIndexOf(ReadOnlySpan<char> source, ReadOnlySpan<char> value, CompareOptions options, out int matchLength);

  /// <summary>Searches for the last occurrence of a `System.Text.Rune` within the specified read-only span of characters.</summary>
  /// <param name="source">The read-only span of characters to search within.</param>
  /// <param name="value">The `System.Text.Rune` to locate within `source`.</param>
  /// <param name="options">An optional combination of `System.Globalization.CompareOptions` enumeration values to use during the search. The default value is `System.Globalization.CompareOptions.None`.</param>
  /// <exception cref="T:System.ArgumentException">`options` contains an unsupported combination of flags.</exception>
  /// <returns>The zero-based index into `source` where `value` last appears; or a negative value if `value` cannot be found within `source`.</returns>
  public int LastIndexOf(ReadOnlySpan<char> source, Rune value, CompareOptions options = 0);

  /// <summary>Searches for the specified character and returns the zero-based index of the last occurrence within the entire source string.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within `source`; otherwise, -1.</returns>
  public int LastIndexOf(string source, char value);

  /// <summary>Searches for the specified character and returns the zero-based index of the last occurrence within the entire source string using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within `source`, using the specified comparison options; otherwise, -1.</returns>
  public int LastIndexOf(string source, char value, CompareOptions options);

  /// <summary>Searches for the specified character and returns the zero-based index of the last occurrence within the section of the source string that extends from the beginning of the string to the specified index.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within the section of `source` that extends from the beginning of `source` to `startIndex`; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int LastIndexOf(string source, char value, int startIndex);

  /// <summary>Searches for the specified character and returns the zero-based index of the last occurrence within the section of the source string that extends from the beginning of the string to the specified index using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within the section of `source` that extends from the beginning of `source` to `startIndex`, using the specified comparison options; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int LastIndexOf(string source, char value, int startIndex, CompareOptions options);

  /// <summary>Searches for the specified character and returns the zero-based index of the last occurrence within the section of the source string that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `source`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within the section of `source` that contains the number of elements specified by `count` and that ends at `startIndex`; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int LastIndexOf(string source, char value, int startIndex, int count);

  /// <summary>Searches for the specified character and returns the zero-based index of the last occurrence within the section of the source string that contains the specified number of elements and ends at the specified index using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The character to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `source`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within the section of `source` that contains the number of elements specified by `count` and that ends at `startIndex`, using the specified comparison options; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int LastIndexOf(string source, char value, int startIndex, int count, CompareOptions options);

  /// <summary>Searches for the specified substring and returns the zero-based index of the last occurrence within the entire source string.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within `source`; otherwise, -1.</returns>
  public int LastIndexOf(string source, string value);

  /// <summary>Searches for the specified substring and returns the zero-based index of the last occurrence within the entire source string using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within `source`, using the specified comparison options; otherwise, -1.</returns>
  public int LastIndexOf(string source, string value, CompareOptions options);

  /// <summary>Searches for the specified substring and returns the zero-based index of the last occurrence within the section of the source string that extends from the beginning of the string to the specified index.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within the section of `source` that extends from the beginning of `source` to `startIndex`; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int LastIndexOf(string source, string value, int startIndex);

  /// <summary>Searches for the specified substring and returns the zero-based index of the last occurrence within the section of the source string that extends from the beginning of the string to the specified index using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within the section of `source` that extends from the beginning of `source` to `startIndex`, using the specified comparison options; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int LastIndexOf(string source, string value, int startIndex, CompareOptions options);

  /// <summary>Searches for the specified substring and returns the zero-based index of the last occurrence within the section of the source string that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `source`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within the section of `source` that contains the number of elements specified by `count` and that ends at `startIndex`; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int LastIndexOf(string source, string value, int startIndex, int count);

  /// <summary>Searches for the specified substring and returns the zero-based index of the last occurrence within the section of the source string that contains the specified number of elements and ends at the specified index using the specified `System.Globalization.CompareOptions` value.</summary>
  /// <param name="source">The string to search.</param>
  /// <param name="value">The string to locate within `source`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="options">A value that defines how `source` and `value` should be compared. `options` is either the enumeration value `System.Globalization.CompareOptions.Ordinal`, or a bitwise combination of one or more of the following values: `System.Globalization.CompareOptions.IgnoreCase`, `System.Globalization.CompareOptions.IgnoreSymbols`, `System.Globalization.CompareOptions.IgnoreNonSpace`, `System.Globalization.CompareOptions.IgnoreWidth`, and `System.Globalization.CompareOptions.IgnoreKanaType`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`. -or- `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `source`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `source`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` contains an invalid `System.Globalization.CompareOptions` value.</exception>
  /// <returns>The zero-based index of the last occurrence of `value`, if found, within the section of `source` that contains the number of elements specified by `count` and that ends at `startIndex`, using the specified comparison options; otherwise, -1. Returns `startIndex` if `value` is an ignorable character.</returns>
  public int LastIndexOf(string source, string value, int startIndex, int count, CompareOptions options);

  /// <summary>Returns a string that represents the current `System.Globalization.CompareInfo` object.</summary>
  /// <returns>A string that represents the current `System.Globalization.CompareInfo` object.</returns>
  public string ToString();
}
