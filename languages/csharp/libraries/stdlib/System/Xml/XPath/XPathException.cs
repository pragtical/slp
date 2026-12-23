using System.Xml.XPath;

/// <summary>Provides the exception thrown when an error occurs while processing an XPath expression.</summary>
public class XPathException : SystemException {

  /// <summary>Gets the description of the error condition for this exception.</summary>
  /// <returns>The `string` description of the error condition for this exception.</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.Xml.XPath.XPathException` class.</summary>
  public XPathException();

  /// <summary>Initializes a new instance of the `System.Xml.XPath.XPathException` class with the specified exception message.</summary>
  /// <param name="message">The description of the error condition.</param>
  public XPathException(string message);

  /// <summary>Initializes a new instance of the `System.Xml.XPath.XPathException` class using the specified exception message and `System.Exception` object.</summary>
  /// <param name="message">The description of the error condition.</param>
  /// <param name="innerException">The `System.Exception` that threw the `System.Xml.XPath.XPathException`, if any. This value can be `null`.</param>
  public XPathException(string message, Exception innerException);

  /// <summary>Streams all the `System.Xml.XPath.XPathException` properties into the `System.Runtime.Serialization.SerializationInfo` class for the specified `System.Runtime.Serialization.StreamingContext`.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` object.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` object.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
