using System.Net.Mail;

/// <summary>Represents the format to view an email message.</summary>
public class AlternateView : AttachmentBase {

  /// <summary>Gets or sets the base URI to use for resolving relative URIs in the `System.Net.Mail.AlternateView`.</summary>
  /// <returns>The base URI to use for resolving relative URIs in the `System.Net.Mail.AlternateView`.</returns>
  public Uri BaseUri { get; set; }

  /// <summary>Gets the set of embedded resources referred to by this attachment.</summary>
  /// <returns>A `System.Net.Mail.LinkedResourceCollection` object that stores the collection of linked resources to be sent as part of an email message.</returns>
  public LinkedResourceCollection LinkedResources { get; }

  /// <summary>Initializes a new instance of `System.Net.Mail.AlternateView` with the specified `System.IO.Stream`.</summary>
  /// <param name="contentStream">A stream that contains the content for this view.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentStream` is `null`.</exception>
  public AlternateView(Stream contentStream);

  /// <summary>Initializes a new instance of `System.Net.Mail.AlternateView` with the specified `System.IO.Stream` and `System.Net.Mime.ContentType`.</summary>
  /// <param name="contentStream">A stream that contains the content for this attachment.</param>
  /// <param name="contentType">The type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentStream` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`contentType` is not a valid value.</exception>
  public AlternateView(Stream contentStream, ContentType contentType);

  /// <summary>Initializes a new instance of `System.Net.Mail.AlternateView` with the specified `System.IO.Stream` and media type.</summary>
  /// <param name="contentStream">A stream that contains the content for this attachment.</param>
  /// <param name="mediaType">The MIME media type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`contentStream` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`mediaType` is not a valid value.</exception>
  public AlternateView(Stream contentStream, string mediaType);

  /// <summary>Initializes a new instance of `System.Net.Mail.AlternateView` with the specified file name.</summary>
  /// <param name="fileName">The name of the file that contains the content for this alternate view.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred, such as a disk error.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The access requested is not permitted by the operating system for the specified file handle, such as when access is Write or ReadWrite and the file handle is set for read-only access.</exception>
  public AlternateView(string fileName);

  /// <summary>Initializes a new instance of `System.Net.Mail.AlternateView` with the specified file name and content type.</summary>
  /// <param name="fileName">The name of the file that contains the content for this alternate view.</param>
  /// <param name="contentType">The type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`contentType` is not a valid value.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred, such as a disk error.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The access requested is not permitted by the operating system for the specified file handle, such as when access is Write or ReadWrite and the file handle is set for read-only access.</exception>
  public AlternateView(string fileName, ContentType contentType);

  /// <summary>Initializes a new instance of `System.Net.Mail.AlternateView` with the specified file name and media type.</summary>
  /// <param name="fileName">The name of the file that contains the content for this alternate view.</param>
  /// <param name="mediaType">The MIME media type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`mediaType` is not a valid value.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred, such as a disk error.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The access requested is not permitted by the operating system for the specified file handle, such as when access is Write or ReadWrite and the file handle is set for read-only access.</exception>
  public AlternateView(string fileName, string mediaType);

  /// <summary>Creates a `System.Net.Mail.AlternateView` of an email message using the content specified in a `System.String`.</summary>
  /// <param name="content">The `System.String` that contains the content of the email message.</param>
  /// <exception cref="T:System.ArgumentNullException">`content` is null.</exception>
  /// <returns>An `System.Net.Mail.AlternateView` object that represents an alternate view of an email message.</returns>
  public static AlternateView CreateAlternateViewFromString(string content);

  /// <summary>Creates an `System.Net.Mail.AlternateView` of an email message using the content specified in a `System.String` and the specified MIME media type of the content.</summary>
  /// <param name="content">A `System.String` that contains the content for this attachment.</param>
  /// <param name="contentType">A `System.Net.Mime.ContentType` that describes the data in `content`.</param>
  /// <exception cref="T:System.ArgumentNullException">`content` is null.</exception>
  /// <returns>An `System.Net.Mail.AlternateView` object that represents an alternate view of an email message.</returns>
  public static AlternateView CreateAlternateViewFromString(string content, ContentType contentType);

  /// <summary>Creates an `System.Net.Mail.AlternateView` of an email message using the content specified in a `System.String`, the specified text encoding, and MIME media type of the content.</summary>
  /// <param name="content">A `System.String` that contains the content for this attachment.</param>
  /// <param name="contentEncoding">An `System.Text.Encoding`. This value can be `null`.</param>
  /// <param name="mediaType">The MIME media type of the content.</param>
  /// <exception cref="T:System.ArgumentNullException">`content` is null.</exception>
  /// <returns>An `System.Net.Mail.AlternateView` object that represents an alternate view of an email message.</returns>
  public static AlternateView CreateAlternateViewFromString(string content, Encoding contentEncoding, string mediaType);
}
