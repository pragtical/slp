using System.IO;

/// <summary>The exception that is thrown when reading is attempted past the end of a stream.</summary>
public class EndOfStreamException : IOException {

  /// <summary>Initializes a new instance of the `System.IO.EndOfStreamException` class with its message string set to a system-supplied message and its HRESULT set to COR_E_ENDOFSTREAM.</summary>
  public EndOfStreamException();

  /// <summary>Initializes a new instance of the `System.IO.EndOfStreamException` class with its message string set to `message` and its HRESULT set to COR_E_ENDOFSTREAM.</summary>
  /// <param name="message">A string that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public EndOfStreamException(string message);

  /// <summary>Initializes a new instance of the `System.IO.EndOfStreamException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A string that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public EndOfStreamException(string message, Exception innerException);
}
