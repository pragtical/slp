using System.Text.RegularExpressions;

/// <summary>Represents the method that is called each time a regular expression match is found during a `System.Text.RegularExpressions.Regex.Replace(System.String,System.Text.RegularExpressions.MatchEvaluator)` method operation.</summary>
/// <param name="match">The `System.Text.RegularExpressions.Match` object that represents a single regular expression match during a `System.Text.RegularExpressions.Regex.Replace(System.String,System.Text.RegularExpressions.MatchEvaluator)` method operation.</param>
/// <returns>A string returned by the method that is represented by the `System.Text.RegularExpressions.MatchEvaluator` delegate.</returns>
public class MatchEvaluator : MulticastDelegate {

  /// <summary>Call `new MatchEvaluator(object, method)`.</summary>
  public MatchEvaluator(object object, IntPtr method);

  /// <summary>Call `Invoke(match)` to obtain a `string` value.</summary>
  public string Invoke(Match match);

  /// <summary>Call `BeginInvoke(match, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(Match match, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `string` value.</summary>
  public string EndInvoke(IAsyncResult result);
}
