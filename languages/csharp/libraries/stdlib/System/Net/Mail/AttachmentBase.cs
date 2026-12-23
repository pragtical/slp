using System.Net.Mail;

/// <summary>Base class that represents an email attachment. Classes `System.Net.Mail.Attachment`, `System.Net.Mail.AlternateView`, and `System.Net.Mail.LinkedResource` derive from this class.</summary>
public class AttachmentBase {

  /// <summary>Gets or sets the MIME content ID for this attachment.</summary>
  /// <exception cref="T:System.ArgumentNullException">Attempted to set `System.Net.Mail.AttachmentBase.ContentId` to `null`.</exception>
  /// <returns>A `System.String` holding the content ID.</returns>
  public string ContentId { get; set; }

  /// <summary>Gets the content stream of this attachment.</summary>
  /// <returns>The content stream of this attachment.</returns>
  public Stream ContentStream { get; }

  /// <summary>Gets the content type of this attachment.</summary>
  /// <returns>The content type for this attachment.</returns>
  public ContentType ContentType { get; set; }

  /// <summary>Gets or sets the encoding of this attachment.</summary>
  /// <returns>The encoding for this attachment.</returns>
  public TransferEncoding TransferEncoding { get; set; }

  /// <summary>Releases the resources used by the `System.Net.Mail.AttachmentBase`.</summary>
  public void Dispose();
}
