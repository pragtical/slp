using System.Reflection;

/// <summary>Represents the exception that is thrown when an attempt is made to invoke an invalid target.</summary>
public class TargetException : ApplicationException {

  /// <summary>Initializes a new instance of the `System.Reflection.TargetException` class with an empty message and the root cause of the exception.</summary>
  public TargetException();

  /// <summary>Initializes a new instance of the `System.Reflection.TargetException` class with the given message and the root cause exception.</summary>
  /// <param name="message">A `String` describing the reason why the exception occurred.</param>
  public TargetException(string message);

  /// <summary>Initializes a new instance of the `System.Reflection.TargetException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public TargetException(string message, Exception inner);
}
