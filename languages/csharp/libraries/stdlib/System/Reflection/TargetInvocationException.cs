using System.Reflection;

/// <summary>The exception that is thrown by methods invoked through reflection. This class cannot be inherited.</summary>
public class TargetInvocationException : ApplicationException {

  /// <summary>Initializes a new instance of the `System.Reflection.TargetInvocationException` class with a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public TargetInvocationException(Exception inner);

  /// <summary>Initializes a new instance of the `System.Reflection.TargetInvocationException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public TargetInvocationException(string message, Exception inner);
}
