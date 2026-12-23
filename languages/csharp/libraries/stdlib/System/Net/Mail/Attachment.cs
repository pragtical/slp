using System.Net.Mail;

/// <summary>Represents an attachment to an email.</summary>
public class Attachment : AttachmentBase {

  /// <summary>Gets the MIME content disposition for this attachment.</summary>
  /// <returns>A `System.Net.Mime.ContentDisposition` that provides the presentation information for this attachment.</returns>
  public ContentDisposition ContentDisposition { get; }

  /// <summary>Gets or sets the MIME content type name value in the content type associated with this attachment.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation is `System.String.Empty` ("").</exception>
  /// <returns>A `System.String` that contains the value for the content type name represented by the `System.Net.Mime.ContentType.Name` property.</returns>
  public string Name { get; set; }

  /// <summary>Specifies the encoding for the `System.Net.Mail.Attachment``System.Net.Mail.Attachment.Name`.</summary>
  /// <returns>An `System.Text.Encoding` value that specifies the type of name encoding. The default value is determined from the name of the attachment.</returns>
  public Encoding NameEncoding { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Mail.Attachment` class with the specified stream and content type.</summary>
  /// <param name="contentStream">A readable `System.IO.Stream` that contains the content for this attachment.</param>
  /// <param name="contentType">A `System.Net.Mime.ContentType` that describes the data in `contentStream`.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentType` is `null`. -or- `contentStream` is `null`.</exception>
  public Attachment(Stream contentStream, ContentType contentType);

  /// <summary>Initializes a new instance of the `System.Net.Mail.Attachment` class with the specified stream and name.</summary>
  /// <param name="contentStream">A readable `System.IO.Stream` that contains the content for this attachment.</param>
  /// <param name="name">A `System.String` that contains the value for the `System.Net.Mime.ContentType.Name` property of the `System.Net.Mime.ContentType` associated with this attachment. This value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentStream` is `null`.</exception>
  public Attachment(Stream contentStream, string name);

  /// <summary>Initializes a new instance of the `System.Net.Mail.Attachment` class with the specified stream, name, and MIME type information.</summary>
  /// <param name="contentStream">A readable `System.IO.Stream` that contains the content for this attachment.</param>
  /// <param name="name">A `System.String` that contains the value for the `System.Net.Mime.ContentType.Name` property of the `System.Net.Mime.ContentType` associated with this attachment. This value can be `null`.</param>
  /// <param name="mediaType">A `System.String` that contains the MIME Content-Header information for this attachment. This value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentStream` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`mediaType` is not in the correct format.</exception>
  public Attachment(Stream contentStream, string name, string mediaType);

  /// <summary>Initializes a new instance of the `System.Net.Mail.Attachment` class with the specified content string.</summary>
  /// <param name="fileName">A `System.String` that contains a file path to use to create this attachment.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`fileName` is empty.</exception>
  public Attachment(string fileName);

  /// <summary>Initializes a new instance of the `System.Net.Mail.Attachment` class with the specified content string and `System.Net.Mime.ContentType`.</summary>
  /// <param name="fileName">A `System.String` that contains a file path to use to create this attachment.</param>
  /// <param name="contentType">A `System.Net.Mime.ContentType` that describes the data in `fileName`.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`contentType` is not in the correct format.</exception>
  public Attachment(string fileName, ContentType contentType);

  /// <summary>Initializes a new instance of the `System.Net.Mail.Attachment` class with the specified content string and MIME type information.</summary>
  /// <param name="fileName">A `System.String` that contains the content for this attachment.</param>
  /// <param name="mediaType">A `System.String` that contains the MIME Content-Header information for this attachment. This value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`mediaType` is not in the correct format.</exception>
  public Attachment(string fileName, string mediaType);

  /// <summary>Creates a mail attachment using the content from the specified string, and the specified `System.Net.Mime.ContentType`.</summary>
  /// <param name="content">A `System.String` that contains the content for this attachment.</param>
  /// <param name="contentType">A `System.Net.Mime.ContentType` object that represents the Multipurpose Internet Mail Exchange (MIME) protocol Content-Type header to be used.</param>
  /// <returns>An object of type `System.Net.Mail.Attachment`.</returns>
  public static Attachment CreateAttachmentFromString(string content, ContentType contentType);

  /// <summary>Creates a mail attachment using the content from the specified string, and the specified MIME content type name.</summary>
  /// <param name="content">A `System.String` that contains the content for this attachment.</param>
  /// <param name="name">The MIME content type name value in the content type associated with this attachment.</param>
  /// <returns>An object of type `System.Net.Mail.Attachment`.</returns>
  public static Attachment CreateAttachmentFromString(string content, string name);

  /// <summary>Creates a mail attachment using the content from the specified string, the specified MIME content type name, character encoding, and MIME header information for the attachment.</summary>
  /// <param name="content">A `System.String` that contains the content for this attachment.</param>
  /// <param name="name">The MIME content type name value in the content type associated with this attachment.</param>
  /// <param name="contentEncoding">An `System.Text.Encoding`. This value can be `null`.</param>
  /// <param name="mediaType">A `System.String` that contains the MIME Content-Header information for this attachment. This value can be `null`.</param>
  /// <returns>An object of type `System.Net.Mail.Attachment`.</returns>
  public static Attachment CreateAttachmentFromString(string content, string name, Encoding contentEncoding, string mediaType);
}
