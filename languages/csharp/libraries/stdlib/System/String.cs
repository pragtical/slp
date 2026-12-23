/// <summary>Represents text as a sequence of UTF-16 code units.</summary>
public class String {

  /// <summary>Represents the empty string. This field is read-only.</summary>
  public static string Empty;

  /// <summary>Gets the `System.Char` object at a specified position in the current `System.String` object.</summary>
  /// <param name="index">A position in the current string.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is greater than or equal to the length of this object or less than zero.</exception>
  /// <returns>The object at position `index`.</returns>
  public char Chars { get; }

  /// <summary>Gets the number of characters in the current `System.String` object.</summary>
  /// <returns>The number of characters in the current string.</returns>
  public int Length { get; }

  /// <summary>Initializes a new instance of the `System.String` class to the value indicated by a specified pointer to an array of Unicode characters.</summary>
  /// <param name="value">A pointer to a null-terminated array of Unicode characters.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The current process does not have read access to all the addressed characters.</exception>
  /// <exception cref="T:System.ArgumentException">`value` specifies an array that contains an invalid Unicode character, or `value` specifies an address less than 64000.</exception>
  public String(char* value);

  /// <summary>Initializes a new instance of the `System.String` class to the value indicated by a specified pointer to an array of Unicode characters, a starting character position within that array, and a length.</summary>
  /// <param name="value">A pointer to an array of Unicode characters.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <param name="length">The number of characters within `value` to use.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `length` is less than zero, `value` + `startIndex` cause a pointer overflow, or the current process does not have read access to all the addressed characters.</exception>
  /// <exception cref="T:System.ArgumentException">`value` specifies an array that contains an invalid Unicode character, or `value` + `startIndex` specifies an address less than 64000.</exception>
  public String(char* value, int startIndex, int length);

  /// <summary>Initializes a new instance of the `System.String` class to the value indicated by a specified Unicode character repeated a specified number of times.</summary>
  /// <param name="c">A Unicode character.</param>
  /// <param name="count">The number of times `c` occurs.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero.</exception>
  public String(char c, int count);

  /// <summary>Initializes a new instance of the `System.String` class to the Unicode characters indicated in the specified character array.</summary>
  /// <param name="value">An array of Unicode characters.</param>
  public String(char[] value);

  /// <summary>Initializes a new instance of the `System.String` class to the value indicated by an array of Unicode characters, a starting character position within that array, and a length.</summary>
  /// <param name="value">An array of Unicode characters.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <param name="length">The number of characters within `value` to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `length` is less than zero. -or- The sum of `startIndex` and `length` is greater than the number of elements in `value`.</exception>
  public String(char[] value, int startIndex, int length);

  /// <summary>Initializes a new instance of the `System.String` class to the Unicode characters indicated in the specified read-only span.</summary>
  /// <param name="value">A read-only span of Unicode characters.</param>
  public String(ReadOnlySpan<char> value);

  /// <summary>Initializes a new instance of the `System.String` class to the value indicated by a pointer to an array of 8-bit signed integers.</summary>
  /// <param name="value">A pointer to a null-terminated array of 8-bit signed integers. The integers are interpreted using the current system code page encoding on Windows (referred to as CP_ACP) and as UTF-8 encoding on non-Windows.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">A new instance of `System.String` could not be initialized using `value`, assuming `value` is encoded in ANSI.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the new string to initialize, which is determined by the null termination character of `value`, is too large to allocate.</exception>
  /// <exception cref="T:System.AccessViolationException">`value` specifies an invalid address.</exception>
  public String(sbyte* value);

  /// <summary>Initializes a new instance of the `System.String` class to the value indicated by a specified pointer to an array of 8-bit signed integers, a starting position within that array, and a length.</summary>
  /// <param name="value">A pointer to an array of 8-bit signed integers. The integers are interpreted using the current system code page encoding on Windows (referred to as CP_ACP) and as UTF-8 encoding on non-Windows.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <param name="length">The number of sbytes within `value` to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `length` is less than zero. -or- The address specified by `value` + `startIndex` is too large for the current platform; that is, the address calculation overflowed. -or- The length of the new string to initialize is too large to allocate.</exception>
  /// <exception cref="T:System.ArgumentException">The address specified by `value` + `startIndex` is less than 64K. -or- A new instance of `System.String` could not be initialized using `value`, assuming `value` is encoded in ANSI.</exception>
  /// <exception cref="T:System.AccessViolationException">`value`, `startIndex`, and `length` collectively specify an invalid address.</exception>
  public String(sbyte* value, int startIndex, int length);

  /// <summary>Initializes a new instance of the `System.String` class to the value indicated by a specified pointer to an array of 8-bit signed integers, a starting position within that array, a length, and an `System.Text.Encoding` object.</summary>
  /// <param name="value">A pointer to an array of 8-bit signed integers.</param>
  /// <param name="startIndex">The starting position within `value`.</param>
  /// <param name="length">The number of sbytes within `value` to use.</param>
  /// <param name="enc">An object that specifies how the array referenced by `value` is encoded. If `enc` is `null`, ANSI encoding is assumed.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `length` is less than zero. -or- The address specified by `value` + `startIndex` is too large for the current platform; that is, the address calculation overflowed. -or- The length of the new string to initialize is too large to allocate.</exception>
  /// <exception cref="T:System.ArgumentException">The address specified by `value` + `startIndex` is less than 64K. -or- A new instance of `System.String` could not be initialized using `value`, assuming `value` is encoded as specified by `enc`.</exception>
  /// <exception cref="T:System.AccessViolationException">`value`, `startIndex`, and `length` collectively specify an invalid address.</exception>
  public String(sbyte* value, int startIndex, int length, Encoding enc);

  /// <summary>Returns a reference to this instance of `System.String`.</summary>
  /// <returns>This instance of `System.String`.</returns>
  public object Clone();

  /// <summary>Compares substrings of two specified `System.String` objects and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="strA">The first string to use in the comparison.</param>
  /// <param name="indexA">The position of the substring within `strA`.</param>
  /// <param name="strB">The second string to use in the comparison.</param>
  /// <param name="indexB">The position of the substring within `strB`.</param>
  /// <param name="length">The maximum number of characters in the substrings to compare.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`indexA` is greater than `strA`.`System.String.Length`. -or- `indexB` is greater than `strB`.`System.String.Length`. -or- `indexA`, `indexB`, or `length` is negative. -or- Either `indexA` or `indexB` is `null`, and `length` is greater than zero.</exception>
  /// <returns>A 32-bit signed integer indicating the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero`` The substring in `strA` precedes the substring in `strB` in the sort order.```` Zero`` The substrings occur in the same position in the sort order, or `length` is zero.```` Greater than zero`` The substring in `strA` follows the substring in `strB` in the sort order.```</returns>
  public static int Compare(string strA, int indexA, string strB, int indexB, int length);

  /// <summary>Compares substrings of two specified `System.String` objects, ignoring or honoring their case, and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="strA">The first string to use in the comparison.</param>
  /// <param name="indexA">The position of the substring within `strA`.</param>
  /// <param name="strB">The second string to use in the comparison.</param>
  /// <param name="indexB">The position of the substring within `strB`.</param>
  /// <param name="length">The maximum number of characters in the substrings to compare.</param>
  /// <param name="ignoreCase">`true` to ignore case during the comparison; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`indexA` is greater than `strA`.`System.String.Length`. -or- `indexB` is greater than `strB`.`System.String.Length`. -or- `indexA`, `indexB`, or `length` is negative. -or- Either `indexA` or `indexB` is `null`, and `length` is greater than zero.</exception>
  /// <returns>A 32-bit signed integer that indicates the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero`` The substring in `strA` precedes the substring in `strB` in the sort order.```` Zero`` The substrings occur in the same position in the sort order, or `length` is zero.```` Greater than zero`` The substring in `strA` follows the substring in `strB` in the sort order.```</returns>
  public static int Compare(string strA, int indexA, string strB, int indexB, int length, bool ignoreCase);

  /// <summary>Compares substrings of two specified `System.String` objects, ignoring or honoring their case and using culture-specific information to influence the comparison, and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="strA">The first string to use in the comparison.</param>
  /// <param name="indexA">The position of the substring within `strA`.</param>
  /// <param name="strB">The second string to use in the comparison.</param>
  /// <param name="indexB">The position of the substring within `strB`.</param>
  /// <param name="length">The maximum number of characters in the substrings to compare.</param>
  /// <param name="ignoreCase">`true` to ignore case during the comparison; otherwise, `false`.</param>
  /// <param name="culture">An object that supplies culture-specific comparison information. If `culture` is `null`, the current culture is used.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`indexA` is greater than `strA`.`System.String.Length`. -or- `indexB` is greater than `strB`.`System.String.Length`. -or- `indexA`, `indexB`, or `length` is negative. -or- Either `strA` or `strB` is `null`, and `length` is greater than zero.</exception>
  /// <returns>An integer that indicates the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero`` The substring in `strA` precedes the substring in `strB` in the sort order.```` Zero`` The substrings occur in the same position in the sort order, or `length` is zero.```` Greater than zero`` The substring in `strA` follows the substring in `strB` in the sort order.```</returns>
  public static int Compare(string strA, int indexA, string strB, int indexB, int length, bool ignoreCase, CultureInfo culture);

  /// <summary>Compares substrings of two specified `System.String` objects using the specified comparison options and culture-specific information to influence the comparison, and returns an integer that indicates the relationship of the two substrings to each other in the sort order.</summary>
  /// <param name="strA">The first string to use in the comparison.</param>
  /// <param name="indexA">The starting position of the substring within `strA`.</param>
  /// <param name="strB">The second string to use in the comparison.</param>
  /// <param name="indexB">The starting position of the substring within `strB`.</param>
  /// <param name="length">The maximum number of characters in the substrings to compare.</param>
  /// <param name="culture">An object that supplies culture-specific comparison information. If `culture` is `null`, the current culture is used.</param>
  /// <param name="options">Options to use when performing the comparison (such as ignoring case or symbols).</param>
  /// <exception cref="T:System.ArgumentException">`options` is not a `System.Globalization.CompareOptions` value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`indexA` is greater than `strA``.Length`. -or- `indexB` is greater than `strB``.Length`. -or- `indexA`, `indexB`, or `length` is negative. -or- Either `strA` or `strB` is `null`, and `length` is greater than zero.</exception>
  /// <returns>An integer that indicates the lexical relationship between the two substrings, as shown in the following table. ``` Value`` Condition```` Less than zero`` The substring in `strA` precedes the substring in `strB` in the sort order.```` Zero`` The substrings occur in the same position in the sort order, or `length` is zero.```` Greater than zero`` The substring in `strA` follows the substring in `strB` in the sort order.```</returns>
  public static int Compare(string strA, int indexA, string strB, int indexB, int length, CultureInfo culture, CompareOptions options);

