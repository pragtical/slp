using System.Net.Mail;

/// <summary>The exception that is thrown when email is sent using an `System.Net.Mail.SmtpClient` and cannot be delivered to all recipients.</summary>
public class SmtpFailedRecipientsException : SmtpFailedRecipientException {

  /// <summary>Gets one or more `System.Net.Mail.SmtpFailedRecipientException`s that indicate the email recipients with SMTP delivery errors.</summary>
  /// <returns>An array of type `System.Net.Mail.SmtpFailedRecipientException` that lists the recipients with delivery errors.</returns>
  public SmtpFailedRecipientException[] InnerExceptions { get; }

  /// <summary>Initializes an empty instance of the `System.Net.Mail.SmtpFailedRecipientsException` class.</summary>
  public SmtpFailedRecipientsException();

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpFailedRecipientsException` class with the specified `System.String`.</summary>
  /// <param name="message">The exception message.</param>
  public SmtpFailedRecipientsException(string message);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpFailedRecipientsException` class with the specified `System.String` and inner `System.Exception`.</summary>
  /// <param name="message">The exception message.</param>
  /// <param name="innerException">The inner exception.</param>
  public SmtpFailedRecipientsException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpFailedRecipientsException` class with the specified `System.String` and array of type `System.Net.Mail.SmtpFailedRecipientException`.</summary>
  /// <param name="message">The exception message.</param>
  /// <param name="innerExceptions">The array of recipients with delivery errors.</param>
  public SmtpFailedRecipientsException(string message, SmtpFailedRecipientException[] innerExceptions);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` instance with the data that is needed to serialize the `System.Net.Mail.SmtpFailedRecipientsException`.</summary>
  /// <param name="serializationInfo">The `System.Runtime.Serialization.SerializationInfo` to be used.</param>
  /// <param name="streamingContext">The `System.Runtime.Serialization.StreamingContext` to be used.</param>
  public void GetObjectData(SerializationInfo serializationInfo, StreamingContext streamingContext);
}
