using System.IO;

/// <summary>The exception that is thrown when an I/O error occurs.</summary>
public class IOException : SystemException {

  /// <summary>Initializes a new instance of the `System.IO.IOException` class with its message string set to the empty string (""), its HRESULT set to COR_E_IO, and its inner exception set to a null reference.</summary>
  public IOException();

  /// <summary>Initializes a new instance of the `System.IO.IOException` class with its message string set to `message`, its HRESULT set to COR_E_IO, and its inner exception set to `null`.</summary>
  /// <param name="message">A `System.String` that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public IOException(string message);

  /// <summary>Initializes a new instance of the `System.IO.IOException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public IOException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.IO.IOException` class with its message string set to `message` and its HRESULT user-defined.</summary>
  /// <param name="message">A `System.String` that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="hresult">An integer identifying the error that has occurred.</param>
  public IOException(string message, int hresult);
}
