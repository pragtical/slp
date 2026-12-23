using System.Runtime.InteropServices;

/// <summary>The exception that is thrown when an unrecognized HRESULT is returned from a COM method call.</summary>
public class COMException : ExternalException {

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.COMException` class with default values.</summary>
  public COMException();

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.COMException` class with a specified message.</summary>
  /// <param name="message">The message that indicates the reason for the exception.</param>
  public COMException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.COMException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public COMException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.COMException` class with a specified message and error code.</summary>
  /// <param name="message">The message that indicates the reason the exception occurred.</param>
  /// <param name="errorCode">The error code (HRESULT) value associated with this exception.</param>
  public COMException(string message, int errorCode);

  /// <summary>Converts the contents of the exception to a string.</summary>
  /// <returns>A string containing the `System.Exception.HResult`, `System.Exception.Message`, `System.Exception.InnerException`, and `System.Exception.StackTrace` properties of the exception.</returns>
  public string ToString();
}