  /// <summary>Compares substrings of two specified `System.String` objects using the specified rules, and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="strA">The first string to use in the comparison.</param>
  /// <param name="indexA">The position of the substring within `strA`.</param>
  /// <param name="strB">The second string to use in the comparison.</param>
  /// <param name="indexB">The position of the substring within `strB`.</param>
  /// <param name="length">The maximum number of characters in the substrings to compare.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`indexA` is greater than `strA`.`System.String.Length`. -or- `indexB` is greater than `strB`.`System.String.Length`. -or- `indexA`, `indexB`, or `length` is negative. -or- Either `indexA` or `indexB` is `null`, and `length` is greater than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a `System.StringComparison` value.</exception>
  /// <returns>A 32-bit signed integer that indicates the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero`` The substring in `strA` precedes the substring in `strB` in the sort order.```` Zero`` The substrings occur in the same position in the sort order, or the `length` parameter is zero.```` Greater than zero`` The substring in `strA` follows the substring in `strB` in the sort order.```</returns>
  public static int Compare(string strA, int indexA, string strB, int indexB, int length, StringComparison comparisonType);

  /// <summary>Compares two specified `System.String` objects and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="strA">The first string to compare.</param>
  /// <param name="strB">The second string to compare.</param>
  /// <returns>A 32-bit signed integer that indicates the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero```strA` precedes `strB` in the sort order.```` Zero```strA` occurs in the same position as `strB` in the sort order.```` Greater than zero```strA` follows `strB` in the sort order.```</returns>
  public static int Compare(string strA, string strB);

  /// <summary>Compares two specified `System.String` objects, ignoring or honoring their case, and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="strA">The first string to compare.</param>
  /// <param name="strB">The second string to compare.</param>
  /// <param name="ignoreCase">`true` to ignore case during the comparison; otherwise, `false`.</param>
  /// <returns>A 32-bit signed integer that indicates the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero```strA` precedes `strB` in the sort order.```` Zero```strA` occurs in the same position as `strB` in the sort order.```` Greater than zero```strA` follows `strB` in the sort order.```</returns>
  public static int Compare(string strA, string strB, bool ignoreCase);

  /// <summary>Compares two specified `System.String` objects, ignoring or honoring their case, and using culture-specific information to influence the comparison, and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="strA">The first string to compare.</param>
  /// <param name="strB">The second string to compare.</param>
  /// <param name="ignoreCase">`true` to ignore case during the comparison; otherwise, `false`.</param>
  /// <param name="culture">An object that supplies culture-specific comparison information. If `culture` is `null`, the current culture is used.</param>
  /// <returns>A 32-bit signed integer that indicates the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero```strA` precedes `strB` in the sort order.```` Zero```strA` occurs in the same position as `strB` in the sort order.```` Greater than zero```strA` follows `strB` in the sort order.```</returns>
  public static int Compare(string strA, string strB, bool ignoreCase, CultureInfo culture);

  /// <summary>Compares two specified `System.String` objects using the specified comparison options and culture-specific information to influence the comparison, and returns an integer that indicates the relationship of the two strings to each other in the sort order.</summary>
  /// <param name="strA">The first string to compare.</param>
  /// <param name="strB">The second string to compare.</param>
  /// <param name="culture">The culture that supplies culture-specific comparison information. If `culture` is `null`, the current culture is used.</param>
  /// <param name="options">Options to use when performing the comparison (such as ignoring case or symbols).</param>
  /// <exception cref="T:System.ArgumentException">`options` is not a `System.Globalization.CompareOptions` value.</exception>
  /// <returns>A 32-bit signed integer that indicates the lexical relationship between `strA` and `strB`, as shown in the following table ``` Value`` Condition```` Less than zero```strA` precedes `strB` in the sort order.```` Zero```strA` occurs in the same position as `strB` in the sort order.```` Greater than zero```strA` follows `strB` in the sort order.```</returns>
  public static int Compare(string strA, string strB, CultureInfo culture, CompareOptions options);

  /// <summary>Compares two specified `System.String` objects using the specified rules, and returns an integer that indicates their relative position in the sort order.</summary>
  /// <param name="strA">The first string to compare.</param>
  /// <param name="strB">The second string to compare.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a `System.StringComparison` value.</exception>
  /// <exception cref="T:System.NotSupportedException">`System.StringComparison` is not supported.</exception>
  /// <returns>A 32-bit signed integer that indicates the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero```strA` precedes `strB` in the sort order.```` Zero```strA` is in the same position as `strB` in the sort order.```` Greater than zero```strA` follows `strB` in the sort order.```</returns>
  public static int Compare(string strA, string strB, StringComparison comparisonType);

  /// <summary>Compares substrings of two specified `System.String` objects by evaluating the numeric values of the corresponding `System.Char` objects in each substring.</summary>
  /// <param name="strA">The first string to use in the comparison.</param>
  /// <param name="indexA">The starting index of the substring in `strA`.</param>
  /// <param name="strB">The second string to use in the comparison.</param>
  /// <param name="indexB">The starting index of the substring in `strB`.</param>
  /// <param name="length">The maximum number of characters in the substrings to compare.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`strA` is not `null` and `indexA` is greater than `strA`.`System.String.Length`. -or- `strB` is not `null` and `indexB` is greater than `strB`.`System.String.Length`. -or- `indexA`, `indexB`, or `length` is negative.</exception>
  /// <returns>A 32-bit signed integer that indicates the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero`` The substring in `strA` is less than the substring in `strB`.```` Zero`` The substrings are equal, or `length` is zero.```` Greater than zero`` The substring in `strA` is greater than the substring in `strB`.```</returns>
  public static int CompareOrdinal(string strA, int indexA, string strB, int indexB, int length);

  /// <summary>Compares two specified `System.String` objects by evaluating the numeric values of the corresponding `System.Char` objects in each string.</summary>
  /// <param name="strA">The first string to compare.</param>
  /// <param name="strB">The second string to compare.</param>
  /// <returns>An integer that indicates the lexical relationship between the two comparands. ``` Value`` Condition```` Less than zero```strA` is less than `strB`.```` Zero```strA` and `strB` are equal.```` Greater than zero```strA` is greater than `strB`.```</returns>
  public static int CompareOrdinal(string strA, string strB);

  /// <summary>Compares this instance with a specified `System.Object` and indicates whether this instance precedes, follows, or appears in the same position in the sort order as the specified `System.Object`.</summary>
  /// <param name="value">An object that evaluates to a `System.String`.</param>
  /// <exception cref="T:System.ArgumentException">`value` is not a `System.String`.</exception>
  /// <returns>A 32-bit signed integer that indicates whether this instance precedes, follows, or appears in the same position in the sort order as the `value` parameter. ``` Value`` Condition```` Less than zero`` This instance precedes `value`.```` Zero`` This instance has the same position in the sort order as `value`.```` Greater than zero`` This instance follows `value`. -or- `value` is `null`.```</returns>
  public int CompareTo(object value);

  /// <summary>Compares this instance with a specified `System.String` object and indicates whether this instance precedes, follows, or appears in the same position in the sort order as the specified string.</summary>
  /// <param name="strB">The string to compare with this instance.</param>
  /// <returns>A 32-bit signed integer that indicates whether this instance precedes, follows, or appears in the same position in the sort order as the `strB` parameter. ``` Value`` Condition```` Less than zero`` This instance precedes `strB`.```` Zero`` This instance has the same position in the sort order as `strB`.```` Greater than zero`` This instance follows `strB`. -or- `strB` is `null`.```</returns>
  public int CompareTo(string strB);

  /// <summary>Concatenates the members of a constructed `System.Collections.Generic.IEnumerable` collection of type `System.String`.</summary>
  /// <param name="values">A collection object that implements `System.Collections.Generic.IEnumerable` and whose generic type argument is `System.String`.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <returns>The concatenated strings in `values`, or `System.String.Empty` if `values` is an empty `IEnumerable(Of String)`.</returns>
  public static string Concat(IEnumerable<string> values);

  /// <summary>Creates the string representation of a specified object.</summary>
  /// <param name="arg0">The object to represent, or `null`.</param>
  /// <returns>The string representation of the value of `arg0`, or `System.String.Empty` if `arg0` is `null`.</returns>
  public static string Concat(object arg0);

  /// <summary>Concatenates the string representations of two specified objects.</summary>
  /// <param name="arg0">The first object to concatenate.</param>
  /// <param name="arg1">The second object to concatenate.</param>
  /// <returns>The concatenated string representations of the values of `arg0` and `arg1`.</returns>
  public static string Concat(object arg0, object arg1);

  /// <summary>Concatenates the string representations of three specified objects.</summary>
  /// <param name="arg0">The first object to concatenate.</param>
  /// <param name="arg1">The second object to concatenate.</param>
  /// <param name="arg2">The third object to concatenate.</param>
  /// <returns>The concatenated string representations of the values of `arg0`, `arg1`, and `arg2`.</returns>
  public static string Concat(object arg0, object arg1, object arg2);

  /// <summary>Concatenates the string representations of the elements in a specified `System.Object` array.</summary>
  /// <param name="args">An object array that contains the elements to concatenate.</param>
  /// <exception cref="T:System.ArgumentNullException">`args` is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Out of memory.</exception>
  /// <returns>The concatenated string representations of the values of the elements in `args`.</returns>
  public static string Concat(params object[] args);

  /// <summary>Concatenates the string representations of the elements in a specified span of objects.</summary>
  /// <param name="args">A span of objects that contains the elements to concatenate.</param>
  /// <returns>The concatenated string representations of the values of the elements in `args`.</returns>
  public static string Concat(ReadOnlySpan<object> args);

  /// <summary>Concatenates the string representations of two specified read-only character spans.</summary>
  /// <param name="str0">The first read-only character span to concatenate.</param>
  /// <param name="str1">The second read-only character span to concatenate.</param>
  /// <returns>The concatenated string representations of the values of `str0` and `str1`.</returns>
  public static string Concat(ReadOnlySpan<char> str0, ReadOnlySpan<char> str1);

  /// <summary>Concatenates the string representations of three specified read-only character spans.</summary>
  /// <param name="str0">The first read-only character span to concatenate.</param>
  /// <param name="str1">The second read-only character span to concatenate.</param>
  /// <param name="str2">The third read-only character span to concatenate.</param>
  /// <returns>The concatenated string representations of the values of `str0`, `str1` and `str2`.</returns>
  public static string Concat(ReadOnlySpan<char> str0, ReadOnlySpan<char> str1, ReadOnlySpan<char> str2);

  /// <summary>Concatenates the string representations of four specified read-only character spans.</summary>
  /// <param name="str0">The first read-only character span to concatenate.</param>
  /// <param name="str1">The second read-only character span to concatenate.</param>
  /// <param name="str2">The third read-only character span to concatenate.</param>
  /// <param name="str3">The fourth read-only character span to concatenate.</param>
  /// <returns>The concatenated string representations of the values of `str0`, `str1`, `str2` and `str3`.</returns>
  public static string Concat(ReadOnlySpan<char> str0, ReadOnlySpan<char> str1, ReadOnlySpan<char> str2, ReadOnlySpan<char> str3);

  /// <summary>Concatenates two specified instances of `System.String`.</summary>
  /// <param name="str0">The first string to concatenate.</param>
  /// <param name="str1">The second string to concatenate.</param>
  /// <returns>The concatenation of `str0` and `str1`.</returns>
  public static string Concat(string str0, string str1);

