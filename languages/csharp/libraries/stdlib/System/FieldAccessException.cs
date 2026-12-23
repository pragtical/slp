using System;

/// <summary>The exception that is thrown when there is an invalid attempt to access a private or protected field inside a class.</summary>
public class FieldAccessException : MemberAccessException {

  /// <summary>Initializes a new instance of the `System.FieldAccessException` class.</summary>
  public FieldAccessException();

  /// <summary>Initializes a new instance of the `System.FieldAccessException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public FieldAccessException(string message);

  /// <summary>Initializes a new instance of the `System.FieldAccessException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public FieldAccessException(string message, Exception inner);
}
