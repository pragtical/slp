using System.Net.Http.Headers;

/// <summary>Represents a media type with an additional quality factor used in a Content-Type header.</summary>
public class MediaTypeWithQualityHeaderValue : MediaTypeHeaderValue {

  /// <summary>Gets or sets the quality value for the `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue`.</summary>
  /// <returns>The quality value for the `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` object.</returns>
  public Nullable<double> Quality { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` class.</summary>
  /// <param name="mediaType">A `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` represented as string to initialize the new instance.</param>
  public MediaTypeWithQualityHeaderValue(string mediaType);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` class.</summary>
  /// <param name="mediaType">A `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` represented as string to initialize the new instance.</param>
  /// <param name="quality">The quality associated with this header value.</param>
  public MediaTypeWithQualityHeaderValue(string mediaType, double quality);

  /// <summary>Converts a string to an `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` instance.</summary>
  /// <param name="input">A string that represents media type with quality header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid media type with quality header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` instance.</returns>
  public static MediaTypeWithQualityHeaderValue Parse(string input);

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.MediaTypeWithQualityHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out MediaTypeWithQualityHeaderValue parsedValue);
}
