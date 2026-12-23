using System.Text;

/// <summary>Represents a parsed composite format string.</summary>
public class CompositeFormat {

  /// <summary>Gets the original composite format string used to create this `System.Text.CompositeFormat` instance.</summary>
  public string Format { get; }

  /// <summary>Gets the minimum number of arguments that must be passed to a formatting operation using this `System.Text.CompositeFormat`.</summary>
  public int MinimumArgumentCount { get; }

  /// <summary>Parses the specified composite format string.</summary>
  /// <param name="format">The string to parse.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">A format item in `format` is invalid.</exception>
  /// <returns>The parsed `System.Text.CompositeFormat`.</returns>
  public static CompositeFormat Parse(string format);
}
