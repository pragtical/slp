using Microsoft.VisualBasic.FileIO;

/// <summary>The exception that is thrown when the `Microsoft.VisualBasic.FileIO.TextFieldParser.ReadFields` method cannot parse a row using the specified format.</summary>
public class MalformedLineException : Exception {

  /// <summary>Gets the line number of the malformed line.</summary>
  /// <returns>The line number of the malformed line.</returns>
  public long LineNumber { get; set; }

  /// <summary>Initializes a new instance of the `Microsoft.VisualBasic.FileIO.MalformedLineException` class.</summary>
  public MalformedLineException();

  /// <summary>Initializes a new instance of the `Microsoft.VisualBasic.FileIO.MalformedLineException` class with a specified error message.</summary>
  /// <param name="message">A message that describes the error.</param>
  public MalformedLineException(string message);

  /// <summary>Initializes a new instance of the `Microsoft.VisualBasic.FileIO.MalformedLineException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A `System.String` describing the error.</param>
  /// <param name="innerException">The `System.Exception` object that is the cause of the current exception. If the `System.Exception.InnerException` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a catch block that handles the inner exception.</param>
  public MalformedLineException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `Microsoft.VisualBasic.FileIO.MalformedLineException` class with a specified error message and a line number.</summary>
  /// <param name="message">The message for the exception.</param>
  /// <param name="lineNumber">The line number of the malformed line.</param>
  public MalformedLineException(string message, long lineNumber);

  /// <summary>Initializes a new instance of the `Microsoft.VisualBasic.FileIO.MalformedLineException` class with a specified error message, a line number, and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message for the exception.</param>
  /// <param name="lineNumber">The line number of the malformed line.</param>
  /// <param name="innerException">The `System.Exception` that is the cause of the current exception. If the `System.Exception.InnerException` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a catch block that handles the inner exception.</param>
  public MalformedLineException(string message, long lineNumber, Exception innerException);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with information about the exception.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` object that holds the serialized object data about the exception being thrown.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` structure that contains contextual information about the source or destination.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Creates and returns a string representation of the current exception.</summary>
  /// <returns>A string representation of the current exception.</returns>
  public string ToString();
}
