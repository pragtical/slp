using System.Net.Mail;

/// <summary>Represents an email message that can be sent using the `System.Net.Mail.SmtpClient` class.</summary>
public class MailMessage {

  /// <summary>Gets the attachment collection used to store alternate forms of the message body.</summary>
  /// <returns>A writable `System.Net.Mail.AlternateViewCollection`.</returns>
  public AlternateViewCollection AlternateViews { get; }

  /// <summary>Gets the attachment collection used to store data attached to this email message.</summary>
  /// <returns>A writable `System.Net.Mail.AttachmentCollection`.</returns>
  public AttachmentCollection Attachments { get; }

  /// <summary>Gets the address collection that contains the blind carbon copy (BCC) recipients for this email message.</summary>
  /// <returns>A writable `System.Net.Mail.MailAddressCollection` object.</returns>
  public MailAddressCollection Bcc { get; }

  /// <summary>Gets or sets the message body.</summary>
  /// <returns>A `System.String` value that contains the body text.</returns>
  public string Body { get; set; }

  /// <summary>Gets or sets the encoding used to encode the message body.</summary>
  /// <returns>An `System.Text.Encoding` applied to the contents of the `System.Net.Mail.MailMessage.Body`.</returns>
  public Encoding BodyEncoding { get; set; }

  /// <summary>Gets or sets the transfer encoding used to encode the message body.</summary>
  /// <returns>A `System.Net.Mime.TransferEncoding` applied to the contents of the `System.Net.Mail.MailMessage.Body`.</returns>
  public TransferEncoding BodyTransferEncoding { get; set; }

  /// <summary>Gets the address collection that contains the carbon copy (CC) recipients for this email message.</summary>
  /// <returns>A writable `System.Net.Mail.MailAddressCollection` object.</returns>
  public MailAddressCollection CC { get; }

  /// <summary>Gets or sets the delivery notifications for this email message.</summary>
  /// <returns>A `System.Net.Mail.DeliveryNotificationOptions` value that contains the delivery notifications for this message.</returns>
  public DeliveryNotificationOptions DeliveryNotificationOptions { get; set; }

  /// <summary>Gets or sets the from address for this email message.</summary>
  /// <returns>A `System.Net.Mail.MailAddress` that contains the from address information.</returns>
  public MailAddress From { get; set; }

  /// <summary>Gets the email headers that are transmitted with this email message.</summary>
  /// <returns>A `System.Collections.Specialized.NameValueCollection` that contains the email headers.</returns>
  public NameValueCollection Headers { get; }

  /// <summary>Gets or sets the encoding used for the user-defined custom headers for this email message.</summary>
  /// <returns>The encoding used for user-defined custom headers for this email message.</returns>
  public Encoding HeadersEncoding { get; set; }

  /// <summary>Gets or sets a value indicating whether the mail message body is in HTML.</summary>
  /// <returns>`true` if the message body is in HTML; else `false`. The default is `false`.</returns>
  public bool IsBodyHtml { get; set; }

  /// <summary>Gets or sets the priority of this email message.</summary>
  /// <returns>A `System.Net.Mail.MailPriority` that contains the priority of this message.</returns>
  public MailPriority Priority { get; set; }

  /// <summary>Gets or sets the ReplyTo address for the mail message.</summary>
  /// <returns>A MailAddress that indicates the value of the `System.Net.Mail.MailMessage.ReplyTo` field.</returns>
  public MailAddress ReplyTo { get; set; }

  /// <summary>Gets the list of addresses to reply to for the mail message.</summary>
  /// <returns>The list of the addresses to reply to for the mail message.</returns>
  public MailAddressCollection ReplyToList { get; }

  /// <summary>Gets or sets the sender's address for this email message.</summary>
  /// <returns>A `System.Net.Mail.MailAddress` that contains the sender's address information.</returns>
  public MailAddress Sender { get; set; }

  /// <summary>Gets or sets the subject line for this email message.</summary>
  /// <returns>A `System.String` that contains the subject content.</returns>
  public string Subject { get; set; }

  /// <summary>Gets or sets the encoding used for the subject content for this email message.</summary>
  /// <returns>An `System.Text.Encoding` that was used to encode the `System.Net.Mail.MailMessage.Subject` property.</returns>
  public Encoding SubjectEncoding { get; set; }

  /// <summary>Gets the address collection that contains the recipients of this email message.</summary>
  /// <returns>A writable `System.Net.Mail.MailAddressCollection` object.</returns>
  public MailAddressCollection To { get; }

  /// <summary>Initializes an empty instance of the `System.Net.Mail.MailMessage` class.</summary>
  public MailMessage();

  /// <summary>Initializes a new instance of the `System.Net.Mail.MailMessage` class by using the specified `System.Net.Mail.MailAddress` class objects.</summary>
  /// <param name="from">A `System.Net.Mail.MailAddress` that contains the address of the sender of the email message.</param>
  /// <param name="to">A `System.Net.Mail.MailAddress` that contains the address of the recipient of the email message.</param>
  /// <exception cref="T:System.ArgumentNullException">`from` is `null`. -or- `to` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`from` or `to` is malformed.</exception>
  public MailMessage(MailAddress from, MailAddress to);

  /// <summary>Initializes a new instance of the `System.Net.Mail.MailMessage` class by using the specified `System.String` class objects.</summary>
  /// <param name="from">A `System.String` that contains the address of the sender of the email message.</param>
  /// <param name="to">A `System.String` that contains the addresses of the recipients of the email message. Multiple email addresses must be separated with a comma character (",").</param>
  /// <exception cref="T:System.ArgumentNullException">`from` is `null`. -or- `to` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`from` is `System.String.Empty` (""). -or- `to` is `System.String.Empty` ("").</exception>
  /// <exception cref="T:System.FormatException">`from` or `to` is malformed.</exception>
  public MailMessage(string from, string to);

  /// <summary>Initializes a new instance of the `System.Net.Mail.MailMessage` class.</summary>
  /// <param name="from">A `System.String` that contains the address of the sender of the email message.</param>
  /// <param name="to">A `System.String` that contains the addresses of the recipients of the email message. Multiple email addresses must be separated with a comma character (",").</param>
  /// <param name="subject">A `System.String` that contains the subject text.</param>
  /// <param name="body">A `System.String` that contains the message body.</param>
  /// <exception cref="T:System.ArgumentNullException">`from` is `null`. -or- `to` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`from` is `System.String.Empty` (""). -or- `to` is `System.String.Empty` ("").</exception>
  /// <exception cref="T:System.FormatException">`from` or `to` is malformed.</exception>
  public MailMessage(string from, string to, string subject, string body);

  /// <summary>Releases all resources used by the `System.Net.Mail.MailMessage`.</summary>
  public void Dispose();
}
