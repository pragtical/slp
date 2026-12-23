using System.Net;

/// <summary>The exception that is thrown when an error occurs while accessing the network through a pluggable protocol.</summary>
public class WebException : InvalidOperationException {

  /// <summary>Gets the response that the remote host returned.</summary>
  /// <returns>If a response is available from the Internet resource, a `System.Net.WebResponse` instance that contains the error response from an Internet resource; otherwise, `null`.</returns>
  public WebResponse Response { get; }

  /// <summary>Gets the status of the response.</summary>
  /// <returns>One of the `System.Net.WebExceptionStatus` values.</returns>
  public WebExceptionStatus Status { get; }

  /// <summary>Initializes a new instance of the `System.Net.WebException` class.</summary>
  public WebException();

  /// <summary>Initializes a new instance of the `System.Net.WebException` class with the specified error message.</summary>
  /// <param name="message">The text of the error message.</param>
  public WebException(string message);

  /// <summary>Initializes a new instance of the `System.Net.WebException` class with the specified error message and nested exception.</summary>
  /// <param name="message">The text of the error message.</param>
  /// <param name="innerException">A nested exception.</param>
  public WebException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Net.WebException` class with the specified error message, nested exception, status, and response.</summary>
  /// <param name="message">The text of the error message.</param>
  /// <param name="innerException">A nested exception.</param>
  /// <param name="status">One of the `System.Net.WebExceptionStatus` values.</param>
  /// <param name="response">A `System.Net.WebResponse` instance that contains the response from the remote host.</param>
  public WebException(string message, Exception innerException, WebExceptionStatus status, WebResponse response);

  /// <summary>Initializes a new instance of the `System.Net.WebException` class with the specified error message and status.</summary>
  /// <param name="message">The text of the error message.</param>
  /// <param name="status">One of the `System.Net.WebExceptionStatus` values.</param>
  public WebException(string message, WebExceptionStatus status);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` instance with the data needed to serialize the `System.Net.WebException`.</summary>
  /// <param name="serializationInfo">The `System.Runtime.Serialization.SerializationInfo` to be used.</param>
  /// <param name="streamingContext">The `System.Runtime.Serialization.StreamingContext` to be used.</param>
  public void GetObjectData(SerializationInfo serializationInfo, StreamingContext streamingContext);
}
