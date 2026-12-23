using System.Net.Mime;

/// <summary>Represents a MIME protocol Content-Disposition header.</summary>
public class ContentDisposition {

  /// <summary>Gets or sets the creation date for a file attachment.</summary>
  /// <returns>A `System.DateTime` value that indicates the file creation date; otherwise, `System.DateTime.MinValue` if no date was specified.</returns>
  public DateTime CreationDate { get; set; }

  /// <summary>Gets or sets the disposition type for an email attachment.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation is equal to `System.String.Empty` ("").</exception>
  /// <returns>A `System.String` that contains the disposition type. The value is not restricted but is typically one of the `System.Net.Mime.ContentDisposition.DispositionType` values.</returns>
  public string DispositionType { get; set; }

  /// <summary>Gets or sets the suggested file name for an email attachment.</summary>
  /// <returns>A `System.String` that contains the file name.</returns>
  public string FileName { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that determines the disposition type (Inline or Attachment) for an email attachment.</summary>
  /// <returns>`true` if content in the attachment is presented inline as part of the email body; otherwise, `false`.</returns>
  public bool Inline { get; set; }

  /// <summary>Gets or sets the modification date for a file attachment.</summary>
  /// <returns>A `System.DateTime` value that indicates the file modification date; otherwise, `System.DateTime.MinValue` if no date was specified.</returns>
  public DateTime ModificationDate { get; set; }

  /// <summary>Gets the parameters included in the Content-Disposition header represented by this instance.</summary>
  /// <returns>A writable `System.Collections.Specialized.StringDictionary` that contains parameter name/value pairs.</returns>
  public StringDictionary Parameters { get; }

  /// <summary>Gets or sets the read date for a file attachment.</summary>
  /// <returns>A `System.DateTime` value that indicates the file read date; otherwise, `System.DateTime.MinValue` if no date was specified.</returns>
  public DateTime ReadDate { get; set; }

  /// <summary>Gets or sets the size of a file attachment.</summary>
  /// <returns>A `System.Int32` that specifies the number of bytes in the file attachment. The default value is -1, which indicates that the file size is unknown.</returns>
  public long Size { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Mime.ContentDisposition` class with a `System.Net.Mime.ContentDisposition.DispositionType` of `System.Net.Mime.DispositionTypeNames.Attachment`.</summary>
  public ContentDisposition();

  /// <summary>Initializes a new instance of the `System.Net.Mime.ContentDisposition` class with the specified disposition information.</summary>
  /// <param name="disposition">A `System.Net.Mime.DispositionTypeNames` value that contains the disposition.</param>
  /// <exception cref="T:System.FormatException">`disposition` is `null` or equal to `System.String.Empty` ("").</exception>
  public ContentDisposition(string disposition);

  /// <summary>Determines whether the content-disposition header of the specified `System.Net.Mime.ContentDisposition` object is equal to the content-disposition header of this object.</summary>
  /// <param name="rparam">The `System.Net.Mime.ContentDisposition` object to compare with this object.</param>
  /// <returns>`true` if the content-disposition headers are the same; otherwise `false`.</returns>
  public bool Equals(object rparam);

  /// <summary>Determines the hash code of the specified `System.Net.Mime.ContentDisposition` object.</summary>
  /// <returns>An integer hash value.</returns>
  public int GetHashCode();

  /// <summary>Returns a `System.String` representation of this instance.</summary>
  /// <returns>A `System.String` that contains the property values for this instance.</returns>
  public string ToString();
}
