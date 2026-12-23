using System.Threading;

/// <summary>The exception that is thrown when a `System.Threading.Thread` is interrupted while it is in a waiting state.</summary>
public class ThreadInterruptedException : SystemException {

  /// <summary>Initializes a new instance of the `System.Threading.ThreadInterruptedException` class with default properties.</summary>
  public ThreadInterruptedException();

  /// <summary>Initializes a new instance of the `System.Threading.ThreadInterruptedException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public ThreadInterruptedException(string message);

  /// <summary>Initializes a new instance of the `System.Threading.ThreadInterruptedException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public ThreadInterruptedException(string message, Exception innerException);
}