  /// <summary>Concatenates three specified instances of `System.String`.</summary>
  /// <param name="str0">The first string to concatenate.</param>
  /// <param name="str1">The second string to concatenate.</param>
  /// <param name="str2">The third string to concatenate.</param>
  /// <returns>The concatenation of `str0`, `str1`, and `str2`.</returns>
  public static string Concat(string str0, string str1, string str2);

  /// <summary>Concatenates four specified instances of `System.String`.</summary>
  /// <param name="str0">The first string to concatenate.</param>
  /// <param name="str1">The second string to concatenate.</param>
  /// <param name="str2">The third string to concatenate.</param>
  /// <param name="str3">The fourth string to concatenate.</param>
  /// <returns>The concatenation of `str0`, `str1`, `str2`, and `str3`.</returns>
  public static string Concat(string str0, string str1, string str2, string str3);

  /// <summary>Concatenates the elements of a specified `System.String` array.</summary>
  /// <param name="values">An array of string instances.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Out of memory.</exception>
  /// <returns>The concatenated elements of `values`.</returns>
  public static string Concat(params string[] values);

  /// <summary>Concatenates the elements of a specified span of `System.String`.</summary>
  /// <param name="values">A span of `System.String` instances.</param>
  /// <returns>The concatenated elements of `values`.</returns>
  public static string Concat(ReadOnlySpan<string> values);

  /// <summary>Concatenates the members of an `System.Collections.Generic.IEnumerable` implementation.</summary>
  /// <param name="values">A collection object that implements the `System.Collections.Generic.IEnumerable` interface.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <returns>The concatenated members in `values`.</returns>
  public static string Concat<T>(IEnumerable<T> values);

  /// <summary>Returns a value indicating whether a specified character occurs within this string.</summary>
  /// <param name="value">The character to seek.</param>
  /// <returns>`true` if the `value` parameter occurs within this string; otherwise, `false`.</returns>
  public bool Contains(char value);

  /// <summary>Returns a value indicating whether a specified character occurs within this string, using the specified comparison rules.</summary>
  /// <param name="value">The character to seek.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <returns>`true` if the `value` parameter occurs within this string; otherwise, `false`.</returns>
  public bool Contains(char value, StringComparison comparisonType);

  /// <summary>Call `Contains(value)` to obtain a `bool` value.</summary>
  public bool Contains(Rune value);

  /// <summary>Call `Contains(value, comparisonType)` to obtain a `bool` value.</summary>
  public bool Contains(Rune value, StringComparison comparisonType);

  /// <summary>Returns a value indicating whether a specified substring occurs within this string.</summary>
  /// <param name="value">The string to seek.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if the `value` parameter occurs within this string, or if `value` is the empty string (""); otherwise, `false`.</returns>
  public bool Contains(string value);

  /// <summary>Returns a value indicating whether a specified string occurs within this string, using the specified comparison rules.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <returns>`true` if the `value` parameter occurs within this string, or if `value` is the empty string (""); otherwise, `false`.</returns>
  public bool Contains(string value, StringComparison comparisonType);

  /// <summary>Creates a new instance of `System.String` with the same value as a specified `System.String`.</summary>
  /// <param name="str">The string to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <returns>A new string with the same value as `str`.</returns>
  public static string Copy(string str);

  /// <summary>Copies a specified number of characters from a specified position in this instance to a specified position in an array of Unicode characters.</summary>
  /// <param name="sourceIndex">The index of the first character in this instance to copy.</param>
  /// <param name="destination">An array of Unicode characters to which characters in this instance are copied.</param>
  /// <param name="destinationIndex">The index in `destination` at which the copy operation begins.</param>
  /// <param name="count">The number of characters in this instance to copy to `destination`.</param>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sourceIndex`, `destinationIndex`, or `count` is negative -or- `sourceIndex` does not identify a position in the current instance. -or- `destinationIndex` does not identify a valid index in the `destination` array. -or- `count` is greater than the length of the substring from `sourceIndex` to the end of this instance -or- `count` is greater than the length of the subarray from `destinationIndex` to the end of the `destination` array.</exception>
  public void CopyTo(int sourceIndex, char[] destination, int destinationIndex, int count);

  /// <summary>Copies the contents of this string into the destination span.</summary>
  /// <param name="destination">The span into which to copy this string's contents.</param>
  /// <exception cref="T:System.ArgumentException">The destination span is shorter than the source string.</exception>
  public void CopyTo(Span<char> destination);

  /// <summary>Creates a new string by using the specified provider to control the formatting of the specified interpolated string.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="handler">The interpolated string, passed by reference.</param>
  /// <returns>The string that results for formatting the interpolated string using the specified format provider.</returns>
  public static string Create(IFormatProvider provider, ref DefaultInterpolatedStringHandler handler);

  /// <summary>Creates a new string by using the specified provider to control the formatting of the specified interpolated string.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="initialBuffer">The initial buffer that may be used as temporary space as part of the formatting operation. The contents of this buffer may be overwritten.</param>
  /// <param name="handler">The interpolated string, passed by reference.</param>
  /// <returns>The string that results for formatting the interpolated string using the specified format provider.</returns>
  public static string Create(IFormatProvider provider, Span<char> initialBuffer, ref DefaultInterpolatedStringHandler handler);

  /// <summary>Creates a new string with a specific length and initializes it after creation by using the specified callback.</summary>
  /// <param name="length">The length of the string to create.</param>
  /// <param name="state">The element to pass to `action`.</param>
  /// <param name="action">A callback to initialize the string.</param>
  /// <returns>The created string.</returns>
  public static string Create<TState>(int length, TState state, SpanAction<char,TState> action);

  /// <summary>Determines whether the end of this string instance matches the specified character.</summary>
  /// <param name="value">The character to compare to the character at the end of this instance.</param>
  /// <returns>`true` if `value` matches the end of this instance; otherwise, `false`.</returns>
  public bool EndsWith(char value);

  /// <summary>Call `EndsWith(value, comparisonType)` to obtain a `bool` value.</summary>
  public bool EndsWith(char value, StringComparison comparisonType);

  /// <summary>Call `EndsWith(value)` to obtain a `bool` value.</summary>
  public bool EndsWith(Rune value);

  /// <summary>Call `EndsWith(value, comparisonType)` to obtain a `bool` value.</summary>
  public bool EndsWith(Rune value, StringComparison comparisonType);

  /// <summary>Determines whether the end of this string instance matches the specified string.</summary>
  /// <param name="value">The string to compare to the substring at the end of this instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if `value` matches the end of this instance; otherwise, `false`.</returns>
  public bool EndsWith(string value);

  /// <summary>Determines whether the end of this string instance matches the specified string when compared using the specified culture.</summary>
  /// <param name="value">The string to compare to the substring at the end of this instance.</param>
  /// <param name="ignoreCase">`true` to ignore case during the comparison; otherwise, `false`.</param>
  /// <param name="culture">Cultural information that determines how this instance and `value` are compared. If `culture` is `null`, the current culture is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if the `value` parameter matches the end of this string; otherwise, `false`.</returns>
  public bool EndsWith(string value, bool ignoreCase, CultureInfo culture);

  /// <summary>Determines whether the end of this string instance matches the specified string when compared using the specified comparison option.</summary>
  /// <param name="value">The string to compare to the substring at the end of this instance.</param>
  /// <param name="comparisonType">One of the enumeration values that determines how this string and `value` are compared.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a `System.StringComparison` value.</exception>
  /// <returns>`true` if the `value` parameter matches the end of this string; otherwise, `false`.</returns>
  public bool EndsWith(string value, StringComparison comparisonType);

  /// <summary>Returns an enumeration of `System.Text.Rune` from this string.</summary>
  /// <returns>A string rune enumerator.</returns>
  public StringRuneEnumerator EnumerateRunes();

  /// <summary>Determines whether this instance and a specified object, which must also be a `System.String` object, have the same value.</summary>
  /// <param name="obj">The string to compare to this instance.</param>
  /// <returns>`true` if `obj` is a `System.String` and its value is the same as this instance; otherwise, `false`. If `obj` is `null`, the method returns `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether this instance and another specified `System.String` object have the same value.</summary>
  /// <param name="value">The string to compare to this instance.</param>
  /// <returns>`true` if the value of the `value` parameter is the same as the value of this instance; otherwise, `false`. If `value` is `null`, the method returns `false`.</returns>
  public bool Equals(string value);

  /// <summary>Determines whether two specified `System.String` objects have the same value.</summary>
  /// <param name="a">The first string to compare, or `null`.</param>
  /// <param name="b">The second string to compare, or `null`.</param>
  /// <returns>`true` if the value of `a` is the same as the value of `b`; otherwise, `false`. If both `a` and `b` are `null`, the method returns `true`.</returns>
  public static bool Equals(string a, string b);

  /// <summary>Determines whether two specified `System.String` objects have the same value. A parameter specifies the culture, case, and sort rules used in the comparison.</summary>
  /// <param name="a">The first string to compare, or `null`.</param>
  /// <param name="b">The second string to compare, or `null`.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules for the comparison.</param>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a `System.StringComparison` value.</exception>
  /// <returns>`true` if the value of the `a` parameter is equal to the value of the `b` parameter; otherwise, `false`.</returns>
  public static bool Equals(string a, string b, StringComparison comparisonType);

  /// <summary>Determines whether this string and a specified `System.String` object have the same value. A parameter specifies the culture, case, and sort rules used in the comparison.</summary>
  /// <param name="value">The string to compare to this instance.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies how the strings will be compared.</param>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a `System.StringComparison` value.</exception>
  /// <returns>`true` if the value of the `value` parameter is the same as this string; otherwise, `false`.</returns>
  public bool Equals(string value, StringComparison comparisonType);

  /// <summary>Replaces the format item or items in a specified string with the string representation of the corresponding object. A parameter supplies culture-specific formatting information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is not zero.</exception>
  /// <returns>A copy of `format` in which the format item or items have been replaced by the string representation of `arg0`.</returns>
  public static string Format(IFormatProvider provider, string format, object arg0);

  /// <summary>Replaces the format items in a string with the string representation of two specified objects. A parameter supplies culture-specific formatting information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is not zero or one.</exception>
  /// <returns>A copy of `format` in which format items are replaced by the string representations of `arg0` and `arg1`.</returns>
  public static string Format(IFormatProvider provider, string format, object arg0, object arg1);

  /// <summary>Replaces the format items in a string with the string representation of three specified objects. A parameter supplies culture-specific formatting information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <param name="arg2">The third object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than zero, or greater than two.</exception>
  /// <returns>A copy of `format` in which the format items have been replaced by the string representations of `arg0`, `arg1`, and `arg2`.</returns>
  public static string Format(IFormatProvider provider, string format, object arg0, object arg1, object arg2);

  /// <summary>Replaces the format items in a string with the string representations of corresponding objects in a specified array. A parameter supplies culture-specific formatting information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` or `args` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than zero, or greater than or equal to the length of the `args` array.</exception>
  /// <returns>A copy of `format` in which the format items have been replaced by the string representation of the corresponding objects in `args`.</returns>
  public static string Format(IFormatProvider provider, string format, params object[] args);

