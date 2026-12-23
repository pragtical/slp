using System.Xml.Xsl;

/// <summary>The exception that is thrown when an error occurs while processing an XSLT transformation.</summary>
public class XsltException : SystemException {

  /// <summary>Gets the line number indicating where the error occurred in the style sheet.</summary>
  /// <returns>The line number indicating where the error occurred in the style sheet.</returns>
  public int LineNumber { get; }

  /// <summary>Gets the line position indicating where the error occurred in the style sheet.</summary>
  /// <returns>The line position indicating where the error occurred in the style sheet.</returns>
  public int LinePosition { get; }

  /// <summary>Gets the formatted error message describing the current exception.</summary>
  /// <returns>The formatted error message describing the current exception.</returns>
  public string Message { get; }

  /// <summary>Gets the location path of the style sheet.</summary>
  /// <returns>The location path of the style sheet.</returns>
  public string SourceUri { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Xsl.XsltException` class.</summary>
  public XsltException();

  /// <summary>Initializes a new instance of the `System.Xml.Xsl.XsltException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public XsltException(string message);

  /// <summary>Initializes a new instance of the `XsltException` class.</summary>
  /// <param name="message">The description of the error condition.</param>
  /// <param name="innerException">The `System.Exception` that threw the `XsltException`, if any. This value can be `null`.</param>
  public XsltException(string message, Exception innerException);

  /// <summary>Streams all the `XsltException` properties into the `System.Runtime.Serialization.SerializationInfo` class for the given `System.Runtime.Serialization.StreamingContext`.</summary>
  /// <param name="info">The `SerializationInfo` object.</param>
  /// <param name="context">The `StreamingContext` object.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
