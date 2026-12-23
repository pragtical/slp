using System.Xml.Schema;

/// <summary>Returns detailed information about the schema exception.</summary>
public class XmlSchemaException : SystemException {

  /// <summary>Gets the line number indicating where the error occurred.</summary>
  /// <returns>The line number indicating where the error occurred.</returns>
  public int LineNumber { get; }

  /// <summary>Gets the line position indicating where the error occurred.</summary>
  /// <returns>The line position indicating where the error occurred.</returns>
  public int LinePosition { get; }

  /// <summary>Gets the description of the error condition of this exception.</summary>
  /// <returns>The description of the error condition of this exception.</returns>
  public string Message { get; }

  /// <summary>The `XmlSchemaObject` that produced the `XmlSchemaException`.</summary>
  /// <returns>A valid object instance represents a structural validation error in the XML Schema Object Model (SOM).</returns>
  public XmlSchemaObject SourceSchemaObject { get; }

  /// <summary>Gets the Uniform Resource Identifier (URI) location of the schema that caused the exception.</summary>
  /// <returns>The URI location of the schema that caused the exception.</returns>
  public string SourceUri { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaException` class.</summary>
  public XmlSchemaException();

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaException` class with the exception message specified.</summary>
  /// <param name="message">A `string` description of the error condition.</param>
  public XmlSchemaException(string message);

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaException` class with the exception message and original `System.Exception` object that caused this exception specified.</summary>
  /// <param name="message">A `string` description of the error condition.</param>
  /// <param name="innerException">The original `System.Exception` object that caused this exception.</param>
  public XmlSchemaException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaException` class with the exception message specified, and the original `System.Exception` object, line number, and line position of the XML that cause this exception specified.</summary>
  /// <param name="message">A `string` description of the error condition.</param>
  /// <param name="innerException">The original `System.Exception` object that caused this exception.</param>
  /// <param name="lineNumber">The line number of the XML that caused this exception.</param>
  /// <param name="linePosition">The line position of the XML that caused this exception.</param>
  public XmlSchemaException(string message, Exception innerException, int lineNumber, int linePosition);

  /// <summary>Streams all the `XmlSchemaException` properties into the `SerializationInfo` class for the given `StreamingContext`.</summary>
  /// <param name="info">The `SerializationInfo`.</param>
  /// <param name="context">The `StreamingContext` information.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