  /// <summary>Replaces the format items in a string with the string representations of corresponding objects in a specified span. A parameter supplies culture-specific formatting information.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A composite format string.</param>
  /// <param name="args">An object span that contains zero or more objects to format.</param>
  /// <returns>A copy of `format` in which the format items have been replaced by the string representation of the corresponding objects in `args`.</returns>
  public static string Format(IFormatProvider provider, string format, ReadOnlySpan<object> args);

  /// <summary>Replaces the format item or items in a `System.Text.CompositeFormat` with the string representation of the corresponding objects in the specified format.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="args">An array of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` or `args` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>The formatted string.</returns>
  public static string Format(IFormatProvider provider, CompositeFormat format, params object[] args);

  /// <summary>Replaces the format item or items in a `System.Text.CompositeFormat` with the string representation of the corresponding objects in the specified format.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="args">A span of objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>The formatted string.</returns>
  public static string Format(IFormatProvider provider, CompositeFormat format, ReadOnlySpan<object> args);

  /// <summary>Replaces one or more format items in a string with the string representation of a specified object.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format item in `format` is invalid. -or- The index of a format item is not zero.</exception>
  /// <returns>A copy of `format` in which any format items are replaced by the string representation of `arg0`.</returns>
  public static string Format(string format, object arg0);

  /// <summary>Replaces the format items in a string with the string representation of two specified objects.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is not zero or one.</exception>
  /// <returns>A copy of `format` in which format items are replaced by the string representations of `arg0` and `arg1`.</returns>
  public static string Format(string format, object arg0, object arg1);

  /// <summary>Replaces the format items in a string with the string representation of three specified objects.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <param name="arg2">The third object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than zero, or greater than two.</exception>
  /// <returns>A copy of `format` in which the format items have been replaced by the string representations of `arg0`, `arg1`, and `arg2`.</returns>
  public static string Format(string format, object arg0, object arg1, object arg2);

  /// <summary>Replaces the format item in a specified string with the string representation of a corresponding object in a specified array.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` or `args` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`format` is invalid. -or- The index of a format item is less than zero, or greater than or equal to the length of the `args` array.</exception>
  /// <returns>A copy of `format` in which the format items have been replaced by the string representation of the corresponding objects in `args`.</returns>
  public static string Format(string format, params object[] args);

  /// <summary>Replaces the format item in a specified string with the string representation of a corresponding object in a specified span.</summary>
  /// <param name="format">A composite format string.</param>
  /// <param name="args">An object span that contains zero or more objects to format.</param>
  /// <returns>A copy of `format` in which the format items have been replaced by the string representation of the corresponding objects in `args`.</returns>
  public static string Format(string format, ReadOnlySpan<object> args);

  /// <summary>Replaces the format item or items in a `System.Text.CompositeFormat` with the string representation of the corresponding objects in the specified format.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>The formatted string.</returns>
  public static string Format<TArg0>(IFormatProvider provider, CompositeFormat format, TArg0 arg0);

  /// <summary>Replaces the format item or items in a `System.Text.CompositeFormat` with the string representation of the corresponding objects in the specified format.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>The formatted string.</returns>
  public static string Format<TArg0,TArg1>(IFormatProvider provider, CompositeFormat format, TArg0 arg0, TArg1 arg1);

  /// <summary>Replaces the format item or items in a `System.Text.CompositeFormat` with the string representation of the corresponding objects in the specified format.</summary>
  /// <param name="provider">An object that supplies culture-specific formatting information.</param>
  /// <param name="format">A `System.Text.CompositeFormat`.</param>
  /// <param name="arg0">The first object to format.</param>
  /// <param name="arg1">The second object to format.</param>
  /// <param name="arg2">The third object to format.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The index of a format item is greater than or equal to the number of supplied arguments.</exception>
  /// <returns>The formatted string.</returns>
  public static string Format<TArg0,TArg1,TArg2>(IFormatProvider provider, CompositeFormat format, TArg0 arg0, TArg1 arg1, TArg2 arg2);

  /// <summary>Retrieves an object that can iterate through the individual characters in this string.</summary>
  /// <returns>An enumerator object.</returns>
  public CharEnumerator GetEnumerator();

  /// <summary>Returns the hash code for this string.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the hash code for the provided read-only character span.</summary>
  /// <param name="value">A read-only character span.</param>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public static int GetHashCode(ReadOnlySpan<char> value);

  /// <summary>Returns the hash code for the provided read-only character span using the specified rules.</summary>
  /// <param name="value">A read-only character span.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public static int GetHashCode(ReadOnlySpan<char> value, StringComparison comparisonType);

  /// <summary>Returns the hash code for this string using the specified rules.</summary>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules to use in the comparison.</param>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode(StringComparison comparisonType);

  /// <summary>Returns a reference to the element of the string at index zero. This method is intended to support .NET compilers and is not intended to be called by user code.</summary>
  /// <exception cref="T:System.NullReferenceException">The string is null.</exception>
  /// <returns>A reference to the first character in the string, or a reference to the string's null terminator if the string is empty.</returns>
  public char GetPinnableReference();

  /// <summary>Returns the `System.TypeCode` for the `System.String` class.</summary>
  /// <returns>The enumerated constant, `System.TypeCode.String`.</returns>
  public TypeCode GetTypeCode();

  /// <summary>Reports the zero-based index of the first occurrence of the specified Unicode character in this string.</summary>
  /// <param name="value">A Unicode character to seek.</param>
  /// <returns>The zero-based index position of `value` if that character is found, or -1 if it is not.</returns>
  public int IndexOf(char value);

  /// <summary>Reports the zero-based index of the first occurrence of the specified Unicode character in this string. The search starts at a specified character position.</summary>
  /// <param name="value">A Unicode character to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than 0 (zero) or greater than the length of the string.</exception>
  /// <returns>The zero-based index position of `value` from the start of the string if that character is found, or -1 if it is not.</returns>
  public int IndexOf(char value, int startIndex);

  /// <summary>Reports the zero-based index of the first occurrence of the specified character in this instance. The search starts at a specified character position and examines a specified number of character positions.</summary>
  /// <param name="value">A Unicode character to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <param name="count">The number of character positions to examine.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` or `startIndex` is negative. -or- `startIndex` is greater than the length of this string. -or- `count` is greater than the length of this string minus `startIndex`.</exception>
  /// <returns>The zero-based index position of `value` from the start of the string if that character is found, or -1 if it is not.</returns>
  public int IndexOf(char value, int startIndex, int count);

  /// <summary>Reports the zero-based index of the first occurrence of the specified Unicode character in this string. A parameter specifies the type of search to use for the specified character.</summary>
  /// <param name="value">The character to seek.</param>
  /// <param name="comparisonType">An enumeration value that specifies the rules for the search.</param>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a valid `System.StringComparison` value.</exception>
  /// <returns>The zero-based index of `value` if that character is found, or -1 if it is not.</returns>
  public int IndexOf(char value, StringComparison comparisonType);

  /// <summary>Call `IndexOf(value, startIndex, comparisonType)` to obtain a `int` value.</summary>
  public int IndexOf(char value, int startIndex, StringComparison comparisonType);

  /// <summary>Call `IndexOf(value, startIndex, count, comparisonType)` to obtain a `int` value.</summary>
  public int IndexOf(char value, int startIndex, int count, StringComparison comparisonType);

  /// <summary>Reports the zero-based index of the first occurrence of the specified string in this instance.</summary>
  /// <param name="value">The string to seek.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>The zero-based index position of `value` if that string is found, or -1 if it is not. If `value` is `System.String.Empty`, the return value is 0.</returns>
  public int IndexOf(string value);

  /// <summary>Reports the zero-based index of the first occurrence of the specified string in this instance. The search starts at a specified character position.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than 0 (zero) or greater than the length of this string.</exception>
  /// <returns>The zero-based index position of `value` from the start of the current instance if that string is found, or -1 if it is not. If `value` is `System.String.Empty`, the return value is `startIndex`.</returns>
  public int IndexOf(string value, int startIndex);

  /// <summary>Reports the zero-based index of the first occurrence of the specified string in this instance. The search starts at a specified character position and examines a specified number of character positions.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <param name="count">The number of character positions to examine.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` or `startIndex` is negative. -or- `startIndex` is greater than the length of this string. -or- `count` is greater than the length of this string minus `startIndex`.</exception>
  /// <returns>The zero-based index position of `value` from the start of the current instance if that string is found, or -1 if it is not. If `value` is `System.String.Empty`, the return value is `startIndex`.</returns>
  public int IndexOf(string value, int startIndex, int count);

  /// <summary>Reports the zero-based index of the first occurrence of the specified string in the current `System.String` object. Parameters specify the starting search position in the current string, the number of characters in the current string to search, and the type of search to use for the specified string.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <param name="count">The number of character positions to examine.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules for the search.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` or `startIndex` is negative. -or- `startIndex` is greater than the length of this instance. -or- `count` is greater than the length of this string minus `startIndex`.</exception>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a valid `System.StringComparison` value.</exception>
  /// <returns>The zero-based index position of the `value` parameter from the start of the current instance if that string is found, or -1 if it is not. If `value` is `System.String.Empty`, the return value is `startIndex`.</returns>
  public int IndexOf(string value, int startIndex, int count, StringComparison comparisonType);

  /// <summary>Reports the zero-based index of the first occurrence of the specified string in the current `System.String` object. Parameters specify the starting search position in the current string and the type of search to use for the specified string.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules for the search.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than 0 (zero) or greater than the length of this string.</exception>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a valid `System.StringComparison` value.</exception>
  /// <returns>The zero-based index position of the `value` parameter from the start of the current instance if that string is found, or -1 if it is not. If `value` is `System.String.Empty`, the return value is `startIndex`.</returns>
  public int IndexOf(string value, int startIndex, StringComparison comparisonType);

  /// <summary>Reports the zero-based index of the first occurrence of the specified string in the current `System.String` object. A parameter specifies the type of search to use for the specified string.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules for the search.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a valid `System.StringComparison` value.</exception>
  /// <returns>The index position of the `value` parameter if that string is found, or -1 if it is not. If `value` is `System.String.Empty`, the return value is 0.</returns>
  public int IndexOf(string value, StringComparison comparisonType);

  /// <summary>Call `IndexOf(value)` to obtain a `int` value.</summary>
  public int IndexOf(Rune value);

  /// <summary>Call `IndexOf(value, startIndex)` to obtain a `int` value.</summary>
  public int IndexOf(Rune value, int startIndex);

  /// <summary>Call `IndexOf(value, startIndex, count)` to obtain a `int` value.</summary>
  public int IndexOf(Rune value, int startIndex, int count);

  /// <summary>Call `IndexOf(value, comparisonType)` to obtain a `int` value.</summary>
  public int IndexOf(Rune value, StringComparison comparisonType);

  /// <summary>Call `IndexOf(value, startIndex, comparisonType)` to obtain a `int` value.</summary>
  public int IndexOf(Rune value, int startIndex, StringComparison comparisonType);

