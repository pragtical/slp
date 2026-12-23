using System;

/// <summary>The exception that is thrown when the time allotted for a process or operation has expired.</summary>
public class TimeoutException : SystemException {

  /// <summary>Initializes a new instance of the `System.TimeoutException` class.</summary>
  public TimeoutException();

  /// <summary>Initializes a new instance of the `System.TimeoutException` class with the specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public TimeoutException(string message);

  /// <summary>Initializes a new instance of the `System.TimeoutException` class with the specified error message and inner exception.</summary>
  /// <param name="message">The message that describes the error.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public TimeoutException(string message, Exception innerException);
}
