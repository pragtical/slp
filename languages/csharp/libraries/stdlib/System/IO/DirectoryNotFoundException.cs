using System.IO;

/// <summary>The exception that is thrown when part of a file or directory cannot be found.</summary>
public class DirectoryNotFoundException : IOException {

  /// <summary>Access the `string` property `DirectoryNotFoundException.DirectoryPath`.</summary>
  public string DirectoryPath { get; }

  /// <summary>Initializes a new instance of the `System.IO.DirectoryNotFoundException` class with its message string set to a system-supplied message and its HRESULT set to COR_E_DIRECTORYNOTFOUND.</summary>
  public DirectoryNotFoundException();

  /// <summary>Initializes a new instance of the `System.IO.DirectoryNotFoundException` class with its message string set to `message` and its HRESULT set to COR_E_DIRECTORYNOTFOUND.</summary>
  /// <param name="message">A `System.String` that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public DirectoryNotFoundException(string message);

  /// <summary>Initializes a new instance of the `System.IO.DirectoryNotFoundException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public DirectoryNotFoundException(string message, Exception innerException);

  /// <summary>Call `new DirectoryNotFoundException(message, directoryPath)`.</summary>
  public DirectoryNotFoundException(string message, string directoryPath);

  /// <summary>Call `new DirectoryNotFoundException(message, directoryPath, innerException)`.</summary>
  public DirectoryNotFoundException(string message, string directoryPath, Exception innerException);

  /// <summary>Call `GetObjectData(info, context)`.</summary>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();
}
