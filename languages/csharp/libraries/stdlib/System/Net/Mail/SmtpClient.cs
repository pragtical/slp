using System.Net.Mail;

/// <summary>Sends email by using the Simple Mail Transfer Protocol (SMTP). The `System.Net.Mail.SmtpClient` type is not recommended for new development; for more information, see the Remarks section.</summary>
public class SmtpClient {

  /// <summary>Specify which certificates should be used to establish the Secure Sockets Layer (SSL) connection.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509CertificateCollection`, holding one or more client certificates. The default value is derived from the mail configuration attributes in a configuration file.</returns>
  public X509CertificateCollection ClientCertificates { get; }

  /// <summary>Gets or sets the credentials used to authenticate the sender.</summary>
  /// <exception cref="T:System.InvalidOperationException">You cannot change the value of this property when an email is being sent.</exception>
  /// <returns>An `System.Net.ICredentialsByHost` that represents the credentials to use for authentication; or `null` if no credentials have been specified.</returns>
  public ICredentialsByHost Credentials { get; set; }

  /// <summary>Gets or sets the delivery format used by `System.Net.Mail.SmtpClient` to send email.</summary>
  /// <returns>The delivery format used by `System.Net.Mail.SmtpClient`.</returns>
  public SmtpDeliveryFormat DeliveryFormat { get; set; }

  /// <summary>Specifies how outgoing email messages will be handled.</summary>
  /// <returns>An `System.Net.Mail.SmtpDeliveryMethod` that indicates how email messages are delivered.</returns>
  public SmtpDeliveryMethod DeliveryMethod { get; set; }

  /// <summary>Specify whether the `System.Net.Mail.SmtpClient` uses Secure Sockets Layer (SSL) to encrypt the connection.</summary>
  /// <returns>`true` if the `System.Net.Mail.SmtpClient` uses SSL; otherwise, `false`. The default is `false`.</returns>
  public bool EnableSsl { get; set; }

  /// <summary>Gets or sets the name or IP address of the host used for SMTP transactions.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation is equal to `System.String.Empty` ("").</exception>
  /// <exception cref="T:System.InvalidOperationException">You cannot change the value of this property when an email is being sent.</exception>
  /// <returns>A `System.String` that contains the name or IP address of the computer to use for SMTP transactions.</returns>
  public string Host { get; set; }

  /// <summary>Gets or sets the folder where applications save mail messages to be processed by the local SMTP server.</summary>
  /// <returns>A `System.String` that specifies the pickup directory for mail messages.</returns>
  public string PickupDirectoryLocation { get; set; }

  /// <summary>Gets or sets the port used for SMTP transactions.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than or equal to zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">You cannot change the value of this property when an email is being sent.</exception>
  /// <returns>An `System.Int32` that contains the port number on the SMTP host. The default value is 25.</returns>
  public int Port { get; set; }

  /// <summary>Gets the network connection used to transmit the email message.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.Mail.SmtpClient.Host` is `null` or the empty string (""). -or- `System.Net.Mail.SmtpClient.Port` is zero.</exception>
  /// <returns>A `System.Net.ServicePoint` that connects to the `System.Net.Mail.SmtpClient.Host` property used for SMTP.</returns>
  public ServicePoint ServicePoint { get; }

  /// <summary>Gets or sets the Service Provider Name (SPN) to use for authentication when using extended protection.</summary>
  /// <returns>A `System.String` that specifies the SPN to use for extended protection. The default value for this SPN is of the form "SMTPSVC/&lt;host&gt;" where &lt;host&gt; is the hostname of the SMTP mail server.</returns>
  public string TargetName { get; set; }

