using System.Threading;

/// <summary>The exception that is thrown when a method requires the caller to own the lock on a given Monitor, and the method is invoked by a caller that does not own that lock.</summary>
public class SynchronizationLockException : SystemException {

  /// <summary>Initializes a new instance of the `System.Threading.SynchronizationLockException` class with default properties.</summary>
  public SynchronizationLockException();

  /// <summary>Initializes a new instance of the `System.Threading.SynchronizationLockException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public SynchronizationLockException(string message);

  /// <summary>Initializes a new instance of the `System.Threading.SynchronizationLockException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public SynchronizationLockException(string message, Exception innerException);
}
