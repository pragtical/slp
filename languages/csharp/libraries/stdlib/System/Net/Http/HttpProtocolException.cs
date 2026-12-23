using System.Net.Http;

/// <summary>The exception thrown when an HTTP/2 or an HTTP/3 protocol error occurs.</summary>
public class HttpProtocolException : HttpIOException {

  /// <summary>Gets the HTTP/2 or HTTP/3 error code associated with this exception.</summary>
  public long ErrorCode { get; }

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpProtocolException` class with the specified error code, message, and inner exception.</summary>
  /// <param name="errorCode">The HTTP/2 or HTTP/3 error code.</param>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public HttpProtocolException(long errorCode, string message, Exception innerException);
}
