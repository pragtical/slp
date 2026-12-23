using System.Net.Mail;

/// <summary>Stores attachments to be sent as part of an email message.</summary>
public class AttachmentCollection : Collection<Attachment> {

  /// <summary>Releases all resources used by the `System.Net.Mail.AttachmentCollection`.</summary>
  public void Dispose();
}
