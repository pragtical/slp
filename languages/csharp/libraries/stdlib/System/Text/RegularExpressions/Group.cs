using System.Text.RegularExpressions;

/// <summary>Represents the results from a single capturing group.</summary>
public class Group : Capture {

  /// <summary>Gets a collection of all the captures matched by the capturing group, in innermost-leftmost-first order (or innermost-rightmost-first order if the regular expression is modified with the `System.Text.RegularExpressions.RegexOptions.RightToLeft` option). The collection may have zero or more items.</summary>
  public CaptureCollection Captures { get; }

  /// <summary>Returns the name of the capturing group represented by the current instance.</summary>
  public string Name { get; }

  /// <summary>Gets a value indicating whether the match is successful.</summary>
  public bool Success { get; }

  /// <summary>Returns a `System.Text.RegularExpressions.Group` object equivalent to the one supplied that is safe to share between multiple threads.</summary>
  /// <param name="inner">The input `System.Text.RegularExpressions.Group` object.</param>
  /// <returns>A regular expression `System.Text.RegularExpressions.Group` object.</returns>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  public static Group Synchronized(Group inner);
}
