using System.Net.Http.Headers;

/// <summary>Represents an accept-encoding header value.</summary>
public class TransferCodingHeaderValue {

  /// <summary>Gets the transfer-coding parameters.</summary>
  /// <returns>The transfer-coding parameters.</returns>
  public ICollection<NameValueHeaderValue> Parameters { get; }

  /// <summary>Gets the transfer-coding value.</summary>
  /// <returns>The transfer-coding value.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.TransferCodingHeaderValue` class.</summary>
  /// <param name="value">A string used to initialize the new instance.</param>
  public TransferCodingHeaderValue(string value);

  /// <summary>Determines whether the specified Object is equal to the current `System.Net.Http.Headers.TransferCodingHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.TransferCodingHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.TransferCodingHeaderValue` instance.</summary>
  /// <param name="input">A string that represents transfer-coding header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid transfer-coding header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.TransferCodingHeaderValue` instance.</returns>
  public static TransferCodingHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.TransferCodingHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.TransferCodingHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.TransferCodingHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.TransferCodingHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out TransferCodingHeaderValue parsedValue);
}
