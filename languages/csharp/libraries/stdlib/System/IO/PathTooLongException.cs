using System.IO;

/// <summary>The exception that's thrown when a path or fully qualified file name is longer than the system-defined maximum length.</summary>
public class PathTooLongException : IOException {

  /// <summary>Initializes a new instance of the `System.IO.PathTooLongException` class with its HRESULT set to COR_E_PATHTOOLONG.</summary>
  public PathTooLongException();

  /// <summary>Initializes a new instance of the `System.IO.PathTooLongException` class with its message string set to `message` and its HRESULT set to COR_E_PATHTOOLONG.</summary>
  /// <param name="message">A `System.String` that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public PathTooLongException(string message);

  /// <summary>Initializes a new instance of the `System.IO.PathTooLongException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A `System.String` that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public PathTooLongException(string message, Exception innerException);
}