  /// <summary>Call `IndexOf(value, startIndex, count, comparisonType)` to obtain a `int` value.</summary>
  public int IndexOf(Rune value, int startIndex, int count, StringComparison comparisonType);

  /// <summary>Reports the zero-based index of the first occurrence in this instance of any character in a specified array of Unicode characters.</summary>
  /// <param name="anyOf">A Unicode character array containing one or more characters to seek.</param>
  /// <exception cref="T:System.ArgumentNullException">`anyOf` is `null`.</exception>
  /// <returns>The zero-based index position of the first occurrence in this instance where any character in `anyOf` was found; -1 if no character in `anyOf` was found.</returns>
  public int IndexOfAny(char[] anyOf);

  /// <summary>Reports the zero-based index of the first occurrence in this instance of any character in a specified array of Unicode characters. The search starts at a specified character position.</summary>
  /// <param name="anyOf">A Unicode character array containing one or more characters to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <exception cref="T:System.ArgumentNullException">`anyOf` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is negative. -or- `startIndex` is greater than the number of characters in this instance.</exception>
  /// <returns>The zero-based index position of the first occurrence in this instance where any character in `anyOf` was found; -1 if no character in `anyOf` was found.</returns>
  public int IndexOfAny(char[] anyOf, int startIndex);

  /// <summary>Reports the zero-based index of the first occurrence in this instance of any character in a specified array of Unicode characters. The search starts at a specified character position and examines a specified number of character positions.</summary>
  /// <param name="anyOf">A Unicode character array containing one or more characters to seek.</param>
  /// <param name="startIndex">The search starting position.</param>
  /// <param name="count">The number of character positions to examine.</param>
  /// <exception cref="T:System.ArgumentNullException">`anyOf` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` or `startIndex` is negative. -or- `count` + `startIndex` is greater than the number of characters in this instance.</exception>
  /// <returns>The zero-based index position of the first occurrence in this instance where any character in `anyOf` was found; -1 if no character in `anyOf` was found.</returns>
  public int IndexOfAny(char[] anyOf, int startIndex, int count);

  /// <summary>Returns a new string in which a specified string is inserted at a specified index position in this instance.</summary>
  /// <param name="startIndex">The zero-based index position of the insertion.</param>
  /// <param name="value">The string to insert.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is negative or greater than the length of this instance.</exception>
  /// <returns>A new string that is equivalent to this instance, but with `value` inserted at position `startIndex`.</returns>
  public string Insert(int startIndex, string value);

  /// <summary>Retrieves the system's reference to the specified `System.String`.</summary>
  /// <param name="str">A string to search for in the intern pool.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <returns>The system's reference to `str`, if it is interned; otherwise, a new reference to a string with the value of `str`.</returns>
  public static string Intern(string str);

  /// <summary>Retrieves a reference to a specified `System.String`.</summary>
  /// <param name="str">The string to search for in the intern pool.</param>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  /// <returns>A reference to `str` if it is in the common language runtime intern pool; otherwise, `null`.</returns>
  public static string IsInterned(string str);

  /// <summary>Indicates whether this string is in Unicode normalization form C.</summary>
  /// <exception cref="T:System.ArgumentException">The current instance contains invalid Unicode characters.</exception>
  /// <returns>`true` if this string is in normalization form C; otherwise, `false`.</returns>
  public bool IsNormalized();

  /// <summary>Indicates whether this string is in the specified Unicode normalization form.</summary>
  /// <param name="normalizationForm">A Unicode normalization form.</param>
  /// <exception cref="T:System.ArgumentException">The current instance contains invalid Unicode characters.</exception>
  /// <returns>`true` if this string is in the normalization form specified by the `normalizationForm` parameter; otherwise, `false`.</returns>
  public bool IsNormalized(NormalizationForm normalizationForm);

  /// <summary>Indicates whether the specified string is `null` or an empty string ("").</summary>
  /// <param name="value">The string to test.</param>
  /// <returns>`true` if the `value` parameter is `null` or an empty string (""); otherwise, `false`.</returns>
  public static bool IsNullOrEmpty(string value);

  /// <summary>Indicates whether a specified string is `null`, empty, or consists only of white-space characters.</summary>
  /// <param name="value">The string to test.</param>
  /// <returns>`true` if the `value` parameter is `null` or `System.String.Empty`, or if `value` consists exclusively of white-space characters.</returns>
  public static bool IsNullOrWhiteSpace(string value);

  /// <summary>Concatenates the string representations of an array of objects, using the specified separator between each member.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the returned string only if `values` has more than one element.</param>
  /// <param name="values">An array of objects whose string representations will be concatenated.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The length of the resulting string overflows the maximum allowed length (`System.Int32.MaxValue`).</exception>
  /// <returns>A string that consists of the elements of `values` delimited by the `separator` character. -or- `System.String.Empty` if `values` has zero elements.</returns>
  public static string Join(char separator, params object[] values);

  /// <summary>Concatenates the string representations of a span of objects, using the specified separator between each member.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the returned string only if value has more than one element.</param>
  /// <param name="values">A span of objects whose string representations will be concatenated.</param>
  /// <returns>A string that consists of the elements of `values` delimited by the `separator` character. -or- `System.String.Empty` if `values` has zero elements.</returns>
  public static string Join(char separator, ReadOnlySpan<object> values);

  /// <summary>Concatenates an array of strings, using the specified separator between each member.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the returned string only if `value` has more than one element.</param>
  /// <param name="value">An array of strings to concatenate.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The length of the resulting string overflows the maximum allowed length (`System.Int32.MaxValue`).</exception>
  /// <returns>A string that consists of the elements of `value` delimited by the `separator` character. -or- `System.String.Empty` if `value` has zero elements.</returns>
  public static string Join(char separator, params string[] value);

  /// <summary>Concatenates a span of strings, using the specified separator between each member.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the returned string only if `value` has more than one element.</param>
  /// <param name="value">A span that contains the elements to concatenate.</param>
  /// <returns>A string that consists of the elements of `value` delimited by the `separator` string. -or- `System.String.Empty` if `value` has zero elements.</returns>
  public static string Join(char separator, ReadOnlySpan<string> value);

  /// <summary>Concatenates an array of strings, using the specified separator between each member, starting with the element in `value` located at the `startIndex` position, and concatenating up to `count` elements.</summary>
  /// <param name="separator">Concatenates an array of strings, using the specified separator between each member, starting with the element located at the specified index and including a specified number of elements.</param>
  /// <param name="value">An array of strings to concatenate.</param>
  /// <param name="startIndex">The first item in `value` to concatenate.</param>
  /// <param name="count">The number of elements from `value` to concatenate, starting with the element in the `startIndex` position.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `count` are negative. -or- `startIndex` is greater than the length of `value` - `count`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The length of the resulting string overflows the maximum allowed length (`System.Int32.MaxValue`).</exception>
  /// <returns>A string that consists of `count` elements of `value` starting at `startIndex` delimited by the `separator` character. -or- `System.String.Empty` if `count` is zero.</returns>
  public static string Join(char separator, string[] value, int startIndex, int count);

  /// <summary>Concatenates the members of a constructed `System.Collections.Generic.IEnumerable` collection of type `System.String`, using the specified separator between each member.</summary>
  /// <param name="separator">The string to use as a separator.`separator` is included in the returned string only if `values` has more than one element.</param>
  /// <param name="values">A collection that contains the strings to concatenate.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The length of the resulting string overflows the maximum allowed length (`System.Int32.MaxValue`).</exception>
  /// <returns>A string that consists of the elements of `values` delimited by the `separator` string. -or- `System.String.Empty` if `values` has zero elements.</returns>
  public static string Join(string separator, IEnumerable<string> values);

  /// <summary>Concatenates the elements of an object array, using the specified separator between each element.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the returned string only if `values` has more than one element.</param>
  /// <param name="values">An array that contains the elements to concatenate.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The length of the resulting string overflows the maximum allowed length (`System.Int32.MaxValue`).</exception>
  /// <returns>A string that consists of the elements of `values` delimited by the `separator` string. -or- `System.String.Empty` if `values` has zero elements. -or- .NET Framework only: `System.String.Empty` if the first element of `values` is `null`.</returns>
  public static string Join(string separator, params object[] values);

  /// <summary>Concatenates the string representations of a span of objects, using the specified separator between each member.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the returned string only if `values` has more than one element.</param>
  /// <param name="values">A span of objects whose string representations will be concatenated.</param>
  /// <returns>A string that consists of the elements of `values` delimited by the `separator` string. -or- `System.String.Empty` if `values` has zero elements.</returns>
  public static string Join(string separator, ReadOnlySpan<object> values);

  /// <summary>Concatenates all the elements of a string array, using the specified separator between each element.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the returned string only if `value` has more than one element.</param>
  /// <param name="value">An array that contains the elements to concatenate.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The length of the resulting string overflows the maximum allowed length (`System.Int32.MaxValue`).</exception>
  /// <returns>A string that consists of the elements in `value` delimited by the `separator` string. -or- `System.String.Empty` if `value` has zero elements.</returns>
  public static string Join(string separator, params string[] value);

  /// <summary>Concatenates a span of strings, using the specified separator between each member.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the returned string only if `value` has more than one element.</param>
  /// <param name="value">A span that contains the elements to concatenate.</param>
  /// <returns>A string that consists of the elements of `value` delimited by the `separator` string. -or- `System.String.Empty` if `value` has zero elements.</returns>
  public static string Join(string separator, ReadOnlySpan<string> value);

  /// <summary>Concatenates the specified elements of a string array, using the specified separator between each element.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the returned string only if `value` has more than one element.</param>
  /// <param name="value">An array that contains the elements to concatenate.</param>
  /// <param name="startIndex">The first element in `value` to use.</param>
  /// <param name="count">The number of elements of `value` to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `count` is less than 0. -or- `startIndex` plus `count` is greater than the number of elements in `value`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">Out of memory.</exception>
  /// <returns>A string that consists of `count` elements of `value` starting at `startIndex` delimited by the `separator` character. -or- `System.String.Empty` if `count` is zero.</returns>
  public static string Join(string separator, string[] value, int startIndex, int count);

  /// <summary>Concatenates the members of a collection, using the specified separator between each member.</summary>
  /// <param name="separator">The character to use as a separator. `separator` is included in the returned string only if `values` has more than one element.</param>
  /// <param name="values">A collection that contains the objects to concatenate.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The length of the resulting string overflows the maximum allowed length (`System.Int32.MaxValue`).</exception>
  /// <returns>A string that consists of the members of `values` delimited by the `separator` character. -or- `System.String.Empty` if `values` has no elements.</returns>
  public static string Join<T>(char separator, IEnumerable<T> values);

  /// <summary>Concatenates the members of a collection, using the specified separator between each member.</summary>
  /// <param name="separator">The string to use as a separator. `separator` is included in the returned string only if `values` has more than one element.</param>
  /// <param name="values">A collection that contains the objects to concatenate.</param>
  /// <exception cref="T:System.ArgumentNullException">`values` is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The length of the resulting string overflows the maximum allowed length (`System.Int32.MaxValue`).</exception>
  /// <returns>A string that consists of the elements of `values` delimited by the `separator` string. -or- `System.String.Empty` if `values` has no elements.</returns>
  public static string Join<T>(string separator, IEnumerable<T> values);

