using System.Xml.Schema;

/// <summary>Represents the exception thrown when XML Schema Definition Language (XSD) schema validation errors and warnings are encountered in an XML document being validated.</summary>
public class XmlSchemaValidationException : XmlSchemaException {

  /// <summary>Gets the XML node that caused this `System.Xml.Schema.XmlSchemaValidationException`.</summary>
  /// <returns>The XML node that caused this `System.Xml.Schema.XmlSchemaValidationException`.</returns>
  public object SourceObject { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaValidationException` class.</summary>
  public XmlSchemaValidationException();

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaValidationException` class with the exception message specified.</summary>
  /// <param name="message">A `string` description of the error condition.</param>
  public XmlSchemaValidationException(string message);

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaValidationException` class with the exception message and original `System.Exception` object that caused this exception specified.</summary>
  /// <param name="message">A `string` description of the error condition.</param>
  /// <param name="innerException">The original `System.Exception` object that caused this exception.</param>
  public XmlSchemaValidationException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaValidationException` class with the exception message specified, and the original `System.Exception` object, line number, and line position of the XML that cause this exception specified.</summary>
  /// <param name="message">A `string` description of the error condition.</param>
  /// <param name="innerException">The original `System.Exception` object that caused this exception.</param>
  /// <param name="lineNumber">The line number of the XML that caused this exception.</param>
  /// <param name="linePosition">The line position of the XML that caused this exception.</param>
  public XmlSchemaValidationException(string message, Exception innerException, int lineNumber, int linePosition);

  /// <summary>Constructs a new `System.Xml.Schema.XmlSchemaValidationException` object with the given `System.Runtime.Serialization.SerializationInfo` and `System.Runtime.Serialization.StreamingContext` information that contains all the properties of the `System.Xml.Schema.XmlSchemaValidationException`.</summary>
  /// <param name="info">`System.Runtime.Serialization.SerializationInfo`</param>
  /// <param name="context">`System.Runtime.Serialization.StreamingContext`</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
