using System.Runtime.InteropServices;

/// <summary>The exception thrown when an invalid COM object is used.</summary>
public class InvalidComObjectException : SystemException {

  /// <summary>Initializes an instance of the `InvalidComObjectException` with default properties.</summary>
  public InvalidComObjectException();

  /// <summary>Initializes an instance of the `InvalidComObjectException` with a message.</summary>
  /// <param name="message">The message that indicates the reason for the exception.</param>
  public InvalidComObjectException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.InvalidComObjectException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public InvalidComObjectException(string message, Exception inner);
}
