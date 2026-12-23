using System.Xml;

/// <summary>Returns detailed information about the last exception.</summary>
public class XmlException : SystemException {

  /// <summary>Gets the line number indicating where the error occurred. Line numbers start at 1.</summary>
  /// <returns>The line number indicating where the error occurred.</returns>
  public int LineNumber { get; }

  /// <summary>Gets the line position indicating where the error occurred. Line position starts at 1.</summary>
  /// <returns>The line position indicating where the error occurred.</returns>
  public int LinePosition { get; }

  /// <summary>Gets a message describing the current exception.</summary>
  /// <returns>The error message that explains the reason for the exception.</returns>
  public string Message { get; }

  /// <summary>Gets the location of the XML file.</summary>
  /// <returns>The source URI for the XML data. If there is no source URI, this property returns `null`.</returns>
  public string SourceUri { get; }

  /// <summary>Initializes a new instance of the `XmlException` class.</summary>
  public XmlException();

  /// <summary>Initializes a new instance of the `XmlException` class with a specified error message.</summary>
  /// <param name="message">The error description.</param>
  public XmlException(string message);

  /// <summary>Initializes a new instance of the `XmlException` class.</summary>
  /// <param name="message">The description of the error condition.</param>
  /// <param name="innerException">The `System.Exception` that threw the `XmlException`, if any. This value can be `null`.</param>
  public XmlException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `XmlException` class with the specified message, inner exception, line number, and line position.</summary>
  /// <param name="message">The error description.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. This value can be `null`.</param>
  /// <param name="lineNumber">The line number indicating where the error occurred.</param>
  /// <param name="linePosition">The line position indicating where the error occurred.</param>
  public XmlException(string message, Exception innerException, int lineNumber, int linePosition);

  /// <summary>Streams all the `XmlException` properties into the `System.Runtime.Serialization.SerializationInfo` class for the given `System.Runtime.Serialization.StreamingContext`.</summary>
  /// <param name="info">The `SerializationInfo` object.</param>
  /// <param name="context">The `StreamingContext` object.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
