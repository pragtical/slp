using System.Net.Http.Headers;

/// <summary>Represents a warning value used by the Warning header.</summary>
public class WarningHeaderValue {

  /// <summary>Gets the host that attached the warning.</summary>
  /// <returns>The host that attached the warning.</returns>
  public string Agent { get; }

  /// <summary>Gets the specific warning code.</summary>
  /// <returns>The specific warning code.</returns>
  public int Code { get; }

  /// <summary>Gets the date/time stamp of the warning.</summary>
  /// <returns>The date/time stamp of the warning.</returns>
  public Nullable<DateTimeOffset> Date { get; }

  /// <summary>Gets a quoted-string containing the warning text.</summary>
  /// <returns>A quoted-string containing the warning text.</returns>
  public string Text { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.WarningHeaderValue` class.</summary>
  /// <param name="code">The specific warning code.</param>
  /// <param name="agent">The host that attached the warning.</param>
  /// <param name="text">A quoted-string containing the warning text.</param>
  public WarningHeaderValue(int code, string agent, string text);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.WarningHeaderValue` class.</summary>
  /// <param name="code">The specific warning code.</param>
  /// <param name="agent">The host that attached the warning.</param>
  /// <param name="text">A quoted-string containing the warning text.</param>
  /// <param name="date">The date/time stamp of the warning.</param>
  public WarningHeaderValue(int code, string agent, string text, DateTimeOffset date);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.WarningHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.WarningHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.WarningHeaderValue` instance.</summary>
  /// <param name="input">A string that represents authentication header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid authentication header value information.</exception>
  /// <returns>Returns a `System.Net.Http.Headers.WarningHeaderValue` instance.</returns>
  public static WarningHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.WarningHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.WarningHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.WarningHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.WarningHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out WarningHeaderValue parsedValue);
}
