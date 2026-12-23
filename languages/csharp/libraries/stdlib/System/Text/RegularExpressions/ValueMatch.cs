using System.Text.RegularExpressions;

/// <summary>Represents the results from a single regular expression match.</summary>
public struct ValueMatch {

  /// <summary>Gets the position in the original span where the first character of the captured sliced span is found.</summary>
  public int Index { get; }

  /// <summary>Gets the length of the captured sliced span.</summary>
  public int Length { get; }
}
