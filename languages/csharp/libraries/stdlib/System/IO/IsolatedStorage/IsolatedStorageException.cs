using System.IO.IsolatedStorage;

/// <summary>The exception that is thrown when an operation in isolated storage fails.</summary>
public class IsolatedStorageException : Exception {

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageException` class with default properties.</summary>
  public IsolatedStorageException();

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public IsolatedStorageException(string message);

  /// <summary>Initializes a new instance of the `System.IO.IsolatedStorage.IsolatedStorageException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public IsolatedStorageException(string message, Exception inner);
}