  /// <summary>Reports the zero-based index position of the last occurrence of a specified Unicode character within this instance.</summary>
  /// <param name="value">The Unicode character to seek.</param>
  /// <returns>The zero-based index position of `value` if that character is found, or -1 if it is not.</returns>
  public int LastIndexOf(char value);

  /// <summary>Reports the zero-based index position of the last occurrence of a specified Unicode character within this instance. The search starts at a specified character position and proceeds backward toward the beginning of the string.</summary>
  /// <param name="value">The Unicode character to seek.</param>
  /// <param name="startIndex">The starting position of the search. The search proceeds from `startIndex` toward the beginning of this instance.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The current instance does not equal `System.String.Empty`, and `startIndex` is less than zero or greater than or equal to the length of this instance.</exception>
  /// <returns>The zero-based index position of `value` if that character is found, or -1 if it is not found or if the current instance equals `System.String.Empty`.</returns>
  public int LastIndexOf(char value, int startIndex);

  /// <summary>Reports the zero-based index position of the last occurrence of the specified Unicode character in a substring within this instance. The search starts at a specified character position and proceeds backward toward the beginning of the string for a specified number of character positions.</summary>
  /// <param name="value">The Unicode character to seek.</param>
  /// <param name="startIndex">The starting position of the search. The search proceeds from `startIndex` toward the beginning of this instance.</param>
  /// <param name="count">The number of character positions to examine.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The current instance does not equal `System.String.Empty`, and `startIndex` is less than zero or greater than or equal to the length of this instance. -or- The current instance does not equal `System.String.Empty`, and `startIndex` - `count` + 1 is less than zero.</exception>
  /// <returns>The zero-based index position of `value` if that character is found, or -1 if it is not found or if the current instance equals `System.String.Empty`.</returns>
  public int LastIndexOf(char value, int startIndex, int count);

  /// <summary>Call `LastIndexOf(value, comparisonType)` to obtain a `int` value.</summary>
  public int LastIndexOf(char value, StringComparison comparisonType);

  /// <summary>Call `LastIndexOf(value, startIndex, comparisonType)` to obtain a `int` value.</summary>
  public int LastIndexOf(char value, int startIndex, StringComparison comparisonType);

  /// <summary>Call `LastIndexOf(value, startIndex, count, comparisonType)` to obtain a `int` value.</summary>
  public int LastIndexOf(char value, int startIndex, int count, StringComparison comparisonType);

  /// <summary>Reports the zero-based index position of the last occurrence of a specified string within this instance.</summary>
  /// <param name="value">The string to seek.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>The zero-based starting index position of `value` if that string is found, or -1 if it is not.</returns>
  public int LastIndexOf(string value);

  /// <summary>Reports the zero-based index position of the last occurrence of a specified string within this instance. The search starts at a specified character position and proceeds backward toward the beginning of the string.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="startIndex">The search starting position. The search proceeds from `startIndex` toward the beginning of this instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The current instance does not equal `System.String.Empty`, and `startIndex` is less than zero or greater than the length of the current instance. -or- The current instance equals `System.String.Empty`, and `startIndex` is less than -1 or greater than zero.</exception>
  /// <returns>The zero-based starting index position of `value` if that string is found, or -1 if it is not found or if the current instance equals `System.String.Empty`.</returns>
  public int LastIndexOf(string value, int startIndex);

  /// <summary>Reports the zero-based index position of the last occurrence of a specified string within this instance. The search starts at a specified character position and proceeds backward toward the beginning of the string for a specified number of character positions.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="startIndex">The search starting position. The search proceeds from `startIndex` toward the beginning of this instance.</param>
  /// <param name="count">The number of character positions to examine.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is negative. -or- The current instance does not equal `System.String.Empty`, and `startIndex` is negative. -or- The current instance does not equal `System.String.Empty`, and `startIndex` is greater than the length of this instance. -or- The current instance does not equal `System.String.Empty`, and `startIndex` - `count`+ 1 specifies a position that is not within this instance. -or- The current instance equals `System.String.Empty` and `startIndex` is less than -1 or greater than zero. -or- The current instance equals `System.String.Empty` and `count` is greater than 1.</exception>
  /// <returns>The zero-based starting index position of `value` if that string is found, or -1 if it is not found or if the current instance equals `System.String.Empty`.</returns>
  public int LastIndexOf(string value, int startIndex, int count);

  /// <summary>Reports the zero-based index position of the last occurrence of a specified string within this instance. The search starts at a specified character position and proceeds backward toward the beginning of the string for the specified number of character positions. A parameter specifies the type of comparison to perform when searching for the specified string.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="startIndex">The search starting position. The search proceeds from `startIndex` toward the beginning of this instance.</param>
  /// <param name="count">The number of character positions to examine.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules for the search.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is negative. -or- The current instance does not equal `System.String.Empty`, and `startIndex` is negative. -or- The current instance does not equal `System.String.Empty`, and `startIndex` is greater than the length of this instance. -or- The current instance does not equal `System.String.Empty`, and `startIndex` + 1 - `count` specifies a position that is not within this instance. -or- The current instance equals `System.String.Empty` and `startIndex` is less than -1 or greater than zero. -or- The current instance equals `System.String.Empty` and `count` is greater than 1.</exception>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a valid `System.StringComparison` value.</exception>
  /// <returns>The zero-based starting index position of the `value` parameter if that string is found, or -1 if it is not found or if the current instance equals `System.String.Empty`.</returns>
  public int LastIndexOf(string value, int startIndex, int count, StringComparison comparisonType);

  /// <summary>Reports the zero-based index of the last occurrence of a specified string within the current `System.String` object. The search starts at a specified character position and proceeds backward toward the beginning of the string. A parameter specifies the type of comparison to perform when searching for the specified string.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="startIndex">The search starting position. The search proceeds from `startIndex` toward the beginning of this instance.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules for the search.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The current instance does not equal `System.String.Empty`, and `startIndex` is less than zero or greater than the length of the current instance. -or- The current instance equals `System.String.Empty`, and `startIndex` is less than -1 or greater than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a valid `System.StringComparison` value.</exception>
  /// <returns>The zero-based starting index position of the `value` parameter if that string is found, or -1 if it is not found or if the current instance equals `System.String.Empty`.</returns>
  public int LastIndexOf(string value, int startIndex, StringComparison comparisonType);

  /// <summary>Reports the zero-based index of the last occurrence of a specified string within the current `System.String` object. A parameter specifies the type of search to use for the specified string.</summary>
  /// <param name="value">The string to seek.</param>
  /// <param name="comparisonType">One of the enumeration values that specifies the rules for the search.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a valid `System.StringComparison` value.</exception>
  /// <returns>The zero-based starting index position of the `value` parameter if that string is found, or -1 if it is not.</returns>
  public int LastIndexOf(string value, StringComparison comparisonType);

  /// <summary>Call `LastIndexOf(value)` to obtain a `int` value.</summary>
  public int LastIndexOf(Rune value);

  /// <summary>Call `LastIndexOf(value, startIndex)` to obtain a `int` value.</summary>
  public int LastIndexOf(Rune value, int startIndex);

  /// <summary>Call `LastIndexOf(value, startIndex, count)` to obtain a `int` value.</summary>
  public int LastIndexOf(Rune value, int startIndex, int count);

  /// <summary>Call `LastIndexOf(value, comparisonType)` to obtain a `int` value.</summary>
  public int LastIndexOf(Rune value, StringComparison comparisonType);

  /// <summary>Call `LastIndexOf(value, startIndex, comparisonType)` to obtain a `int` value.</summary>
  public int LastIndexOf(Rune value, int startIndex, StringComparison comparisonType);

  /// <summary>Call `LastIndexOf(value, startIndex, count, comparisonType)` to obtain a `int` value.</summary>
  public int LastIndexOf(Rune value, int startIndex, int count, StringComparison comparisonType);

  /// <summary>Reports the zero-based index position of the last occurrence in this instance of one or more characters specified in a Unicode array.</summary>
  /// <param name="anyOf">A Unicode character array containing one or more characters to seek.</param>
  /// <exception cref="T:System.ArgumentNullException">`anyOf` is `null`.</exception>
  /// <returns>The index position of the last occurrence in this instance where any character in `anyOf` was found; -1 if no character in `anyOf` was found.</returns>
  public int LastIndexOfAny(char[] anyOf);

  /// <summary>Reports the zero-based index position of the last occurrence in this instance of one or more characters specified in a Unicode array. The search starts at a specified character position and proceeds backward toward the beginning of the string.</summary>
  /// <param name="anyOf">A Unicode character array containing one or more characters to seek.</param>
  /// <param name="startIndex">The search starting position. The search proceeds from `startIndex` toward the beginning of this instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`anyOf` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The current instance does not equal `System.String.Empty`, and `startIndex` specifies a position that is not within this instance.</exception>
  /// <returns>The index position of the last occurrence in this instance where any character in `anyOf` was found; -1 if no character in `anyOf` was found or if the current instance equals `System.String.Empty`.</returns>
  public int LastIndexOfAny(char[] anyOf, int startIndex);

  /// <summary>Reports the zero-based index position of the last occurrence in this instance of one or more characters specified in a Unicode array. The search starts at a specified character position and proceeds backward toward the beginning of the string for a specified number of character positions.</summary>
  /// <param name="anyOf">A Unicode character array containing one or more characters to seek.</param>
  /// <param name="startIndex">The search starting position. The search proceeds from `startIndex` toward the beginning of this instance.</param>
  /// <param name="count">The number of character positions to examine.</param>
  /// <exception cref="T:System.ArgumentNullException">`anyOf` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The current instance does not equal `System.String.Empty`, and `count` or `startIndex` is negative. -or- The current instance does not equal `System.String.Empty`, and `startIndex` minus `count` + 1 is less than zero.</exception>
  /// <returns>The index position of the last occurrence in this instance where any character in `anyOf` was found; -1 if no character in `anyOf` was found or if the current instance equals `System.String.Empty`.</returns>
  public int LastIndexOfAny(char[] anyOf, int startIndex, int count);

  /// <summary>Returns a new string whose textual value is the same as this string, but whose binary representation is in Unicode normalization form C.</summary>
  /// <exception cref="T:System.ArgumentException">The current instance contains invalid Unicode characters.</exception>
  /// <returns>A new, normalized string whose textual value is the same as this string, but whose binary representation is in normalization form C.</returns>
  public string Normalize();

  /// <summary>Returns a new string whose textual value is the same as this string, but whose binary representation is in the specified Unicode normalization form.</summary>
  /// <param name="normalizationForm">A Unicode normalization form.</param>
  /// <exception cref="T:System.ArgumentException">The current instance contains invalid Unicode characters.</exception>
  /// <returns>A new string whose textual value is the same as this string, but whose binary representation is in the normalization form specified by the `normalizationForm` parameter.</returns>
  public string Normalize(NormalizationForm normalizationForm);

