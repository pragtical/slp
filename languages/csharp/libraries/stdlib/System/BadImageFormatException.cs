using System;

/// <summary>The exception that is thrown when the file image of a dynamic link library (DLL) or an executable program is invalid.</summary>
public class BadImageFormatException : SystemException {

  /// <summary>Gets the name of the file that causes this exception.</summary>
  /// <returns>The name of the file with the invalid image, or a null reference if no file name was passed to the constructor for the current instance.</returns>
  public string FileName { get; }

  /// <summary>Gets the log file that describes why an assembly load failed.</summary>
  /// <returns>A `String` containing errors reported by the assembly cache.</returns>
  public string FusionLog { get; }

  /// <summary>Gets the error message and the name of the file that caused this exception.</summary>
  /// <returns>A string containing the error message and the name of the file that caused this exception.</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.BadImageFormatException` class.</summary>
  public BadImageFormatException();

  /// <summary>Initializes a new instance of the `System.BadImageFormatException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public BadImageFormatException(string message);

  /// <summary>Initializes a new instance of the `System.BadImageFormatException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not a null reference, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public BadImageFormatException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.BadImageFormatException` class with a specified error message and file name.</summary>
  /// <param name="message">A message that describes the error.</param>
  /// <param name="fileName">The full name of the file with the invalid image.</param>
  public BadImageFormatException(string message, string fileName);

  /// <summary>Initializes a new instance of the `System.BadImageFormatException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="fileName">The full name of the file with the invalid image.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public BadImageFormatException(string message, string fileName, Exception inner);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the file name, assembly cache log, and additional exception information.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` that holds the serialized object data about the exception being thrown.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` that contains contextual information about the source or destination.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Returns the fully qualified name of this exception and possibly the error message, the name of the inner exception, and the stack trace.</summary>
  /// <returns>A string containing the fully qualified name of this exception and possibly the error message, the name of the inner exception, and the stack trace.</returns>
  public string ToString();
}
