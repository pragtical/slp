using System.Runtime.Serialization;

/// <summary>The exception thrown when an error occurs during serialization or deserialization.</summary>
public class SerializationException : SystemException {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.SerializationException` class with default properties.</summary>
  public SerializationException();

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.SerializationException` class with a specified message.</summary>
  /// <param name="message">Indicates the reason why the exception occurred.</param>
  public SerializationException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.SerializationException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public SerializationException(string message, Exception innerException);
}
