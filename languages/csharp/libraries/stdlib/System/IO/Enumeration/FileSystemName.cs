using System.IO.Enumeration;

/// <summary>Provides methods for matching file system names.</summary>
public class FileSystemName {

  /// <summary>Verifies if the given expression matches the given name. Supports the following wildcards: '*' and '?'. The backslash character '\' escapes.</summary>
  /// <param name="expression">The expression to match with.</param>
  /// <param name="name">The name to check against the expression.</param>
  /// <param name="ignoreCase">`true` to ignore case (default); `false` if the match should be case-sensitive.</param>
  /// <returns>`true` if the given expression matches the given name; otherwise, `false`.</returns>
  public static bool MatchesSimpleExpression(ReadOnlySpan<char> expression, ReadOnlySpan<char> name, bool ignoreCase = true);

  /// <summary>Verifies if the given Win32 expression matches the given name. Supports the following wildcards: '*', '?', '&lt;', '&gt;', '"'. The backslash character '\' escapes.</summary>
  /// <param name="expression">The expression to match with, such as "*.foo".</param>
  /// <param name="name">The name to check against the expression.</param>
  /// <param name="ignoreCase">`true` to ignore case (default), `false` if the match should be case-sensitive.</param>
  /// <returns>`true` if the given expression matches the given name; otherwise, `false`.</returns>
  public static bool MatchesWin32Expression(ReadOnlySpan<char> expression, ReadOnlySpan<char> name, bool ignoreCase = true);

  /// <summary>Translates the given Win32 expression. Change '*' and '?' to '&lt;', '&gt;' and '"' to match Win32 behavior.</summary>
  /// <param name="expression">The expression to translate.</param>
  /// <returns>A string with the translated Win32 expression.</returns>
  public static string TranslateWin32Expression(string expression);
}
