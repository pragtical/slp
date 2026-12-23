using System.Net.Http.Headers;

/// <summary>Represents the value of the Content-Disposition header.</summary>
public class ContentDispositionHeaderValue {

  /// <summary>The date at which the file was created.</summary>
  /// <returns>The file creation date.</returns>
  public Nullable<DateTimeOffset> CreationDate { get; set; }

  /// <summary>The disposition type for a content body part.</summary>
  /// <returns>The disposition type.</returns>
  public string DispositionType { get; set; }

  /// <summary>A suggestion for how to construct a filename for storing the message payload to be used if the entity is detached and stored in a separate file.</summary>
  /// <returns>A suggested filename.</returns>
  public string FileName { get; set; }

  /// <summary>A suggestion for how to construct filenames for storing message payloads to be used if the entities are detached and stored in a separate files.</summary>
  /// <returns>A suggested filename of the form filename*.</returns>
  public string FileNameStar { get; set; }

  /// <summary>The date when the file was last modified.</summary>
  /// <returns>The file modification date.</returns>
  public Nullable<DateTimeOffset> ModificationDate { get; set; }

  /// <summary>The name for a content body part.</summary>
  /// <returns>The name for the content body part.</returns>
  public string Name { get; set; }

  /// <summary>A set of parameters included the Content-Disposition header.</summary>
  /// <returns>A collection of parameters.</returns>
  public ICollection<NameValueHeaderValue> Parameters { get; }

  /// <summary>The date the file was last read.</summary>
  /// <returns>The last read date.</returns>
  public Nullable<DateTimeOffset> ReadDate { get; set; }

  /// <summary>The approximate size, in bytes, of the file.</summary>
  /// <returns>The approximate size, in bytes.</returns>
  public Nullable<long> Size { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Http.Headers.ContentDispositionHeaderValue` class.</summary>
  /// <param name="dispositionType">A string that contains a `System.Net.Http.Headers.ContentDispositionHeaderValue`.</param>
  public ContentDispositionHeaderValue(string dispositionType);

  /// <summary>Determines whether the specified `System.Object` is equal to the current `System.Net.Http.Headers.ContentDispositionHeaderValue` object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified `System.Object` is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for an `System.Net.Http.Headers.ContentDispositionHeaderValue` object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Converts a string to an `System.Net.Http.Headers.ContentDispositionHeaderValue` instance.</summary>
  /// <param name="input">A string that represents content disposition header value information.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is a `null` reference.</exception>
  /// <exception cref="T:System.FormatException">`input` is not valid content disposition header value information.</exception>
  /// <returns>An `System.Net.Http.Headers.ContentDispositionHeaderValue` instance.</returns>
  public static ContentDispositionHeaderValue Parse(string input);

  /// <summary>Returns a string that represents the current `System.Net.Http.Headers.ContentDispositionHeaderValue` object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();

  /// <summary>Determines whether a string is valid `System.Net.Http.Headers.ContentDispositionHeaderValue` information.</summary>
  /// <param name="input">The string to validate.</param>
  /// <param name="parsedValue">The `System.Net.Http.Headers.ContentDispositionHeaderValue` version of the string.</param>
  /// <returns>`true` if `input` is valid `System.Net.Http.Headers.ContentDispositionHeaderValue` information; otherwise, `false`.</returns>
  public static bool TryParse(string input, out ContentDispositionHeaderValue parsedValue);
}
