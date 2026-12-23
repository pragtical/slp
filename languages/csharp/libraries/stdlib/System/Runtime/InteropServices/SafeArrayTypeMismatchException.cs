using System.Runtime.InteropServices;

/// <summary>The exception thrown when the type of the incoming `SAFEARRAY` does not match the type specified in the managed signature.</summary>
public class SafeArrayTypeMismatchException : SystemException {

  /// <summary>Initializes a new instance of the `SafeArrayTypeMismatchException` class with default values.</summary>
  public SafeArrayTypeMismatchException();

  /// <summary>Initializes a new instance of the `SafeArrayTypeMismatchException` class with the specified message.</summary>
  /// <param name="message">The message that indicates the reason for the exception.</param>
  public SafeArrayTypeMismatchException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.SafeArrayTypeMismatchException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public SafeArrayTypeMismatchException(string message, Exception inner);
}
