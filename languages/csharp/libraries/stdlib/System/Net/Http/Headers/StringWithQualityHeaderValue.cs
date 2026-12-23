using System.Net.Http.Headers;

/// <summary>Represents a string header value with an optional quality.</summary>
public class StringWithQualityHeaderValue {

  /// <summary>Gets the quality factor from the `System.Net.Http.Headers.StringWithQualityHeaderValue` object.</summary>
  /// <returns>The quality factor from the `System.Net.Http.Headers.StringWithQualityHeaderValue` object.</returns>
  public Nullable<double> Quality { get; }

  /// <summary>Gets the string value from the `System.Net.Http.Headers.StringWithQualityHeaderValue` object.</summary>
  /// <returns>The string value from the `System.Net.Http.Headers.StringWithQualityHeaderValue` object.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.StringWithQualityHeaderValue` class.</summary>
  /// <param name="value">The string used to initialize the new instance.</param>
  public StringWithQualityHeaderValue(string value);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.StringWithQualityHeaderValue` class.</summary>
  /// <param name="value">A string used to initialize the new instance.</param>
  /// <param name="quality">A quality factor used to initialize the new instance.</param>
  public StringWithQualityHeaderValue(string value, double quality);

  /// <summary>Determines whether the specified Object is equal to the current `System.Net.Http.Headers.StringWithQualityHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.StringWithQualityHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.StringWithQualityHeaderValue` instance.</summary>
  /// <param name="input">A string that represents quality header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid string with quality header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.StringWithQualityHeaderValue` instance.</returns>
  public static StringWithQualityHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.StringWithQualityHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.StringWithQualityHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.StringWithQualityHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.StringWithQualityHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out StringWithQualityHeaderValue parsedValue);
}
