using System.Net.Http.Headers;

/// <summary>Represents the value of the Content-Range header.</summary>
public class ContentRangeHeaderValue {

  /// <summary>Gets the position at which to start sending data.</summary>
  /// <returns>The position, in bytes, at which to start sending data.</returns>
  public Nullable<long> From { get; }

  /// <summary>Gets whether the Content-Range header has a length specified.</summary>
  /// <returns>`true` if the Content-Range has a length specified; otherwise, `false`.</returns>
  public bool HasLength { get; }

  /// <summary>Gets whether the Content-Range has a range specified.</summary>
  /// <returns>`true` if the Content-Range has a range specified; otherwise, `false`.</returns>
  public bool HasRange { get; }

  /// <summary>Gets the length of the full entity-body.</summary>
  /// <returns>The length of the full entity-body.</returns>
  public Nullable<long> Length { get; }

  /// <summary>Gets the position at which to stop sending data.</summary>
  /// <returns>The position at which to stop sending data.</returns>
  public Nullable<long> To { get; }

  /// <summary>The range units used.</summary>
  /// <returns>A `System.String` that contains range units.</returns>
  public string Unit { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ContentRangeHeaderValue` class.</summary>
  /// <param name="length">The starting or ending point of the range, in bytes.</param>
  public ContentRangeHeaderValue(long length);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ContentRangeHeaderValue` class.</summary>
  /// <param name="from">The position, in bytes, at which to start sending data.</param>
  /// <param name="to">The position, in bytes, at which to stop sending data.</param>
  public ContentRangeHeaderValue(long from, long to);

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ContentRangeHeaderValue` class.</summary>
  /// <param name="from">The position, in bytes, at which to start sending data.</param>
  /// <param name="to">The position, in bytes, at which to stop sending data.</param>
  /// <param name="length">The starting or ending point of the range, in bytes.</param>
  public ContentRangeHeaderValue(long from, long to, long length);

  /// <summary>Determines whether the specified Object is equal to the current `System.Net.Http.Headers.ContentRangeHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.ContentRangeHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.ContentRangeHeaderValue` instance.</summary>
  /// <param name="input">A string that represents content range header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid content range header value information.</exception>
  /// <returns>An `System.Net.Http.Headers.ContentRangeHeaderValue` instance.</returns>
  public static ContentRangeHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.ContentRangeHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.ContentRangeHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.ContentRangeHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.ContentRangeHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out ContentRangeHeaderValue parsedValue);
}
