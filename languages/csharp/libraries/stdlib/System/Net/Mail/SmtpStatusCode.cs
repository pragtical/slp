using System.Net.Mail;

/// <summary>Specifies the outcome of sending email by using the `System.Net.Mail.SmtpClient` class.</summary>
public enum SmtpStatusCode {

  /// <summary>The transaction could not occur. You receive this error when the specified SMTP host cannot be found.</summary>
  GeneralFailure,

  /// <summary>A system status or system Help reply.</summary>
  SystemStatus,

  /// <summary>A Help message was returned by the service.</summary>
  HelpMessage,

  /// <summary>The SMTP service is ready.</summary>
  ServiceReady,

  /// <summary>The SMTP service is closing the transmission channel.</summary>
  ServiceClosingTransmissionChannel,

  /// <summary>The email was successfully sent to the SMTP service.</summary>
  Ok,

  /// <summary>The user mailbox is not located on the receiving server; the server forwards the email.</summary>
  UserNotLocalWillForward,

  /// <summary>The specified user is not local, but the receiving SMTP service accepted the message and attempted to deliver it. This status code is defined in RFC 1123, which is available at https://www.ietf.org.</summary>
  CannotVerifyUserWillAttemptDelivery,

  /// <summary>The SMTP service is ready to receive the email content.</summary>
  StartMailInput,

  /// <summary>The SMTP service is not available; the server is closing the transmission channel.</summary>
  ServiceNotAvailable,

  /// <summary>The destination mailbox is in use.</summary>
  MailboxBusy,

  /// <summary>The SMTP service cannot complete the request. This error can occur if the client's IP address cannot be resolved (that is, a reverse lookup failed). You can also receive this error if the client domain has been identified as an open relay or source for unsolicited email (spam). For details, see RFC 2505, which is available at https://www.ietf.org.</summary>
  LocalErrorInProcessing,

  /// <summary>The SMTP service does not have sufficient storage to complete the request.</summary>
  InsufficientStorage,

  /// <summary>The client was not authenticated or is not allowed to send mail using the specified SMTP host.</summary>
  ClientNotPermitted,

  /// <summary>The SMTP service does not recognize the specified command.</summary>
  CommandUnrecognized,

  /// <summary>The syntax used to specify a command or parameter is incorrect.</summary>
  SyntaxError,

  /// <summary>The SMTP service does not implement the specified command.</summary>
  CommandNotImplemented,

  /// <summary>The commands were sent in the incorrect sequence.</summary>
  BadCommandSequence,

  /// <summary>The SMTP service does not implement the specified command parameter.</summary>
  CommandParameterNotImplemented,

  /// <summary>The SMTP server is configured to accept only TLS connections, and the SMTP client is attempting to connect by using a non-TLS connection. The solution is for the user to set EnableSsl=true on the SMTP Client.</summary>
  MustIssueStartTlsFirst,

  /// <summary>The destination mailbox was not found or could not be accessed.</summary>
  MailboxUnavailable,

  /// <summary>The user mailbox is not located on the receiving server. You should resend using the supplied address information.</summary>
  UserNotLocalTryAlternatePath,

  /// <summary>The message is too large to be stored in the destination mailbox.</summary>
  ExceededStorageAllocation,

  /// <summary>The syntax used to specify the destination mailbox is incorrect.</summary>
  MailboxNameNotAllowed,

  /// <summary>The transaction failed.</summary>
  TransactionFailed,
}