  /// <summary>Gets or sets a value that specifies the amount of time after which a synchronous `erload:System.Net.Mail.SmtpClient.Send` call times out.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation was less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">You cannot change the value of this property when an email is being sent.</exception>
  /// <returns>An `System.Int32` that specifies the time-out value in milliseconds. The default value is 100,000 (100 seconds).</returns>
  public int Timeout { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that controls whether the `System.Net.CredentialCache.DefaultCredentials` are sent with requests.</summary>
  /// <exception cref="T:System.InvalidOperationException">You cannot change the value of this property when an email is being sent.</exception>
  /// <returns>`true` if the default credentials are used; otherwise `false`. The default value is `false`.</returns>
  public bool UseDefaultCredentials { get; set; }

  /// <summary>Occurs when an asynchronous email send operation completes.</summary>
  public event SendCompletedEventHandler SendCompleted;

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpClient` class by using configuration file settings.</summary>
  public SmtpClient();

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpClient` class that sends email by using the specified SMTP server.</summary>
  /// <param name="host">A `System.String` that contains the name or IP address of the host computer used for SMTP transactions.</param>
  public SmtpClient(string host);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpClient` class that sends email by using the specified SMTP server and port.</summary>
  /// <param name="host">A `System.String` that contains the name or IP address of the host used for SMTP transactions.</param>
  /// <param name="port">An `System.Int32` greater than zero that contains the port to be used on `host`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`port` cannot be less than zero.</exception>
  public SmtpClient(string host, int port);

  /// <summary>Sends a QUIT message to the SMTP server, gracefully ends the TCP connection, and releases all resources used by the current instance of the `System.Net.Mail.SmtpClient` class.</summary>
  public void Dispose();

  /// <summary>Sends the specified message to an SMTP server for delivery.</summary>
  /// <param name="message">A `System.Net.Mail.MailMessage` that contains the message to send.</param>
  /// <exception cref="T:System.ArgumentNullException">`message` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.Mail.SmtpClient` has another send operation already in progress. -or- `System.Net.Mail.MailMessage.From` is `null`. -or- There are no recipients specified in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, and `System.Net.Mail.MailMessage.Bcc` properties. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is `null`. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is equal to the empty string (""). -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Port` is zero, a negative number, or greater than 65,535.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpException">The connection to the SMTP server failed. -or- Authentication failed. -or- The operation timed out. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true` but the `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.SpecifiedPickupDirectory` or `System.Net.Mail.SmtpDeliveryMethod.PickupDirectoryFromIis`. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true,` but the SMTP mail server did not advertise STARTTLS in the response to the EHLO command.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientException">The `message` could not be delivered to one of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientsException">The `message` could not be delivered to two or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  public void Send(MailMessage message);

  /// <summary>Sends the specified email message to an SMTP server for delivery. The message sender, recipients, subject, and message body are specified using `System.String` objects.</summary>
  /// <param name="from">A `System.String` that contains the address information of the message sender.</param>
  /// <param name="recipients">A `System.String` that contains the addresses that the message is sent to.</param>
  /// <param name="subject">A `System.String` that contains the subject line for the message.</param>
  /// <param name="body">A `System.String` that contains the message body.</param>
  /// <exception cref="T:System.ArgumentNullException">`from` is `null`. -or- `recipients` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`from` is `System.String.Empty`. -or- `recipients` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.Mail.SmtpClient` has another send operation already in progress. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is `null`. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is equal to the empty string (""). -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Port` is zero, a negative number, or greater than 65,535.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpException">The connection to the SMTP server failed. -or- Authentication failed. -or- The operation timed out. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true` but the `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.SpecifiedPickupDirectory` or `System.Net.Mail.SmtpDeliveryMethod.PickupDirectoryFromIis`. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true,` but the SMTP mail server did not advertise STARTTLS in the response to the EHLO command.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientException">The message could not be delivered to one of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientsException">The message could not be delivered to two or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  public void Send(string from, string recipients, string subject, string body);

  /// <summary>Sends the specified email message to an SMTP server for delivery. This method does not block the calling thread and allows the caller to pass an object to the method that is invoked when the operation completes.</summary>
  /// <param name="message">A `System.Net.Mail.MailMessage` that contains the message to send.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`message` is `null`. -or- `System.Net.Mail.MailMessage.From` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.Mail.SmtpClient` has another send operation already in progress. -or- There are no recipients specified in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, and `System.Net.Mail.MailMessage.Bcc` properties. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is `null`. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is equal to the empty string (""). -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Port` is zero, a negative number, or greater than 65,535.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpException">The connection to the SMTP server failed. -or- Authentication failed. -or- The operation timed out. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true` but the `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.SpecifiedPickupDirectory` or `System.Net.Mail.SmtpDeliveryMethod.PickupDirectoryFromIis`. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true,` but the SMTP mail server did not advertise STARTTLS in the response to the EHLO command. -or- The `message` could not be delivered to one or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientException">The `message` could not be delivered to one of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientsException">The `message` could not be delivered to two or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  public void SendAsync(MailMessage message, object userToken);

  /// <summary>Sends an email message to an SMTP server for delivery. The message sender, recipients, subject, and message body are specified using `System.String` objects. This method does not block the calling thread and allows the caller to pass an object to the method that is invoked when the operation completes.</summary>
  /// <param name="from">A `System.String` that contains the address information of the message sender.</param>
  /// <param name="recipients">A `System.String` that contains the address that the message is sent to.</param>
  /// <param name="subject">A `System.String` that contains the subject line for the message.</param>
  /// <param name="body">A `System.String` that contains the message body.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`from` is `null`. -or- `recipients` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`from` is `System.String.Empty`. -or- `recipients` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.Mail.SmtpClient` has a `erload:System.Net.Mail.SmtpClient.SendAsync` call in progress. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is `null`. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is equal to the empty string (""). -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Port` is zero, a negative number, or greater than 65,535.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpException">The connection to the SMTP server failed. -or- Authentication failed. -or- The operation timed out. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true` but the `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.SpecifiedPickupDirectory` or `System.Net.Mail.SmtpDeliveryMethod.PickupDirectoryFromIis`. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true,` but the SMTP mail server did not advertise STARTTLS in the response to the EHLO command. -or- The message could not be delivered to one or more of the recipients in `recipients`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientException">The message could not be delivered to one of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientsException">The message could not be delivered to two or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  public void SendAsync(string from, string recipients, string subject, string body, object userToken);

  /// <summary>Cancels an asynchronous operation to send an email message.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  public void SendAsyncCancel();

  /// <summary>Sends the specified message to an SMTP server for delivery as an asynchronous operation.</summary>
  /// <param name="message">A `System.Net.Mail.MailMessage` that contains the message to send.</param>
  /// <exception cref="T:System.ArgumentNullException">`message` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.Mail.SmtpClient` has another send operation already in progress. -or- There are no recipients specified in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, and `System.Net.Mail.MailMessage.Bcc` properties. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is `null`. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is equal to the empty string (""). -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Port` is zero, a negative number, or greater than 65,535.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpException">The connection to the SMTP server failed. -or- Authentication failed. -or- The operation timed out. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true` but the `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.SpecifiedPickupDirectory` or `System.Net.Mail.SmtpDeliveryMethod.PickupDirectoryFromIis`. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true,` but the SMTP mail server did not advertise STARTTLS in the response to the EHLO command. -or- The `message` could not be delivered to one or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientException">The `message` could not be delivered to one of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientsException">The `message` could not be delivered to two or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task SendMailAsync(MailMessage message);

  /// <summary>Sends the specified message to an SMTP server for delivery as an asynchronous operation.</summary>
  /// <param name="message">The message to send.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`message` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.Mail.SmtpClient` has another send operation already in progress. -or- `System.Net.Mail.MailMessage.From` is `null`. -or- There are no recipients specified in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, and `System.Net.Mail.MailMessage.Bcc` properties. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is `null`. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is equal to the empty string (""). -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Port` is zero, a negative number, or greater than 65,535.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpException">The connection to the SMTP server failed. -or- Authentication failed. -or- The operation timed out. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true` but the `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.SpecifiedPickupDirectory` or `System.Net.Mail.SmtpDeliveryMethod.PickupDirectoryFromIis`. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true,` but the SMTP mail server did not advertise STARTTLS in the response to the EHLO command. -or- The `message` could not be delivered to one or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientException">The `message` could not be delivered to one of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientsException">The `message` could not be delivered to two or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task SendMailAsync(MailMessage message, CancellationToken cancellationToken);

  /// <summary>Sends the specified message to an SMTP server for delivery as an asynchronous operation. The message sender, recipients, subject, and message body are specified using `System.String` objects.</summary>
  /// <param name="from">A `System.String` that contains the address information of the message sender.</param>
  /// <param name="recipients">A `System.String` that contains the addresses that the message is sent to.</param>
  /// <param name="subject">A `System.String` that contains the subject line for the message.</param>
  /// <param name="body">A `System.String` that contains the message body.</param>
  /// <exception cref="T:System.ArgumentNullException">`from` is `null`. -or- `recipients` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`from` is `System.String.Empty`. -or- `recipients` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.Mail.SmtpClient` has another send operation already in progress. -or- `System.Net.Mail.MailMessage.From` is `null`. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is `null`. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is equal to the empty string (""). -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Port` is zero, a negative number, or greater than 65,535.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpException">The connection to the SMTP server failed. -or- Authentication failed. -or- The operation timed out. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true` but the `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.SpecifiedPickupDirectory` or `System.Net.Mail.SmtpDeliveryMethod.PickupDirectoryFromIis`. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true,` but the SMTP mail server did not advertise STARTTLS in the response to the EHLO command. -or- The message could not be delivered to one or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientException">The message could not be delivered to one of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientsException">The message could not be delivered to two or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task SendMailAsync(string from, string recipients, string subject, string body);

  /// <summary>Sends the specified message to an SMTP server for delivery as an asynchronous operation, using the specified sender, recipients, subject, and body strings.</summary>
  /// <param name="from">The address information of the message sender.</param>
  /// <param name="recipients">The addresses that the message is sent to.</param>
  /// <param name="subject">The subject line for the message.</param>
  /// <param name="body">The message body.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`from` is `null`. -or- `recipients` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`from` is `System.String.Empty`. -or- `recipients` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.Mail.SmtpClient` has another send operation already in progress. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is `null`. -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Host` is equal to the empty string (""). -or- `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.Network` and `System.Net.Mail.SmtpClient.Port` is zero, a negative number, or greater than 65,535.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object has been disposed.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpException">The connection to the SMTP server failed. -or- Authentication failed. -or- The operation timed out. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true` but the `System.Net.Mail.SmtpClient.DeliveryMethod` property is set to `System.Net.Mail.SmtpDeliveryMethod.SpecifiedPickupDirectory` or `System.Net.Mail.SmtpDeliveryMethod.PickupDirectoryFromIis`. -or- `System.Net.Mail.SmtpClient.EnableSsl` is set to `true,` but the SMTP mail server did not advertise STARTTLS in the response to the EHLO command. -or- The message could not be delivered to one or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientException">The message could not be delivered to one of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.Net.Mail.SmtpFailedRecipientsException">The message could not be delivered to two or more of the recipients in `System.Net.Mail.MailMessage.To`, `System.Net.Mail.MailMessage.CC`, or `System.Net.Mail.MailMessage.Bcc`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task SendMailAsync(string from, string recipients, string subject, string body, CancellationToken cancellationToken);
}
