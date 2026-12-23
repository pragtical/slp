using System.Net.Http.Headers;

/// <summary>Represents a name/value pair with parameters used in various headers as defined in RFC 2616.</summary>
public class NameValueWithParametersHeaderValue : NameValueHeaderValue {

  /// <summary>Gets the parameters from the `System.Net.Http.Headers.NameValueWithParametersHeaderValue` object.</summary>
  /// <returns>A collection containing the parameters.</returns>
  public ICollection<NameValueHeaderValue> Parameters { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.NameValueWithParametersHeaderValue` class.</summary>
  /// <param name="name">The header name.</param>
  public NameValueWithParametersHeaderValue(string name);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.NameValueWithParametersHeaderValue` class.</summary>
  /// <param name="name">The header name.</param>
  /// <param name="value">The header value.</param>
  public NameValueWithParametersHeaderValue(string name, string value);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.NameValueWithParametersHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.NameValueWithParametersHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.NameValueWithParametersHeaderValue` instance.</summary>
  /// <param name="input">A string that represents name value with parameter header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid name value with parameter header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.NameValueWithParametersHeaderValue` instance.</returns>
  public static NameValueWithParametersHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.NameValueWithParametersHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.NameValueWithParametersHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.NameValueWithParametersHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.NameValueWithParametersHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out NameValueWithParametersHeaderValue parsedValue);
}
