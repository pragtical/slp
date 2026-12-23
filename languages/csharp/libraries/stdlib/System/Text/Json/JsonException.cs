using System.Text.Json;

/// <summary>Defines a custom exception object that is thrown when invalid JSON text is encountered, the defined maximum depth is passed, or the JSON text is not compatible with the type of a property on an object.</summary>
public class JsonException : Exception {

  /// <summary>Gets the zero-based number of bytes read within the current line before the exception.</summary>
  /// <returns>The zero-based number of bytes read within the current line before the exception.</returns>
  public Nullable<long> BytePositionInLine { get; }

  /// <summary>Gets the zero-based number of lines read before the exception.</summary>
  /// <returns>The zero-based number of lines read before the exception.</returns>
  public Nullable<long> LineNumber { get; }

  /// <summary>Gets a message that describes the current exception.</summary>
  /// <returns>The error message that describes the current exception.</returns>
  public string Message { get; }

  /// <summary>Gets The path within the JSON where the exception was encountered.</summary>
  /// <returns>The path within the JSON where the exception was encountered.</returns>
  public string Path { get; }

  /// <summary>Initializes a new instance of the `System.Text.Json.JsonException` class.</summary>
  public JsonException();

  /// <summary>Initializes a new instance of the `System.Text.Json.JsonException` class with a specified error message.</summary>
  /// <param name="message">The context-specific error message.</param>
  public JsonException(string message);

  /// <summary>Initializes a new instance of the `System.Text.Json.JsonException` class, with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The context-specific error message.</param>
  /// <param name="innerException">The exception that caused the current exception.</param>
  public JsonException(string message, Exception innerException);

  /// <summary>Creates a new exception object to relay error information to the user.</summary>
  /// <param name="message">The context-specific error message.</param>
  /// <param name="path">The path where the invalid JSON was encountered.</param>
  /// <param name="lineNumber">The line number (starting at 0) at which the invalid JSON was encountered when deserializing.</param>
  /// <param name="bytePositionInLine">The byte count within the current line (starting at 0) where the invalid JSON was encountered.</param>
  public JsonException(string message, string path, Nullable<long> lineNumber, Nullable<long> bytePositionInLine);

  /// <summary>Creates a new exception object to relay error information to the user that includes a specified inner exception.</summary>
  /// <param name="message">The context-specific error message.</param>
  /// <param name="path">The path where the invalid JSON was encountered.</param>
  /// <param name="lineNumber">The line number (starting at 0) at which the invalid JSON was encountered when deserializing.</param>
  /// <param name="bytePositionInLine">The byte count (starting at 0) within the current line where the invalid JSON was encountered.</param>
  /// <param name="innerException">The exception that caused the current exception.</param>
  public JsonException(string message, string path, Nullable<long> lineNumber, Nullable<long> bytePositionInLine, Exception innerException);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` with information about the exception.</summary>
  /// <param name="info">The serialized object data about the exception being thrown.</param>
  /// <param name="context">An object that contains contextual information about the source or destination.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
