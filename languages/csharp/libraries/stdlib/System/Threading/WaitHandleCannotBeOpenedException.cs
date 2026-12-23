using System.Threading;

/// <summary>The exception that is thrown when an attempt is made to open a system mutex, semaphore, or event wait handle that does not exist.</summary>
public class WaitHandleCannotBeOpenedException : ApplicationException {

  /// <summary>Initializes a new instance of the `System.Threading.WaitHandleCannotBeOpenedException` class with default values.</summary>
  public WaitHandleCannotBeOpenedException();

  /// <summary>Initializes a new instance of the `System.Threading.WaitHandleCannotBeOpenedException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public WaitHandleCannotBeOpenedException(string message);

  /// <summary>Initializes a new instance of the `System.Threading.WaitHandleCannotBeOpenedException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public WaitHandleCannotBeOpenedException(string message, Exception innerException);
}
