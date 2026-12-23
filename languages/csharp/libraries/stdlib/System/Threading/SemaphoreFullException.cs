using System.Threading;

/// <summary>The exception that is thrown when the `erload:System.Threading.Semaphore.Release` method is called on a semaphore whose count is already at the maximum.</summary>
public class SemaphoreFullException : SystemException {

  /// <summary>Initializes a new instance of the `System.Threading.SemaphoreFullException` class with default values.</summary>
  public SemaphoreFullException();

  /// <summary>Initializes a new instance of the `System.Threading.SemaphoreFullException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public SemaphoreFullException(string message);

  /// <summary>Initializes a new instance of the `System.Threading.SemaphoreFullException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public SemaphoreFullException(string message, Exception innerException);
}
