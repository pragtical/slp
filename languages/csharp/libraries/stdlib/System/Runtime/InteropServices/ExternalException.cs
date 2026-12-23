using System.Runtime.InteropServices;

/// <summary>The base exception type for all COM interop exceptions and structured exception handling (SEH) exceptions.</summary>
public class ExternalException : SystemException {

  /// <summary>Gets the `HRESULT` of the error.</summary>
  /// <returns>The `HRESULT` of the error.</returns>
  public int ErrorCode { get; }

  /// <summary>Initializes a new instance of the `ExternalException` class with default properties.</summary>
  public ExternalException();

  /// <summary>Initializes a new instance of the `ExternalException` class with a specified error message.</summary>
  /// <param name="message">The error message that specifies the reason for the exception.</param>
  public ExternalException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ExternalException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public ExternalException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `ExternalException` class with a specified error message and the HRESULT of the error.</summary>
  /// <param name="message">The error message that specifies the reason for the exception.</param>
  /// <param name="errorCode">The HRESULT of the error.</param>
  public ExternalException(string message, int errorCode);

  /// <summary>Returns a string that contains the HRESULT of the error.</summary>
  /// <returns>A string that represents the HRESULT.</returns>
  public string ToString();
}
