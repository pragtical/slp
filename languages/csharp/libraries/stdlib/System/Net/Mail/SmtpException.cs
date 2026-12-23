using System.Net.Mail;

/// <summary>Represents the exception that is thrown when the `System.Net.Mail.SmtpClient` is not able to complete a `erload:System.Net.Mail.SmtpClient.Send` or `erload:System.Net.Mail.SmtpClient.SendAsync` operation.</summary>
public class SmtpException : Exception {

  /// <summary>Gets the status code returned by an SMTP server when an email message is transmitted.</summary>
  /// <returns>An `System.Net.Mail.SmtpStatusCode` value that indicates the error that occurred.</returns>
  public SmtpStatusCode StatusCode { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpException` class.</summary>
  public SmtpException();

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpException` class with the specified status code.</summary>
  /// <param name="statusCode">An `System.Net.Mail.SmtpStatusCode` value.</param>
  public SmtpException(SmtpStatusCode statusCode);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpException` class with the specified status code and error message.</summary>
  /// <param name="statusCode">An `System.Net.Mail.SmtpStatusCode` value.</param>
  /// <param name="message">A `System.String` that describes the error that occurred.</param>
  public SmtpException(SmtpStatusCode statusCode, string message);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpException` class with the specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error that occurred.</param>
  public SmtpException(string message);

  /// <summary>Initializes a new instance of the `System.Net.Mail.SmtpException` class with the specified error message and inner exception.</summary>
  /// <param name="message">A `System.String` that describes the error that occurred.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public SmtpException(string message, Exception innerException);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` instance with the data needed to serialize the `System.Net.Mail.SmtpException`.</summary>
  /// <param name="serializationInfo">The `System.Runtime.Serialization.SerializationInfo` to populate with data.</param>
  /// <param name="streamingContext">A `System.Runtime.Serialization.StreamingContext` that specifies the destination for this serialization.</param>
  public void GetObjectData(SerializationInfo serializationInfo, StreamingContext streamingContext);
}