  /// <summary>Returns a new string that right-aligns the characters in this instance by padding them with spaces on the left, for a specified total length.</summary>
  /// <param name="totalWidth">The number of characters in the resulting string, equal to the number of original characters plus any additional padding characters.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`totalWidth` is less than zero.</exception>
  /// <returns>A new string that is equivalent to this instance, but right-aligned and padded on the left with as many spaces as needed to create a length of `totalWidth`. However, if `totalWidth` is less than the length of this instance, the method returns a reference to the existing instance. If `totalWidth` is equal to the length of this instance, the method returns a new string that is identical to this instance.</returns>
  public string PadLeft(int totalWidth);

  /// <summary>Returns a new string that right-aligns the characters in this instance by padding them on the left with a specified Unicode character, for a specified total length.</summary>
  /// <param name="totalWidth">The number of characters in the resulting string, equal to the number of original characters plus any additional padding characters.</param>
  /// <param name="paddingChar">A Unicode padding character.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`totalWidth` is less than zero.</exception>
  /// <returns>A new string that is equivalent to this instance, but right-aligned and padded on the left with as many `paddingChar` characters as needed to create a length of `totalWidth`. However, if `totalWidth` is less than the length of this instance, the method returns a reference to the existing instance. If `totalWidth` is equal to the length of this instance, the method returns a new string that is identical to this instance.</returns>
  public string PadLeft(int totalWidth, char paddingChar);

  /// <summary>Returns a new string that left-aligns the characters in this string by padding them with spaces on the right, for a specified total length.</summary>
  /// <param name="totalWidth">The number of characters in the resulting string, equal to the number of original characters plus any additional padding characters.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`totalWidth` is less than zero.</exception>
  /// <returns>A new string that is equivalent to this instance, but left-aligned and padded on the right with as many spaces as needed to create a length of `totalWidth`. However, if `totalWidth` is less than the length of this instance, the method returns a reference to the existing instance. If `totalWidth` is equal to the length of this instance, the method returns a new string that is identical to this instance.</returns>
  public string PadRight(int totalWidth);

  /// <summary>Returns a new string that left-aligns the characters in this string by padding them on the right with a specified Unicode character, for a specified total length.</summary>
  /// <param name="totalWidth">The number of characters in the resulting string, equal to the number of original characters plus any additional padding characters.</param>
  /// <param name="paddingChar">A Unicode padding character.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`totalWidth` is less than zero.</exception>
  /// <returns>A new string that is equivalent to this instance, but left-aligned and padded on the right with as many `paddingChar` characters as needed to create a length of `totalWidth`. However, if `totalWidth` is less than the length of this instance, the method returns a reference to the existing instance. If `totalWidth` is equal to the length of this instance, the method returns a new string that is identical to this instance.</returns>
  public string PadRight(int totalWidth, char paddingChar);

  /// <summary>Returns a new string in which all the characters in the current instance, beginning at a specified position and continuing through the last position, have been deleted.</summary>
  /// <param name="startIndex">The zero-based position to begin deleting characters.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero. -or- `startIndex` is greater than the length of this instance.</exception>
  /// <returns>A new string that is equivalent to this string except for the removed characters.</returns>
  public string Remove(int startIndex);

  /// <summary>Returns a new string in which a specified number of characters in the current instance beginning at a specified position have been deleted.</summary>
  /// <param name="startIndex">The zero-based position to begin deleting characters.</param>
  /// <param name="count">The number of characters to delete.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Either `startIndex` or `count` is less than zero. -or- `startIndex` plus `count` specify a position outside this instance.</exception>
  /// <returns>A new string that is equivalent to this instance except for the removed characters.</returns>
  public string Remove(int startIndex, int count);

  /// <summary>Returns a new string in which all occurrences of a specified Unicode character in this instance are replaced with another specified Unicode character.</summary>
  /// <param name="oldChar">The Unicode character to be replaced.</param>
  /// <param name="newChar">The Unicode character to replace all occurrences of `oldChar`.</param>
  /// <returns>A string that is equivalent to this instance except that all instances of `oldChar` are replaced with `newChar`. If `oldChar` is not found in the current instance, the method returns the current instance unchanged.</returns>
  public string Replace(char oldChar, char newChar);

  /// <summary>Call `Replace(oldRune, newRune)` to obtain a `string` value.</summary>
  public string Replace(Rune oldRune, Rune newRune);

  /// <summary>Returns a new string in which all occurrences of a specified string in the current instance are replaced with another specified string.</summary>
  /// <param name="oldValue">The string to be replaced.</param>
  /// <param name="newValue">The string to replace all occurrences of `oldValue`.</param>
  /// <exception cref="T:System.ArgumentNullException">`oldValue` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`oldValue` is the empty string ("").</exception>
  /// <returns>A string that is equivalent to the current string except that all instances of `oldValue` are replaced with `newValue`. If `oldValue` is not found in the current instance, the method returns the current instance unchanged.</returns>
  public string Replace(string oldValue, string newValue);

  /// <summary>Returns a new string in which all occurrences of a specified string in the current instance are replaced with another specified string, using the provided culture and case sensitivity.</summary>
  /// <param name="oldValue">The string to be replaced.</param>
  /// <param name="newValue">The string to replace all occurrences of `oldValue`.</param>
  /// <param name="ignoreCase">`true` to ignore casing when comparing; `false` otherwise.</param>
  /// <param name="culture">The culture to use when comparing. If `culture` is `null`, the current culture is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`oldValue` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`oldValue` is the empty string ("").</exception>
  /// <returns>A string that is equivalent to the current string except that all instances of `oldValue` are replaced with `newValue`. If `oldValue` is not found in the current instance, the method returns the current instance unchanged.</returns>
  public string Replace(string oldValue, string newValue, bool ignoreCase, CultureInfo culture);

  /// <summary>Returns a new string in which all occurrences of a specified string in the current instance are replaced with another specified string, using the provided comparison type.</summary>
  /// <param name="oldValue">The string to be replaced.</param>
  /// <param name="newValue">The string to replace all occurrences of `oldValue`.</param>
  /// <param name="comparisonType">One of the enumeration values that determines how `oldValue` is searched within this instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`oldValue` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`oldValue` is the empty string ("").</exception>
  /// <returns>A string that is equivalent to the current string except that all instances of `oldValue` are replaced with `newValue`. If `oldValue` is not found in the current instance, the method returns the current instance unchanged.</returns>
  public string Replace(string oldValue, string newValue, StringComparison comparisonType);

  /// <summary>Replaces all newline sequences in the current string with `System.Environment.NewLine`.</summary>
  /// <returns>A string whose contents match the current string, but with all newline sequences replaced with `System.Environment.NewLine`.</returns>
  public string ReplaceLineEndings();

  /// <summary>Replaces all newline sequences in the current string with `replacementText`.</summary>
  /// <param name="replacementText">The text to use as replacement.</param>
  /// <returns>A string whose contents match the current string, but with all newline sequences replaced with `replacementText`.</returns>
  public string ReplaceLineEndings(string replacementText);

  /// <summary>Splits a string into a maximum number of substrings based on the provided character separator, optionally omitting empty substrings from the result.</summary>
  /// <param name="separator">A character that delimits the substrings in this instance.</param>
  /// <param name="count">The maximum number of elements expected in the array.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim substrings and include empty substrings.</param>
  /// <returns>An array that contains at most `count` substrings from this instance that are delimited by `separator`.</returns>
  public string[] Split(char separator, int count, StringSplitOptions options = 0);

  /// <summary>Splits a string into substrings based on a specified delimiting character and, optionally, options.</summary>
  /// <param name="separator">A character that delimits the substrings in this string.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim substrings and include empty substrings.</param>
  /// <returns>An array whose elements contain the substrings from this instance that are delimited by `separator`.</returns>
  public string[] Split(char separator, StringSplitOptions options = 0);

  /// <summary>Call `Split(separator, count, options)` to obtain a `string[]` value.</summary>
  public string[] Split(Rune separator, int count, StringSplitOptions options = 0);

  /// <summary>Call `Split(separator, options)` to obtain a `string[]` value.</summary>
  public string[] Split(Rune separator, StringSplitOptions options = 0);

  /// <summary>Splits a string into substrings based on specified delimiting characters.</summary>
  /// <param name="separator">An array of delimiting characters, an empty array that contains no delimiters, or `null`.</param>
  /// <returns>An array whose elements contain the substrings from this instance that are delimited by one or more characters in `separator`. For more information, see the Remarks section.</returns>
  public string[] Split(params char[] separator);

  /// <summary>Splits a string into substrings based on specified delimiting characters.</summary>
  /// <param name="separator">A span of delimiting characters, or an empty span that contains no delimiters.</param>
  /// <returns>An array whose elements contain the substrings from this instance that are delimited by one or more characters in `separator`.</returns>
  public string[] Split(ReadOnlySpan<char> separator);

  /// <summary>Splits a string into a maximum number of substrings based on specified delimiting characters.</summary>
  /// <param name="separator">An array of characters that delimit the substrings in this string, an empty array that contains no delimiters, or `null`.</param>
  /// <param name="count">The maximum number of substrings to return.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is negative.</exception>
  /// <returns>An array whose elements contain the substrings in this instance that are delimited by one or more characters in `separator`. For more information, see the Remarks section.</returns>
  public string[] Split(char[] separator, int count);

  /// <summary>Splits a string into a maximum number of substrings based on specified delimiting characters and, optionally, options.</summary>
  /// <param name="separator">An array of characters that delimit the substrings in this string, an empty array that contains no delimiters, or `null`.</param>
  /// <param name="count">The maximum number of substrings to return.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim substrings and include empty substrings.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">`options` is not one of the `System.StringSplitOptions` values.</exception>
  /// <returns>An array that contains the substrings in this string that are delimited by one or more characters in `separator`. For more information, see the Remarks section.</returns>
  public string[] Split(char[] separator, int count, StringSplitOptions options);

  /// <summary>Splits a string into substrings based on specified delimiting characters and options.</summary>
  /// <param name="separator">An array of characters that delimit the substrings in this string, an empty array that contains no delimiters, or `null`.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim substrings and include empty substrings.</param>
  /// <exception cref="T:System.ArgumentException">`options` is not one of the `System.StringSplitOptions` values.</exception>
  /// <returns>An array whose elements contain the substrings in this string that are delimited by one or more characters in `separator`. For more information, see the Remarks section.</returns>
  public string[] Split(char[] separator, StringSplitOptions options);

  /// <summary>Splits a string into a maximum number of substrings based on a specified delimiting string and, optionally, options.</summary>
  /// <param name="separator">A string that delimits the substrings in this instance.</param>
  /// <param name="count">The maximum number of elements expected in the array.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim substrings and include empty substrings.</param>
  /// <returns>An array that contains at most `count` substrings from this instance that are delimited by `separator`.</returns>
  public string[] Split(string separator, int count, StringSplitOptions options = 0);

  /// <summary>Splits a string into substrings that are based on the provided string separator.</summary>
  /// <param name="separator">A string that delimits the substrings in this string.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim substrings and include empty substrings.</param>
  /// <returns>An array whose elements contain the substrings from this instance that are delimited by `separator`.</returns>
  public string[] Split(string separator, StringSplitOptions options = 0);

