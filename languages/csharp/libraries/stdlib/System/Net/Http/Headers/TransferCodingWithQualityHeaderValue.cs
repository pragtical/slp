using System.Net.Http.Headers;

/// <summary>Represents an Accept-Encoding header value with optional quality factor.</summary>
public class TransferCodingWithQualityHeaderValue : TransferCodingHeaderValue {

  /// <summary>Gets the quality factor from the `System.Net.Http.Headers.TransferCodingWithQualityHeaderValue`.</summary>
  /// <returns>The quality factor from the `System.Net.Http.Headers.TransferCodingWithQualityHeaderValue`.</returns>
  public Nullable<double> Quality { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.TransferCodingWithQualityHeaderValue` class.</summary>
  /// <param name="value">A string used to initialize the new instance.</param>
  public TransferCodingWithQualityHeaderValue(string value);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.TransferCodingWithQualityHeaderValue` class.</summary>
  /// <param name="value">A string used to initialize the new instance.</param>
  /// <param name="quality">A value for the quality factor.</param>
  public TransferCodingWithQualityHeaderValue(string value, double quality);

  /// <summary>Converts a string to an `System.Net.Http.Headers.TransferCodingWithQualityHeaderValue` instance.</summary>
  /// <param name="input">A string that represents transfer-coding value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid transfer-coding with quality header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.TransferCodingWithQualityHeaderValue` instance.</returns>
  public static TransferCodingWithQualityHeaderValue Parse(string input);

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.TransferCodingWithQualityHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.TransferCodingWithQualityHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.TransferCodingWithQualityHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out TransferCodingWithQualityHeaderValue parsedValue);
}
