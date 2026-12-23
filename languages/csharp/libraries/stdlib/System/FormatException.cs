using System;

/// <summary>The exception that is thrown when the format of an argument is invalid, or when a composite format string is not well formed.</summary>
public class FormatException : SystemException {

  /// <summary>Initializes a new instance of the `System.FormatException` class.</summary>
  public FormatException();

  /// <summary>Initializes a new instance of the `System.FormatException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public FormatException(string message);

  /// <summary>Initializes a new instance of the `System.FormatException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public FormatException(string message, Exception innerException);
}
