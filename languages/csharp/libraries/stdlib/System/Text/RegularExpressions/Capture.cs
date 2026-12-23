using System.Text.RegularExpressions;

/// <summary>Represents the results from a single successful subexpression capture.</summary>
public class Capture {

  /// <summary>Gets the position in the original string where the first character of the captured substring is found.</summary>
  public int Index { get; }

  /// <summary>Gets the length of the captured substring.</summary>
  public int Length { get; }

  /// <summary>Gets the captured substring from the input string.</summary>
  public string Value { get; }

  /// <summary>Gets the captured span from the input string.</summary>
  public ReadOnlySpan<char> ValueSpan { get; }

  /// <summary>Retrieves the captured substring from the input string by calling the `System.Text.RegularExpressions.Capture.Value` property.</summary>
  /// <returns>The substring that was captured by the match.</returns>
  public string ToString();
}
