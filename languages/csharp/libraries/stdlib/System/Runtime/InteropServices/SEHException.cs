using System.Runtime.InteropServices;

/// <summary>Represents structured exception handling (SEH) errors.</summary>
public class SEHException : ExternalException {

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.SEHException` class.</summary>
  public SEHException();

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.SEHException` class with a specified message.</summary>
  /// <param name="message">The message that indicates the reason for the exception.</param>
  public SEHException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.SEHException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public SEHException(string message, Exception inner);

  /// <summary>Indicates whether the exception can be recovered from, and whether the code can continue from the point at which the exception was thrown.</summary>
  /// <returns>Always `false`, because resumable exceptions are not implemented.</returns>
  public bool CanResume();
}
