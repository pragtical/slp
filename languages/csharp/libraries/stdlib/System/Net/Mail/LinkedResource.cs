using System.Net.Mail;

/// <summary>Represents an embedded external resource in an email attachment, such as an image in an HTML attachment.</summary>
public class LinkedResource : AttachmentBase {

  /// <summary>Gets or sets a URI that the resource must match.</summary>
  /// <returns>If `System.Net.Mail.LinkedResource.ContentLink` is a relative URI, the recipient of the message must resolve it.</returns>
  public Uri ContentLink { get; set; }

  /// <summary>Initializes a new instance of `System.Net.Mail.LinkedResource` using the supplied `System.IO.Stream`.</summary>
  /// <param name="contentStream">A stream that contains the content for this embedded resource.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentStream` is `null`.</exception>
  public LinkedResource(Stream contentStream);

  /// <summary>Initializes a new instance of `System.Net.Mail.LinkedResource` with the values supplied by `System.IO.Stream` and `System.Net.Mime.ContentType`.</summary>
  /// <param name="contentStream">A stream that contains the content for this embedded resource.</param>
  /// <param name="contentType">The type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentStream` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`contentType` is not a valid value.</exception>
  public LinkedResource(Stream contentStream, ContentType contentType);

  /// <summary>Initializes a new instance of `System.Net.Mail.LinkedResource` with the specified `System.IO.Stream` and media type.</summary>
  /// <param name="contentStream">A stream that contains the content for this embedded resource.</param>
  /// <param name="mediaType">The MIME media type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentStream` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`mediaType` is not a valid value.</exception>
  public LinkedResource(Stream contentStream, string mediaType);

  /// <summary>Initializes a new instance of `System.Net.Mail.LinkedResource` using the specified file name.</summary>
  /// <param name="fileName">The file name holding the content for this embedded resource.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  public LinkedResource(string fileName);

  /// <summary>Initializes a new instance of `System.Net.Mail.LinkedResource` with the specified file name and content type.</summary>
  /// <param name="fileName">The file name that holds the content for this embedded resource.</param>
  /// <param name="contentType">The type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`contentType` is not a valid value.</exception>
  public LinkedResource(string fileName, ContentType contentType);

  /// <summary>Initializes a new instance of `System.Net.Mail.LinkedResource` with the specified file name and media type.</summary>
  /// <param name="fileName">The file name that holds the content for this embedded resource.</param>
  /// <param name="mediaType">The MIME media type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`mediaType` is not a valid value.</exception>
  public LinkedResource(string fileName, string mediaType);

  /// <summary>Creates a `System.Net.Mail.LinkedResource` object from a string to be included in an email attachment as an embedded resource. The default media type is plain text, and the default content type is ASCII.</summary>
  /// <param name="content">A string that contains the embedded resource to be included in the email attachment.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified content string is null.</exception>
  /// <returns>A `System.Net.Mail.LinkedResource` object that contains the embedded resource to be included in the email attachment.</returns>
  public static LinkedResource CreateLinkedResourceFromString(string content);

  /// <summary>Creates a `System.Net.Mail.LinkedResource` object from a string to be included in an email attachment as an embedded resource, with the specified content type, and media type as plain text.</summary>
  /// <param name="content">A string that contains the embedded resource to be included in the email attachment.</param>
  /// <param name="contentType">The type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified content string is null.</exception>
  /// <returns>A `System.Net.Mail.LinkedResource` object that contains the embedded resource to be included in the email attachment.</returns>
  public static LinkedResource CreateLinkedResourceFromString(string content, ContentType contentType);

  /// <summary>Creates a `System.Net.Mail.LinkedResource` object from a string to be included in an email attachment as an embedded resource, with the specified content type, and media type.</summary>
  /// <param name="content">A string that contains the embedded resource to be included in the email attachment.</param>
  /// <param name="contentEncoding">The type of the content.</param>
  /// <param name="mediaType">The MIME media type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified content string is null.</exception>
  /// <returns>A `System.Net.Mail.LinkedResource` object that contains the embedded resource to be included in the email attachment.</returns>
  public static LinkedResource CreateLinkedResourceFromString(string content, Encoding contentEncoding, string mediaType);
}
