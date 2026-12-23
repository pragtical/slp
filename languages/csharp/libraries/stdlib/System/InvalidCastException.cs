using System;

/// <summary>The exception that is thrown for invalid casting or explicit conversion.</summary>
public class InvalidCastException : SystemException {

  /// <summary>Initializes a new instance of the `System.InvalidCastException` class.</summary>
  public InvalidCastException();

  /// <summary>Initializes a new instance of the `System.InvalidCastException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public InvalidCastException(string message);

  /// <summary>Initializes a new instance of the `System.InvalidCastException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public InvalidCastException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.InvalidCastException` class with a specified message and error code.</summary>
  /// <param name="message">The message that indicates the reason the exception occurred.</param>
  /// <param name="errorCode">The error code (HRESULT) value associated with the exception.</param>
  public InvalidCastException(string message, int errorCode);
}
