using System.Text.RegularExpressions;

/// <summary>Represents the results from a single regular expression match.</summary>
public class Match : Group {

  /// <summary>Gets the empty match. All failed matches return this empty match.</summary>
  public static Match Empty { get; }

  /// <summary>Gets a collection of groups matched by the regular expression.</summary>
  public GroupCollection Groups { get; }

  /// <summary>Returns a new `System.Text.RegularExpressions.Match` object with the results for the next match, starting at the position at which the last match ended (at the character after the last matched character).</summary>
  /// <returns>The next regular expression match.</returns>
  public Match NextMatch();

  /// <summary>Returns the expansion of the passed replacement pattern. For example, if the replacement pattern is `$1$2`, `System.Text.RegularExpressions.Match.Result(System.String)` returns the concatenation of `Groups[1].Value` and `Groups[2].Value`.</summary>
  /// <param name="replacement">The replacement pattern to use.</param>
  /// <returns>The expanded version of the `replacement` parameter.</returns>
  /// <exception cref="T:System.ArgumentNullException">`replacement` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">Expansion is not allowed for this pattern.</exception>
  public string Result(string replacement);

  /// <summary>Returns a `System.Text.RegularExpressions.Match` instance equivalent to the one supplied that is safe to share between multiple threads.</summary>
  /// <param name="inner">The input `System.Text.RegularExpressions.Match` object.</param>
  /// <returns>A regular expression `System.Text.RegularExpressions.Match` object.</returns>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  public static Match Synchronized(Match inner);
}
