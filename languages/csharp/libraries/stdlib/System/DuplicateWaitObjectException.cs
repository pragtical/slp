using System;

/// <summary>The exception that is thrown when an object appears more than once in an array of synchronization objects.</summary>
public class DuplicateWaitObjectException : ArgumentException {

  /// <summary>Initializes a new instance of the `System.DuplicateWaitObjectException` class.</summary>
  public DuplicateWaitObjectException();

  /// <summary>Initializes a new instance of the `System.DuplicateWaitObjectException` class with the name of the parameter that causes this exception.</summary>
  /// <param name="parameterName">The name of the parameter that caused the exception.</param>
  public DuplicateWaitObjectException(string parameterName);

  /// <summary>Initializes a new instance of the `System.DuplicateWaitObjectException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public DuplicateWaitObjectException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.DuplicateWaitObjectException` class with a specified error message and the name of the parameter that causes this exception.</summary>
  /// <param name="parameterName">The name of the parameter that caused the exception.</param>
  /// <param name="message">The message that describes the error.</param>
  public DuplicateWaitObjectException(string parameterName, string message);
}
