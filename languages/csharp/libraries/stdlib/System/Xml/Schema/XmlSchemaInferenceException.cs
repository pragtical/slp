using System.Xml.Schema;

/// <summary>Returns information about errors encountered by the `System.Xml.Schema.XmlSchemaInference` class while inferring a schema from an XML document.</summary>
public class XmlSchemaInferenceException : XmlSchemaException {

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaInferenceException` class.</summary>
  public XmlSchemaInferenceException();

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaInferenceException` class with the error message specified.</summary>
  /// <param name="message">A description of the error.</param>
  public XmlSchemaInferenceException(string message);

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaInferenceException` class with the error message specified and the original `System.Exception` that caused the `System.Xml.Schema.XmlSchemaInferenceException` specified.</summary>
  /// <param name="message">A description of the error.</param>
  /// <param name="innerException">An `System.Exception` object containing the original exception that caused the `System.Xml.Schema.XmlSchemaInferenceException`.</param>
  public XmlSchemaInferenceException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaInferenceException` class with the error message specified, the original `System.Exception` that caused the `System.Xml.Schema.XmlSchemaInferenceException` specified, and the line number and line position of the error in the XML document specified.</summary>
  /// <param name="message">A description of the error.</param>
  /// <param name="innerException">An `System.Exception` object containing the original exception that caused the `System.Xml.Schema.XmlSchemaInferenceException`.</param>
  /// <param name="lineNumber">The line number in the XML document that caused the `System.Xml.Schema.XmlSchemaInferenceException`.</param>
  /// <param name="linePosition">The line position in the XML document that caused the `System.Xml.Schema.XmlSchemaInferenceException`.</param>
  public XmlSchemaInferenceException(string message, Exception innerException, int lineNumber, int linePosition);

  /// <summary>Streams all the `System.Xml.Schema.XmlSchemaInferenceException` object properties into the `System.Runtime.Serialization.SerializationInfo` object specified for the `System.Runtime.Serialization.StreamingContext` object specified.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` object.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
