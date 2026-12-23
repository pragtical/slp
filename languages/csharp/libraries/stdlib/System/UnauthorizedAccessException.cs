using System;

/// <summary>The exception that is thrown when the operating system denies access because of an I/O error or a specific type of security error.</summary>
public class UnauthorizedAccessException : SystemException {

  /// <summary>Initializes a new instance of the `System.UnauthorizedAccessException` class.</summary>
  public UnauthorizedAccessException();

  /// <summary>Initializes a new instance of the `System.UnauthorizedAccessException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public UnauthorizedAccessException(string message);

  /// <summary>Initializes a new instance of the `System.UnauthorizedAccessException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public UnauthorizedAccessException(string message, Exception inner);
}
