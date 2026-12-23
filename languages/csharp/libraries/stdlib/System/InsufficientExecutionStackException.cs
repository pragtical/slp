using System;

/// <summary>The exception that is thrown when there is insufficient execution stack available to allow most methods to execute.</summary>
public class InsufficientExecutionStackException : SystemException {

  /// <summary>Initializes a new instance of the `System.InsufficientExecutionStackException` class.</summary>
  public InsufficientExecutionStackException();

  /// <summary>Initializes a new instance of the `System.InsufficientExecutionStackException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public InsufficientExecutionStackException(string message);

  /// <summary>Initializes a new instance of the `System.InsufficientExecutionStackException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public InsufficientExecutionStackException(string message, Exception innerException);
}
