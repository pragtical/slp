using System.IO;

/// <summary>The exception that is thrown when a managed assembly is found but cannot be loaded.</summary>
public class FileLoadException : IOException {

  /// <summary>Gets the name of the file that causes this exception.</summary>
  /// <returns>A `System.String` containing the name of the file with the invalid image, or a null reference if no file name was passed to the constructor for the current instance.</returns>
  public string FileName { get; }

  /// <summary>Gets the log file that describes why an assembly load failed.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A string containing errors reported by the assembly cache.</returns>
  public string FusionLog { get; }

  /// <summary>Gets the error message and the name of the file that caused this exception.</summary>
  /// <returns>A string containing the error message and the name of the file that caused this exception.</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.IO.FileLoadException` class, setting the `System.Exception.Message` property of the new instance to a system-supplied message that describes the error, such as "Could not load the specified file." This message takes into account the current system culture.</summary>
  public FileLoadException();

  /// <summary>Initializes a new instance of the `System.IO.FileLoadException` class with the specified error message.</summary>
  /// <param name="message">A `System.String` that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public FileLoadException(string message);

  /// <summary>Initializes a new instance of the `System.IO.FileLoadException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A `System.String` that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public FileLoadException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.IO.FileLoadException` class with a specified error message and the name of the file that could not be loaded.</summary>
  /// <param name="message">A `System.String` that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="fileName">A `System.String` containing the name of the file that was not loaded.</param>
  public FileLoadException(string message, string fileName);

  /// <summary>Initializes a new instance of the `System.IO.FileLoadException` class with a specified error message, the name of the file that could not be loaded, and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A `System.String` that describes the error. The content of `message` is intended to be understood by humans. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="fileName">A `System.String` containing the name of the file that was not loaded.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public FileLoadException(string message, string fileName, Exception inner);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` with the file name and additional exception information.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` that holds the serialized object data about the exception being thrown.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` that contains contextual information about the source or destination.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Returns the fully qualified name of the current exception, and possibly the error message, the name of the inner exception, and the stack trace.</summary>
  /// <returns>A string containing the fully qualified name of this exception, and possibly the error message, the name of the inner exception, and the stack trace, depending on which `System.IO.FileLoadException` constructor is used.</returns>
  public string ToString();
}
