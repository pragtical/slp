using System.Text.RegularExpressions;

/// <summary>Represents an immutable regular expression. Also contains static methods that allow use of regular expressions without instantiating a Regex explicitly.</summary>
public class Regex {

  /// <summary>Specifies that a pattern-matching operation should not time out.</summary>
  public static TimeSpan InfiniteMatchTimeout;

  /// <summary>Gets or sets the maximum number of entries in the current static cache of regular expression instances.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value in a set operation is less than zero.</exception>
  public static int CacheSize { get; set; }

  /// <summary>Gets the time-out interval of the current instance.</summary>
  public TimeSpan MatchTimeout { get; }

  /// <summary>Gets the options that were passed into the `System.Text.RegularExpressions.Regex` constructor.</summary>
  public RegexOptions Options { get; }

  /// <summary>Gets a value that indicates whether the regular expression searches from right to left.</summary>
  public bool RightToLeft { get; }

  /// <summary>Initializes a new instance of the `System.Text.RegularExpressions.Regex` class for the specified regular expression.</summary>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is `null`.</exception>
  public Regex(string pattern);

  /// <summary>Initializes a new instance of the `System.Text.RegularExpressions.Regex` class for the specified regular expression, with options that modify the pattern.</summary>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that modify the regular expression.</param>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid `System.Text.RegularExpressions.RegexOptions` value.</exception>
  public Regex(string pattern, RegexOptions options);

  /// <summary>Initializes a new instance of the `System.Text.RegularExpressions.Regex` class for the specified regular expression, with options that modify the pattern and a value that specifies how long a pattern matching method should attempt a match before it times out.</summary>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that modify the regular expression.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid `System.Text.RegularExpressions.RegexOptions` value, or `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  public Regex(string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>Compiles one or more specified `System.Text.RegularExpressions.Regex` objects to a named assembly.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">Creating an assembly of compiled regular expressions is not supported.</exception>
  public static void CompileToAssembly(RegexCompilationInfo[] regexinfos, AssemblyName assemblyname);

  /// <summary>Compiles one or more specified `System.Text.RegularExpressions.Regex` objects to a named assembly with the specified attributes.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">Creating an assembly of compiled regular expressions is not supported.</exception>
  public static void CompileToAssembly(RegexCompilationInfo[] regexinfos, AssemblyName assemblyname, CustomAttributeBuilder[] attributes);

  /// <summary>Compiles one or more specified `System.Text.RegularExpressions.Regex` objects and a specified resource file to a named assembly with the specified attributes.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">Creating an assembly of compiled regular expressions is not supported.</exception>
  public static void CompileToAssembly(RegexCompilationInfo[] regexinfos, AssemblyName assemblyname, CustomAttributeBuilder[] attributes, string resourceFile);

  /// <summary>Searches an input string for all occurrences of a regular expression and returns the number of matches.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <returns>The number of matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is null.</exception>
  public int Count(string input);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns the number of matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <returns>The number of matches.</returns>
  public int Count(ReadOnlySpan<char> input);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns the number of matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="startat">The zero-based character position at which to start the search.</param>
  /// <returns>The number of matches.</returns>
  public int Count(ReadOnlySpan<char> input, int startat);

  /// <summary>Searches an input string for all occurrences of a regular expression and returns the number of matches.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <returns>The number of matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is null.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static int Count(string input, string pattern);

  /// <summary>Searches an input string for all occurrences of a regular expression and returns the number of matches.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <returns>The number of matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of RegexOptions values.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static int Count(string input, string pattern, RegexOptions options);

