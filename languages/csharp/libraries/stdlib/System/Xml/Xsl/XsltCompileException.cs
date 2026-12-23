using System.Xml.Xsl;

/// <summary>The exception that is thrown by the Load method when an error is found in the XSLT style sheet.</summary>
public class XsltCompileException : XsltException {

  /// <summary>Initializes a new instance of the `System.Xml.Xsl.XsltCompileException` class.</summary>
  public XsltCompileException();

  /// <summary>Initializes a new instance of the `XsltCompileException` class.</summary>
  /// <param name="inner">The `System.Exception` that threw the `XsltCompileException`.</param>
  /// <param name="sourceUri">The location path of the style sheet.</param>
  /// <param name="lineNumber">The line number indicating where the error occurred in the style sheet.</param>
  /// <param name="linePosition">The line position indicating where the error occurred in the style sheet.</param>
  public XsltCompileException(Exception inner, string sourceUri, int lineNumber, int linePosition);

  /// <summary>Initializes a new instance of the `System.Xml.Xsl.XsltCompileException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public XsltCompileException(string message);

  /// <summary>Initializes a new instance of the `System.Xml.Xsl.XsltCompileException` class specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message that describes the error.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or `null` if no inner exception is specified.</param>
  public XsltCompileException(string message, Exception innerException);

  /// <summary>Streams all the `XsltCompileException` properties into the `System.Runtime.Serialization.SerializationInfo` class for the given `System.Runtime.Serialization.StreamingContext`.</summary>
  /// <param name="info">The `SerializationInfo` object.</param>
  /// <param name="context">The `StreamingContext` object.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
