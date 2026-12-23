using System.Text.RegularExpressions;

/// <summary>Instructs the System.Text.RegularExpressions source generator to generate an implementation of the specified regular expression.</summary>
public class GeneratedRegexAttribute : Attribute {

  /// <summary>Gets the name of the culture to be used for case-insensitive comparisons.</summary>
  public string CultureName { get; }

  /// <summary>Gets the regular expression pattern to match.</summary>
  public string Pattern { get; }

  /// <summary>Gets a bitwise combination of the enumeration values that modify the regular expression.</summary>
  public RegexOptions Options { get; }

  /// <summary>Gets a time-out interval (milliseconds), or `System.Threading.Timeout.Infinite` to indicate that the method should not time out.</summary>
  public int MatchTimeoutMilliseconds { get; }

  /// <summary>Initializes a new instance of `System.Text.RegularExpressions.GeneratedRegexAttribute` with the specified pattern.</summary>
  /// <param name="pattern">The regular expression pattern to match.</param>
  public GeneratedRegexAttribute(string pattern);

  /// <summary>Initializes a new instance of `System.Text.RegularExpressions.GeneratedRegexAttribute` with the specified pattern and options.</summary>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that modify the regular expression.</param>
  public GeneratedRegexAttribute(string pattern, RegexOptions options);

  /// <summary>Initializes a new instance of `System.Text.RegularExpressions.GeneratedRegexAttribute` with the specified pattern and options.</summary>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that modify the regular expression.</param>
  /// <param name="cultureName">The name of a culture to be used for case-insensitive comparisons. `cultureName` is not case-sensitive.</param>
  public GeneratedRegexAttribute(string pattern, RegexOptions options, string cultureName);

  /// <summary>Initializes a new instance of `System.Text.RegularExpressions.GeneratedRegexAttribute` with the specified pattern, options, and time-out value.</summary>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that modify the regular expression.</param>
  /// <param name="matchTimeoutMilliseconds">A time-out interval (milliseconds), or `System.Threading.Timeout.Infinite` to indicate that the method should not time out.</param>
  public GeneratedRegexAttribute(string pattern, RegexOptions options, int matchTimeoutMilliseconds);

  /// <summary>Initializes a new instance of `System.Text.RegularExpressions.GeneratedRegexAttribute` with the specified pattern, options, time-out value, and culture.</summary>
  /// <param name="pattern">The regular expression pattern to match.</param>
  /// <param name="options">A bitwise combination of the enumeration values that modify the regular expression.</param>
  /// <param name="matchTimeoutMilliseconds">A time-out interval (milliseconds), or `System.Threading.Timeout.Infinite` to indicate that the method should not time out.</param>
  /// <param name="cultureName">The name of a culture to be used for case-insensitive comparisons. `cultureName` is not case-sensitive.</param>
  public GeneratedRegexAttribute(string pattern, RegexOptions options, int matchTimeoutMilliseconds, string cultureName);
}
