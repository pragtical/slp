using System.Net.Http.Headers;

/// <summary>Represents a media type used in a Content-Type header as defined in the RFC 2616.</summary>
public class MediaTypeHeaderValue {

  /// <summary>Gets or sets the character set.</summary>
  /// <returns>The character set.</returns>
  public string CharSet { get; set; }

  /// <summary>Gets or sets the media-type header value.</summary>
  /// <returns>The media-type header value.</returns>
  public string MediaType { get; set; }

  /// <summary>Gets or sets the media-type header value parameters.</summary>
  /// <returns>The media-type header value parameters.</returns>
  public ICollection<NameValueHeaderValue> Parameters { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.MediaTypeHeaderValue` class.</summary>
  /// <param name="mediaType">The source represented as a string to initialize the new instance.</param>
  public MediaTypeHeaderValue(string mediaType);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.MediaTypeHeaderValue` class.</summary>
  /// <param name="mediaType">The source represented as a string to initialize the new instance.</param>
  /// <param name="charSet">The value to use for the character set.</param>
  public MediaTypeHeaderValue(string mediaType, string charSet);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.MediaTypeHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.MediaTypeHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.MediaTypeHeaderValue` instance.</summary>
  /// <param name="input">A string that represents media type header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid media type header value information.</exception>
  /// <returns>A `System.Net.Http.Headers.MediaTypeHeaderValue` instance.</returns>
  public static MediaTypeHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.MediaTypeHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.MediaTypeHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.MediaTypeHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.MediaTypeHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out MediaTypeHeaderValue parsedValue);
}
