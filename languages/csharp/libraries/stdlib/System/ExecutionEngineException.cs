using System;

/// <summary>The exception that is thrown when there is an internal error in the execution engine of the common language runtime. This class cannot be inherited.</summary>
public class ExecutionEngineException : SystemException {

  /// <summary>Initializes a new instance of the `System.ExecutionEngineException` class.</summary>
  public ExecutionEngineException();

  /// <summary>Initializes a new instance of the `System.ExecutionEngineException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public ExecutionEngineException(string message);

  /// <summary>Initializes a new instance of the `System.ExecutionEngineException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public ExecutionEngineException(string message, Exception innerException);
}