  /// <summary>Splits a string into a maximum number of substrings based on specified delimiting strings and, optionally, options.</summary>
  /// <param name="separator">The strings that delimit the substrings in this string, an empty array that contains no delimiters, or `null`.</param>
  /// <param name="count">The maximum number of substrings to return.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim substrings and include empty substrings.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">`options` is not one of the `System.StringSplitOptions` values.</exception>
  /// <returns>An array whose elements contain the substrings in this string that are delimited by one or more strings in `separator`. For more information, see the Remarks section.</returns>
  public string[] Split(string[] separator, int count, StringSplitOptions options);

  /// <summary>Splits a string into substrings based on a specified delimiting string and, optionally, options.</summary>
  /// <param name="separator">An array of strings that delimit the substrings in this string, an empty array that contains no delimiters, or `null`.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies whether to trim substrings and include empty substrings.</param>
  /// <exception cref="T:System.ArgumentException">`options` is not one of the `System.StringSplitOptions` values.</exception>
  /// <returns>An array whose elements contain the substrings in this string that are delimited by one or more strings in `separator`. For more information, see the Remarks section.</returns>
  public string[] Split(string[] separator, StringSplitOptions options);

  /// <summary>Determines whether this string instance starts with the specified character.</summary>
  /// <param name="value">The character to compare.</param>
  /// <returns>`true` if `value` matches the beginning of this string; otherwise, `false`.</returns>
  public bool StartsWith(char value);

  /// <summary>Call `StartsWith(value, comparisonType)` to obtain a `bool` value.</summary>
  public bool StartsWith(char value, StringComparison comparisonType);

  /// <summary>Call `StartsWith(value)` to obtain a `bool` value.</summary>
  public bool StartsWith(Rune value);

  /// <summary>Call `StartsWith(value, comparisonType)` to obtain a `bool` value.</summary>
  public bool StartsWith(Rune value, StringComparison comparisonType);

  /// <summary>Determines whether the beginning of this string instance matches the specified string.</summary>
  /// <param name="value">The string to compare.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if `value` matches the beginning of this string; otherwise, `false`.</returns>
  public bool StartsWith(string value);

  /// <summary>Determines whether the beginning of this string instance matches the specified string when compared using the specified culture.</summary>
  /// <param name="value">The string to compare.</param>
  /// <param name="ignoreCase">`true` to ignore case during the comparison; otherwise, `false`.</param>
  /// <param name="culture">Cultural information that determines how this string and `value` are compared. If `culture` is `null`, the current culture is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>`true` if the `value` parameter matches the beginning of this string; otherwise, `false`.</returns>
  public bool StartsWith(string value, bool ignoreCase, CultureInfo culture);

  /// <summary>Determines whether the beginning of this string instance matches the specified string when compared using the specified comparison option.</summary>
  /// <param name="value">The string to compare.</param>
  /// <param name="comparisonType">One of the enumeration values that determines how this string and `value` are compared.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`comparisonType` is not a `System.StringComparison` value.</exception>
  /// <returns>`true` if this instance begins with `value`; otherwise, `false`.</returns>
  public bool StartsWith(string value, StringComparison comparisonType);

  /// <summary>Retrieves a substring from this instance. The substring starts at a specified character position and continues to the end of the string.</summary>
  /// <param name="startIndex">The zero-based starting character position of a substring in this instance.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is less than zero or greater than the length of this instance.</exception>
  /// <returns>A string that is equivalent to the substring that begins at `startIndex` in this instance, or `System.String.Empty` if `startIndex` is equal to the length of this instance.</returns>
  public string Substring(int startIndex);

  /// <summary>Retrieves a substring from this instance. The substring starts at a specified character position and has a specified length.</summary>
  /// <param name="startIndex">The zero-based starting character position of a substring in this instance.</param>
  /// <param name="length">The number of characters in the substring.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` plus `length` indicates a position not within this instance. -or- `startIndex` or `length` is less than zero.</exception>
  /// <returns>A string that is equivalent to the substring of length `length` that begins at `startIndex` in this instance, or `System.String.Empty` if `startIndex` is equal to the length of this instance and `length` is zero.</returns>
  public string Substring(int startIndex, int length);

  /// <summary>Copies the characters in this instance to a Unicode character array.</summary>
  /// <returns>A Unicode character array whose elements are the individual characters of this instance. If this instance is an empty string, the returned array is empty and has a zero length.</returns>
  public char[] ToCharArray();

  /// <summary>Copies the characters in a specified substring in this instance to a Unicode character array.</summary>
  /// <param name="startIndex">The starting position of a substring in this instance.</param>
  /// <param name="length">The length of the substring in this instance.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `length` is less than zero. -or- `startIndex` plus `length` is greater than the length of this instance.</exception>
  /// <returns>A Unicode character array whose elements are the `length` number of characters in this instance starting from character position `startIndex`.</returns>
  public char[] ToCharArray(int startIndex, int length);

  /// <summary>Returns a copy of this string converted to lowercase.</summary>
  /// <returns>A string in lowercase.</returns>
  public string ToLower();

  /// <summary>Returns a copy of this string converted to lowercase, using the casing rules of the specified culture.</summary>
  /// <param name="culture">An object that supplies culture-specific casing rules. If `culture` is `null`, the current culture is used.</param>
  /// <returns>The lowercase equivalent of the current string.</returns>
  public string ToLower(CultureInfo culture);

  /// <summary>Returns a copy of this `System.String` object converted to lowercase using the casing rules of the invariant culture.</summary>
  /// <returns>The lowercase equivalent of the current string.</returns>
  public string ToLowerInvariant();

  /// <summary>Call `ToLowerOrdinal()` to obtain a `string` value.</summary>
  public string ToLowerOrdinal();

  /// <summary>Returns this instance of `System.String`; no actual conversion is performed.</summary>
  /// <returns>The current string.</returns>
  public string ToString();

  /// <summary>Returns this instance of `System.String`; no actual conversion is performed.</summary>
  /// <param name="provider">(Reserved) An object that supplies culture-specific formatting information.</param>
  /// <returns>The current string.</returns>
  public string ToString(IFormatProvider provider);

  /// <summary>Returns a copy of this string converted to uppercase.</summary>
  /// <returns>The uppercase equivalent of the current string.</returns>
  public string ToUpper();

  /// <summary>Returns a copy of this string converted to uppercase, using the casing rules of the specified culture.</summary>
  /// <param name="culture">An object that supplies culture-specific casing rules. If `culture` is `null`, the current culture is used.</param>
  /// <returns>The uppercase equivalent of the current string.</returns>
  public string ToUpper(CultureInfo culture);

  /// <summary>Returns a copy of this `System.String` object converted to uppercase using the casing rules of the invariant culture.</summary>
  /// <returns>The uppercase equivalent of the current string.</returns>
  public string ToUpperInvariant();

  /// <summary>Call `ToUpperOrdinal()` to obtain a `string` value.</summary>
  public string ToUpperOrdinal();

  /// <summary>Removes all leading and trailing white-space characters from the current string.</summary>
  /// <returns>The string that remains after all white-space characters are removed from the start and end of the current string. If no characters can be trimmed from the current instance, the method returns the current instance unchanged.</returns>
  public string Trim();

  /// <summary>Removes all leading and trailing instances of a character from the current string.</summary>
  /// <param name="trimChar">A Unicode character to remove.</param>
  /// <returns>The string that remains after all instances of the `trimChar` character are removed from the start and end of the current string. If no characters can be trimmed from the current instance, the method returns the current instance unchanged.</returns>
  public string Trim(char trimChar);

  /// <summary>Call `Trim(trimRune)` to obtain a `string` value.</summary>
  public string Trim(Rune trimRune);

  /// <summary>Removes all leading and trailing occurrences of a set of characters specified in an array from the current string.</summary>
  /// <param name="trimChars">An array of Unicode characters to remove, or `null`.</param>
  /// <returns>The string that remains after all occurrences of the characters in the `trimChars` parameter are removed from the start and end of the current string. If `trimChars` is `null` or an empty array, white-space characters are removed instead. If no characters can be trimmed from the current instance, the method returns the current instance unchanged.</returns>
  public string Trim(params char[] trimChars);

  /// <summary>Removes all the trailing white-space characters from the current string.</summary>
  /// <returns>The string that remains after all white-space characters are removed from the end of the current string. If no characters can be trimmed from the current instance, the method returns the current instance unchanged.</returns>
  public string TrimEnd();

  /// <summary>Removes all the trailing occurrences of a character from the current string.</summary>
  /// <param name="trimChar">A Unicode character to remove.</param>
  /// <returns>The string that remains after all occurrences of the `trimChar` character are removed from the end of the current string. If no characters can be trimmed from the current instance, the method returns the current instance unchanged.</returns>
  public string TrimEnd(char trimChar);

  /// <summary>Call `TrimEnd(trimRune)` to obtain a `string` value.</summary>
  public string TrimEnd(Rune trimRune);

  /// <summary>Removes all the trailing occurrences of a set of characters specified in an array from the current string.</summary>
  /// <param name="trimChars">An array of Unicode characters to remove, or `null`.</param>
  /// <returns>The string that remains after all occurrences of the characters in the `trimChars` parameter are removed from the end of the current string. If `trimChars` is `null` or an empty array, Unicode white-space characters are removed instead. If no characters can be trimmed from the current instance, the method returns the current instance unchanged.</returns>
  public string TrimEnd(params char[] trimChars);

  /// <summary>Removes all the leading white-space characters from the current string.</summary>
  /// <returns>The string that remains after all white-space characters are removed from the start of the current string. If no characters can be trimmed from the current instance, the method returns the current instance unchanged.</returns>
  public string TrimStart();

  /// <summary>Removes all the leading occurrences of a specified character from the current string.</summary>
  /// <param name="trimChar">The Unicode character to remove.</param>
  /// <returns>The string that remains after all occurrences of the `trimChar` character are removed from the start of the current string. If no characters can be trimmed from the current instance, the method returns the current instance unchanged.</returns>
  public string TrimStart(char trimChar);

  /// <summary>Call `TrimStart(trimRune)` to obtain a `string` value.</summary>
  public string TrimStart(Rune trimRune);

  /// <summary>Removes all the leading occurrences of a set of characters specified in an array from the current string.</summary>
  /// <param name="trimChars">An array of Unicode characters to remove, or `null`.</param>
  /// <returns>The string that remains after all occurrences of characters in the `trimChars` parameter are removed from the start of the current string. If `trimChars` is `null` or an empty array, white-space characters are removed instead. If no characters can be trimmed from the current instance, the method returns the current instance unchanged.</returns>
  public string TrimStart(params char[] trimChars);

  /// <summary>Copies the contents of this string into the destination span.</summary>
  /// <param name="destination">The span into which to copy this string's contents.</param>
  /// <returns>`true` if the data was copied; `false` if the destination was too short to fit the contents of the string.</returns>
  public bool TryCopyTo(Span<char> destination);
}
