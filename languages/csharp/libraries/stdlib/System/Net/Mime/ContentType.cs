using System.Net.Mime;

/// <summary>Represents a MIME protocol Content-Type header.</summary>
public class ContentType {

  /// <summary>Gets or sets the value of the boundary parameter included in the Content-Type header represented by this instance.</summary>
  /// <returns>A `System.String` that contains the value associated with the boundary parameter.</returns>
  public string Boundary { get; set; }

  /// <summary>Gets or sets the value of the charset parameter included in the Content-Type header represented by this instance.</summary>
  /// <returns>A `System.String` that contains the value associated with the charset parameter.</returns>
  public string CharSet { get; set; }

  /// <summary>Gets or sets the media type value included in the Content-Type header represented by this instance.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation is `System.String.Empty` ("").</exception>
  /// <exception cref="T:System.FormatException">The value specified for a set operation is in a form that cannot be parsed.</exception>
  /// <returns>A `System.String` that contains the media type and subtype value. This value does not include the semicolon (;) separator that follows the subtype.</returns>
  public string MediaType { get; set; }

  /// <summary>Gets or sets the value of the name parameter included in the Content-Type header represented by this instance.</summary>
  /// <returns>A `System.String` that contains the value associated with the name parameter.</returns>
  public string Name { get; set; }

  /// <summary>Gets the dictionary that contains the parameters included in the Content-Type header represented by this instance.</summary>
  /// <returns>A writable `System.Collections.Specialized.StringDictionary` that contains name and value pairs.</returns>
  public StringDictionary Parameters { get; }

  /// <summary>Initializes a new default instance of the `System.Net.Mime.ContentType` class.</summary>
  public ContentType();

  /// <summary>Initializes a new instance of the `System.Net.Mime.ContentType` class using the specified string.</summary>
  /// <param name="contentType">A `System.String`, for example, `"text/plain; charset=us-ascii"`, that contains the MIME media type, subtype, and optional parameters.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`contentType` is `System.String.Empty` ("").</exception>
  /// <exception cref="T:System.FormatException">`contentType` is in a form that cannot be parsed.</exception>
  public ContentType(string contentType);

  /// <summary>Determines whether the content-type header of the specified `System.Net.Mime.ContentType` object is equal to the content-type header of this object.</summary>
  /// <param name="rparam">The `System.Net.Mime.ContentType` object to compare with this object.</param>
  /// <returns>`true` if the content-type headers are the same; otherwise `false`.</returns>
  public bool Equals(object rparam);

  /// <summary>Determines the hash code of the specified `System.Net.Mime.ContentType` object.</summary>
  /// <returns>An integer hash value.</returns>
  public int GetHashCode();

  /// <summary>Returns a string representation of this `System.Net.Mime.ContentType` object.</summary>
  /// <returns>A `System.String` that contains the current settings for this `System.Net.Mime.ContentType`.</returns>
  public string ToString();
}
