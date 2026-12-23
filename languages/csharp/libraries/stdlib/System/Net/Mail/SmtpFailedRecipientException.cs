using System.Net.Mail;

/// <summary>Represents the exception that is thrown when the `System.Net.Mail.SmtpClient` is not able to complete a `erload:System.Net.Mail.SmtpClient.Send` or `erload:System.Net.Mail.SmtpClient.SendAsync` operation to a particular recipient.</summary>
public class SmtpFailedRecipientException : SmtpException {

  /// <summary>Indicates the email address with delivery difficulties.</summary>
  /// <returns>A `System.String` that contains the email address.</returns>
  public string FailedRecipient { get; }

  /// <summary>Initializes an empty instance of the `System.Net.Mail.SmtpFailedRecipientException` class.</summary>
  public SmtpFailedRecipientException();

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpFailedRecipientException` class with the specified status code and email address.</summary>
  /// <param name="statusCode">An `System.Net.Mail.SmtpStatusCode` value.</param>
  /// <param name="failedRecipient">A `System.String` that contains the email address.</param>
  public SmtpFailedRecipientException(SmtpStatusCode statusCode, string failedRecipient);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpFailedRecipientException` class with the specified status code, email address, and server response.</summary>
  /// <param name="statusCode">An `System.Net.Mail.SmtpStatusCode` value.</param>
  /// <param name="failedRecipient">A `System.String` that contains the email address.</param>
  /// <param name="serverResponse">A `System.String` that contains the server response.</param>
  public SmtpFailedRecipientException(SmtpStatusCode statusCode, string failedRecipient, string serverResponse);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpFailedRecipientException` class with the specified error message.</summary>
  /// <param name="message">A `System.String` that contains the error message.</param>
  public SmtpFailedRecipientException(string message);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpException` class with the specified error message and inner exception.</summary>
  /// <param name="message">A `System.String` that describes the error that occurred.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public SmtpFailedRecipientException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpException` class with the specified error message, email address, and inner exception.</summary>
  /// <param name="message">A `System.String` that describes the error that occurred.</param>
  /// <param name="failedRecipient">A `System.String` that contains the email address.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public SmtpFailedRecipientException(string message, string failedRecipient, Exception innerException);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` instance with the data that is needed to serialize the `System.Net.Mail.SmtpFailedRecipientException`.</summary>
  /// <param name="serializationInfo">The `System.Runtime.Serialization.SerializationInfo` to populate with data.</param>
  /// <param name="streamingContext">A `System.Runtime.Serialization.StreamingContext` that specifies the destination for this serialization.</param>
  public void GetObjectData(SerializationInfo serializationInfo, StreamingContext streamingContext);
}
