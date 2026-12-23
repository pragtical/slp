using System.Text.RegularExpressions;

/// <summary>Provides information about a regular expression that is used to compile a regular expression to a stand-alone assembly.</summary>
public class RegexCompilationInfo {

  /// <summary>Gets or sets a value that indicates whether the compiled regular expression has public visibility.</summary>
  public bool IsPublic { get; set; }

  /// <summary>Gets or sets the regular expression's default time-out interval.</summary>
  public TimeSpan MatchTimeout { get; set; }

  /// <summary>Gets or sets the name of the type that represents the compiled regular expression.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value for this property is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value for this property is an empty string.</exception>
  public string Name { get; set; }

  /// <summary>Gets or sets the namespace to which the new type belongs.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value for this property is `null`.</exception>
  public string Namespace { get; set; }

  /// <summary>Gets or sets the options to use when compiling the regular expression.</summary>
  public RegexOptions Options { get; set; }

  /// <summary>Gets or sets the regular expression to compile.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value for this property is `null`.</exception>
  public string Pattern { get; set; }

  /// <summary>Initializes a new instance of the `System.Text.RegularExpressions.RegexCompilationInfo` class that contains information about a regular expression to be included in an assembly.</summary>
  /// <param name="pattern">The regular expression to compile.</param>
  /// <param name="options">The regular expression options to use when compiling the regular expression.</param>
  /// <param name="name">The name of the type that represents the compiled regular expression.</param>
  /// <param name="fullnamespace">The namespace to which the new type belongs.</param>
  /// <param name="ispublic">`true` to make the compiled regular expression publicly visible; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is `null`, or `name` is `null`, or `fullnamespace` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is `System.String.Empty`.</exception>
  public RegexCompilationInfo(string pattern, RegexOptions options, string name, string fullnamespace, bool ispublic);

  /// <summary>Initializes a new instance of the `System.Text.RegularExpressions.RegexCompilationInfo` class that contains information about a regular expression with a specified time-out value to be included in an assembly.</summary>
  /// <param name="pattern">The regular expression to compile.</param>
  /// <param name="options">The regular expression options to use when compiling the regular expression.</param>
  /// <param name="name">The name of the type that represents the compiled regular expression.</param>
  /// <param name="fullnamespace">The namespace to which the new type belongs.</param>
  /// <param name="ispublic">`true` to make the compiled regular expression publicly visible; otherwise, `false`.</param>
  /// <param name="matchTimeout">The default time-out interval for the regular expression.</param>
  /// <exception cref="T:System.ArgumentNullException">`pattern` is `null`, or `name` is `null`, or `fullnamespace` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`matchTimeout` is negative, zero, or greater than approximately 24 days.</exception>
  public RegexCompilationInfo(string pattern, RegexOptions options, string name, string fullnamespace, bool ispublic, TimeSpan matchTimeout);
}