  /// <summary>Searches an input string for all occurrences of a regular expression and returns the number of matches.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>The number of matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of RegexOptions values, or `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static int Count(string input, string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns the number of matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <returns>The number of matches.</returns>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static int Count(ReadOnlySpan<char> input, string pattern);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns the number of matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <returns>The number of matches.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of RegexOptions values.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static int Count(ReadOnlySpan<char> input, string pattern, RegexOptions options);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns the number of matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>The number of matches.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of RegexOptions values, or `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static int Count(ReadOnlySpan<char> input, string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>Escapes a minimal set of characters (\, *, +, ?, |, {, [, (, ), ^, $, ., #, and white space) by replacing them with their escape codes. This instructs the regular expression engine to interpret these characters literally rather than as metacharacters.</summary>
  /// <param name="str">The input string that contains the text to convert.</param>
  /// <returns>A string of characters with metacharacters converted to their escaped form.</returns>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  public static string Escape(string str);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</returns>
  public ValueMatchEnumerator EnumerateMatches(ReadOnlySpan<char> input);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="startat">The zero-based character position at which to start the search.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</returns>
  public ValueMatchEnumerator EnumerateMatches(ReadOnlySpan<char> input, int startat);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is null.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static ValueMatchEnumerator EnumerateMatches(ReadOnlySpan<char> input, string pattern);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of RegexOptions values.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static ValueMatchEnumerator EnumerateMatches(ReadOnlySpan<char> input, string pattern, RegexOptions options);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueMatchEnumerator` to iterate over the matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of RegexOptions values, or `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static ValueMatchEnumerator EnumerateMatches(ReadOnlySpan<char> input, string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the splits around matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the matches.</returns>
  public ValueSplitEnumerator EnumerateSplits(ReadOnlySpan<char> input);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the splits around matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="count">The maximum number of times the split can occur. If 0, all splits are available.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the matches.</returns>
  public ValueSplitEnumerator EnumerateSplits(ReadOnlySpan<char> input, int count);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the splits around matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="count">The maximum number of times the split can occur. If 0, all splits are available.</param>
  /// <param name="startat">The zero-based character position at which to start the search.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the matches.</returns>
  public ValueSplitEnumerator EnumerateSplits(ReadOnlySpan<char> input, int count, int startat);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the splits around matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the splits around matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is null.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static ValueSplitEnumerator EnumerateSplits(ReadOnlySpan<char> input, string pattern);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the splits around matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the splits around matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of RegexOptions values.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static ValueSplitEnumerator EnumerateSplits(ReadOnlySpan<char> input, string pattern, RegexOptions options);

  /// <summary>Searches an input span for all occurrences of a regular expression and returns a `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the splits around matches.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>A `System.Text.RegularExpressions.Regex.ValueSplitEnumerator` to iterate over the splits around matches.</returns>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of RegexOptions values, or `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexParseException">A regular expression parsing error occurred.</exception>
  public static ValueSplitEnumerator EnumerateSplits(ReadOnlySpan<char> input, string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>Returns an array of capturing group names for the regular expression.</summary>
  /// <returns>A string array of group names.</returns>
  public string[] GetGroupNames();

  /// <summary>Returns an array of capturing group numbers that correspond to group names in an array.</summary>
  /// <returns>An integer array of group numbers.</returns>
  public int[] GetGroupNumbers();

  /// <summary>Gets the group name that corresponds to the specified group number.</summary>
  /// <param name="i">The group number to convert to the corresponding group name.</param>
  /// <returns>A string that contains the group name associated with the specified group number. If there is no group name that corresponds to the specified group number, the method returns `System.String.Empty`.</returns>
  public string GroupNameFromNumber(int i);

  /// <summary>Returns the group number that corresponds to the specified group name.</summary>
  /// <param name="name">The group name to convert to the corresponding group number.</param>
  /// <returns>The group number that corresponds to the specified group name, or -1 if `name` is not a valid group name.</returns>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  public int GroupNumberFromName(string name);

  /// <summary>Indicates whether the regular expression specified in the `System.Text.RegularExpressions.Regex` constructor finds a match in a specified input span.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public bool IsMatch(ReadOnlySpan<char> input);

  /// <summary>Indicates whether the regular expression specified in the `System.Text.RegularExpressions.Regex` constructor finds a match in a specified input span, starting at the specified position.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="startat">The zero-based character position at which to start the search.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public bool IsMatch(ReadOnlySpan<char> input, int startat);

  /// <summary>Indicates whether the specified regular expression finds a match in the specified input span.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static bool IsMatch(ReadOnlySpan<char> input, string pattern);

  /// <summary>Indicates whether the specified regular expression finds a match in the specified input span, using the specified matching options.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid `System.Text.RegularExpressions.RegexOptions` value.</exception>
  public static bool IsMatch(ReadOnlySpan<char> input, string pattern, RegexOptions options);

  /// <summary>Indicates whether the specified regular expression finds a match in the specified input span, using the specified matching options and time-out interval.</summary>
  /// <param name="input">The span to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid `System.Text.RegularExpressions.RegexOptions` value -or- `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  public static bool IsMatch(ReadOnlySpan<char> input, string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>Indicates whether the regular expression specified in the `System.Text.RegularExpressions.Regex` constructor finds a match in a specified input string.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public bool IsMatch(string input);

  /// <summary>Indicates whether the regular expression specified in the `System.Text.RegularExpressions.Regex` constructor finds a match in the specified input string, beginning at the specified starting position in the string.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="startat">The character position at which to start the search.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startat` is less than zero or greater than the length of `input`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public bool IsMatch(string input, int startat);

  /// <summary>Indicates whether the specified regular expression finds a match in the specified input string.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static bool IsMatch(string input, string pattern);

  /// <summary>Indicates whether the specified regular expression finds a match in the specified input string, using the specified matching options.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid `System.Text.RegularExpressions.RegexOptions` value.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static bool IsMatch(string input, string pattern, RegexOptions options);

  /// <summary>Indicates whether the specified regular expression finds a match in the specified input string, using the specified matching options and time-out interval.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>`true` if the regular expression finds a match; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid `System.Text.RegularExpressions.RegexOptions` value. -or- `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static bool IsMatch(string input, string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>Searches the specified input string for the first occurrence of the regular expression specified in the `System.Text.RegularExpressions.Regex` constructor.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <returns>An object that contains information about the match.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public Match Match(string input);

  /// <summary>Searches the input string for the first occurrence of a regular expression, beginning at the specified starting position in the string.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="startat">The zero-based character position at which to start the search.</param>
  /// <returns>An object that contains information about the match.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startat` is less than zero or greater than the length of `input`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public Match Match(string input, int startat);

  /// <summary>Searches the input string for the first occurrence of a regular expression, beginning at the specified starting position and searching only the specified number of characters.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="beginning">The zero-based character position in the input string that defines the leftmost position to be searched.</param>
  /// <param name="length">The number of characters in the substring to include in the search.</param>
  /// <returns>An object that contains information about the match.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`beginning` is less than zero or greater than the length of `input`. -or- `length` is less than zero or greater than the length of `input`. -or- `beginning` + `length` - 1 identifies a position that is outside the range of `input`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public Match Match(string input, int beginning, int length);

  /// <summary>Searches the specified input string for the first occurrence of the specified regular expression.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <returns>An object that contains information about the match.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static Match Match(string input, string pattern);

  /// <summary>Searches the input string for the first occurrence of the specified regular expression, using the specified matching options.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <returns>An object that contains information about the match.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static Match Match(string input, string pattern, RegexOptions options);

  /// <summary>Searches the input string for the first occurrence of the specified regular expression, using the specified matching options and time-out interval.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>An object that contains information about the match.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values. -or- `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static Match Match(string input, string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>Searches the specified input string for all occurrences of a regular expression.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <returns>A collection of the `System.Text.RegularExpressions.Match` objects found by the search. If no matches are found, the method returns an empty collection object.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  public MatchCollection Matches(string input);

  /// <summary>Searches the specified input string for all occurrences of a regular expression, beginning at the specified starting position in the string.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="startat">The character position in the input string at which to start the search.</param>
  /// <returns>A collection of the `System.Text.RegularExpressions.Match` objects found by the search. If no matches are found, the method returns an empty collection object.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startat` is less than zero or greater than the length of `input`.</exception>
  public MatchCollection Matches(string input, int startat);

  /// <summary>Searches the specified input string for all occurrences of a specified regular expression.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <returns>A collection of the `System.Text.RegularExpressions.Match` objects found by the search. If no matches are found, the method returns an empty collection object.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  public static MatchCollection Matches(string input, string pattern);

  /// <summary>Searches the specified input string for all occurrences of a specified regular expression, using the specified matching options.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <returns>A collection of the `System.Text.RegularExpressions.Match` objects found by the search. If no matches are found, the method returns an empty collection object.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values.</exception>
  public static MatchCollection Matches(string input, string pattern, RegexOptions options);

  /// <summary>Searches the specified input string for all occurrences of a specified regular expression, using the specified matching options and time-out interval.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>A collection of the `System.Text.RegularExpressions.Match` objects found by the search. If no matches are found, the method returns an empty collection object.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values. -or- `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  public static MatchCollection Matches(string input, string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>In a specified input string, replaces all strings that match a regular expression pattern with a specified replacement string.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="replacement">The replacement string.</param>
  /// <returns>A new string that is identical to the input string, except that the replacement string takes the place of each matched string. If the regular expression pattern is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` or `replacement` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public string Replace(string input, string replacement);

  /// <summary>In a specified input string, replaces a specified maximum number of strings that match a regular expression pattern with a specified replacement string.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="replacement">The replacement string.</param>
  /// <param name="count">The maximum number of times the replacement can occur.</param>
  /// <returns>A new string that is identical to the input string, except that the replacement string takes the place of each matched string. If the regular expression pattern is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` or `replacement` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public string Replace(string input, string replacement, int count);

  /// <summary>In a specified input substring, replaces a specified maximum number of strings that match a regular expression pattern with a specified replacement string.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="replacement">The replacement string.</param>
  /// <param name="count">The maximum number of times the replacement can occur.</param>
  /// <param name="startat">The character position in the input string where the search begins.</param>
  /// <returns>A new string that is identical to the input string, except that the replacement string takes the place of each matched string. If the regular expression pattern is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` or `replacement` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startat` is less than zero or greater than the length of `input`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public string Replace(string input, string replacement, int count, int startat);

  /// <summary>In a specified input string, replaces all strings that match a specified regular expression pattern with a specified replacement string.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="replacement">The replacement string.</param>
  /// <returns>A new string that is identical to the input string, except that the replacement string takes the place of each matched string. If `pattern` is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input`, `pattern`, or `replacement` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static string Replace(string input, string pattern, string replacement);

  /// <summary>In a specified input string, replaces all strings that match a specified regular expression with a specified replacement string. Specified options modify the matching operation.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="replacement">The replacement string.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <returns>A new string that is identical to the input string, except that the replacement string takes the place of each matched string. If `pattern` is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input`, `pattern`, or `replacement` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static string Replace(string input, string pattern, string replacement, RegexOptions options);

  /// <summary>In a specified input string, replaces all strings that match a specified regular expression with a specified replacement string. Additional parameters specify options that modify the matching operation and a time-out interval if no match is found.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="replacement">The replacement string.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>A new string that is identical to the input string, except that the replacement string takes the place of each matched string. If `pattern` is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input`, `pattern`, or `replacement` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values. -or- `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static string Replace(string input, string pattern, string replacement, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>In a specified input string, replaces all strings that match a specified regular expression with a string returned by a `System.Text.RegularExpressions.MatchEvaluator` delegate.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="evaluator">A custom method that examines each match and returns either the original matched string or a replacement string.</param>
  /// <returns>A new string that is identical to the input string, except that a replacement string takes the place of each matched string. If `pattern` is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input`, `pattern`, or `evaluator` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static string Replace(string input, string pattern, MatchEvaluator evaluator);

  /// <summary>In a specified input string, replaces all strings that match a specified regular expression with a string returned by a `System.Text.RegularExpressions.MatchEvaluator` delegate. Specified options modify the matching operation.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="evaluator">A custom method that examines each match and returns either the original matched string or a replacement string.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <returns>A new string that is identical to the input string, except that a replacement string takes the place of each matched string. If `pattern` is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input`, `pattern`, or `evaluator` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static string Replace(string input, string pattern, MatchEvaluator evaluator, RegexOptions options);

  /// <summary>In a specified input string, replaces all substrings that match a specified regular expression with a string returned by a `System.Text.RegularExpressions.MatchEvaluator` delegate. Additional parameters specify options that modify the matching operation and a time-out interval if no match is found.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="evaluator">A custom method that examines each match and returns either the original matched string or a replacement string.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>A new string that is identical to the input string, except that a replacement string takes the place of each matched string. If `pattern` is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input`, `pattern`, or `evaluator` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values. -or- `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static string Replace(string input, string pattern, MatchEvaluator evaluator, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>In a specified input string, replaces all strings that match a specified regular expression with a string returned by a `System.Text.RegularExpressions.MatchEvaluator` delegate.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="evaluator">A custom method that examines each match and returns either the original matched string or a replacement string.</param>
  /// <returns>A new string that is identical to the input string, except that a replacement string takes the place of each matched string. If the regular expression pattern is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` or `evaluator` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public string Replace(string input, MatchEvaluator evaluator);

  /// <summary>In a specified input string, replaces a specified maximum number of strings that match a regular expression pattern with a string returned by a `System.Text.RegularExpressions.MatchEvaluator` delegate.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="evaluator">A custom method that examines each match and returns either the original matched string or a replacement string.</param>
  /// <param name="count">The maximum number of times the replacement will occur.</param>
  /// <returns>A new string that is identical to the input string, except that a replacement string takes the place of each matched string. If the regular expression pattern is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` or `evaluator` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public string Replace(string input, MatchEvaluator evaluator, int count);

  /// <summary>In a specified input substring, replaces a specified maximum number of strings that match a regular expression pattern with a string returned by a `System.Text.RegularExpressions.MatchEvaluator` delegate.</summary>
  /// <param name="input">The string to search for a match.</param>
  /// <param name="evaluator">A custom method that examines each match and returns either the original matched string or a replacement string.</param>
  /// <param name="count">The maximum number of times the replacement will occur.</param>
  /// <param name="startat">The character position in the input string where the search begins.</param>
  /// <returns>A new string that is identical to the input string, except that a replacement string takes the place of each matched string. If the regular expression pattern is not matched in the current instance, the method returns the current instance unchanged.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` or `evaluator` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startat` is less than zero or greater than the length of `input`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public string Replace(string input, MatchEvaluator evaluator, int count, int startat);

  /// <summary>Splits an input string into an array of substrings at the positions defined by a regular expression pattern specified in the `System.Text.RegularExpressions.Regex` constructor.</summary>
  /// <param name="input">The string to split.</param>
  /// <returns>An array of strings.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public string[] Split(string input);

  /// <summary>Splits an input string a specified maximum number of times into an array of substrings, at the positions defined by a regular expression specified in the `System.Text.RegularExpressions.Regex` constructor.</summary>
  /// <param name="input">The string to split.</param>
  /// <param name="count">The maximum number of times the split can occur.</param>
  /// <returns>An array of strings.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public string[] Split(string input, int count);

  /// <summary>Splits an input string a specified maximum number of times into an array of substrings, at the positions defined by a regular expression specified in the `System.Text.RegularExpressions.Regex` constructor. The search for the regular expression pattern starts at a specified character position in the input string.</summary>
  /// <param name="input">The string to split.</param>
  /// <param name="count">The maximum number of times the split can occur.</param>
  /// <param name="startat">The character position in the input string where the search begins.</param>
  /// <returns>An array of strings.</returns>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startat` is less than zero or greater than the length of `input`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public string[] Split(string input, int count, int startat);

  /// <summary>Splits an input string into an array of substrings at the positions defined by a regular expression pattern.</summary>
  /// <param name="input">The string to split.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <returns>An array of strings.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static string[] Split(string input, string pattern);

  /// <summary>Splits an input string into an array of substrings at the positions defined by a specified regular expression pattern. Specified options modify the matching operation.</summary>
  /// <param name="input">The string to split.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <returns>An array of strings.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static string[] Split(string input, string pattern, RegexOptions options);

  /// <summary>Splits an input string into an array of substrings at the positions defined by a specified regular expression pattern. Additional parameters specify options that modify the matching operation and a time-out interval if no match is found.</summary>
  /// <param name="input">The string to split.</param>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that provide options for matching.</param>
  /// <param name="matchTimeout">A time-out interval, or `System.Text.RegularExpressions.Regex.InfiniteMatchTimeout` to indicate that the method should not time out.</param>
  /// <returns>An array of strings.</returns>
  /// <exception cref="T:System.ArgumentException">A regular expression parsing error occurred.</exception>
  /// <exception cref="T:System.ArgumentNullException">`input` or `pattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` is not a valid bitwise combination of `System.Text.RegularExpressions.RegexOptions` values. -or- `matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public static string[] Split(string input, string pattern, RegexOptions options, TimeSpan matchTimeout);

  /// <summary>Returns the regular expression pattern that was passed into the `System.Text.RegularExpressions.Regex` constructor.</summary>
  /// <returns>The pattern that was passed into the `System.Text.RegularExpressions.Regex` constructor.</returns>
  public string ToString();

  /// <summary>Converts any escaped characters in the input string.</summary>
  /// <param name="str">The input string containing the text to convert.</param>
  /// <returns>A string of characters with any escaped characters converted to their unescaped form.</returns>
  /// <exception cref="T:System.ArgumentException">`str` includes an unrecognized escape sequence.</exception>
  /// <exception cref="T:System.ArgumentNullException">`str` is `null`.</exception>
  public static string Unescape(string str);

  /// <summary>Represents an enumerator containing the set of successful matches found by iteratively applying a regular expression pattern to the input span.</summary>
  public struct ValueMatchEnumerator {

    /// <summary>Gets the `System.Text.RegularExpressions.ValueMatch` element at the current position of the enumerator.</summary>
    /// <exception cref="T:System.InvalidOperationException">Enumeration has either not started or has already finished.</exception>
    public ValueMatch Current { get; }

    /// <summary>Provides an enumerator that iterates through the matches in the input span.</summary>
    /// <returns>A copy of this enumerator.</returns>
    public ValueMatchEnumerator GetEnumerator();

    /// <summary>Advances the enumerator to the next match in the span.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator cannot find additional matches.</returns>
    public bool MoveNext();
  }

  /// <summary>Represents an enumerator containing the set of splits around successful matches found by iteratively applying a regular expression pattern to the input span.</summary>
  public struct ValueSplitEnumerator {

    /// <summary>Gets the `System.Range` element at the current position of the enumerator.</summary>
    public Range Current { get; }

    /// <summary>Provides an enumerator that iterates through the splits in the input span.</summary>
    /// <returns>A copy of this enumerator.</returns>
    public ValueSplitEnumerator GetEnumerator();

    /// <summary>Advances the enumerator to the next split.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator cannot find additional matches.</returns>
    public bool MoveNext();
  }
}
