using System.Threading;

/// <summary>The exception that is thrown when recursive entry into a lock is not compatible with the recursion policy for the lock.</summary>
public class LockRecursionException : Exception {

  /// <summary>Initializes a new instance of the `System.Threading.LockRecursionException` class with a system-supplied message that describes the error.</summary>
  public LockRecursionException();

  /// <summary>Initializes a new instance of the `System.Threading.LockRecursionException` class with a specified message that describes the error.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor must make sure that this string has been localized for the current system culture.</param>
  public LockRecursionException(string message);

  /// <summary>Initializes a new instance of the `System.Threading.LockRecursionException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor must make sure that this string has been localized for the current system culture.</param>
  /// <param name="innerException">The exception that caused the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public LockRecursionException(string message, Exception innerException);
}
