using System.Net.WebSockets;

/// <summary>Represents an exception that occurred when performing an operation on a WebSocket connection.</summary>
public class WebSocketException : Win32Exception {

  /// <summary>The native error code for the exception that occurred.</summary>
  /// <returns>Returns `System.Int32`.</returns>
  public int ErrorCode { get; }

  /// <summary>Returns a WebSocketError indicating the type of error that occurred.</summary>
  /// <returns>Returns `System.Net.WebSockets.WebSocketError`.</returns>
  public WebSocketError WebSocketErrorCode { get; }

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  public WebSocketException();

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="nativeError">The native error code for the exception.</param>
  public WebSocketException(int nativeError);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="nativeError">The native error code for the exception.</param>
  /// <param name="innerException">Indicates the previous exception that led to the current exception.</param>
  public WebSocketException(int nativeError, Exception innerException);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="nativeError">The native error code for the exception.</param>
  /// <param name="message">The description of the error.</param>
  public WebSocketException(int nativeError, string message);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="error">The error from the WebSocketError enumeration.</param>
  public WebSocketException(WebSocketError error);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="error">The error from the WebSocketError enumeration.</param>
  /// <param name="innerException">Indicates the previous exception that led to the current exception.</param>
  public WebSocketException(WebSocketError error, Exception innerException);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="error">The error from the WebSocketError enumeration.</param>
  /// <param name="nativeError">The native error code for the exception.</param>
  public WebSocketException(WebSocketError error, int nativeError);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="error">The error from the WebSocketError enumeration.</param>
  /// <param name="nativeError">The native error code for the exception.</param>
  /// <param name="innerException">Indicates the previous exception that led to the current exception.</param>
  public WebSocketException(WebSocketError error, int nativeError, Exception innerException);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="error">The error from the WebSocketError enumeration.</param>
  /// <param name="nativeError">The native error code for the exception.</param>
  /// <param name="message">The description of the error.</param>
  public WebSocketException(WebSocketError error, int nativeError, string message);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="error">The error from the WebSocketError enumeration.</param>
  /// <param name="nativeError">The native error code for the exception.</param>
  /// <param name="message">The description of the error.</param>
  /// <param name="innerException">Indicates the previous exception that led to the current exception.</param>
  public WebSocketException(WebSocketError error, int nativeError, string message, Exception innerException);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="error">The error from the WebSocketError enumeration.</param>
  /// <param name="message">The description of the error.</param>
  public WebSocketException(WebSocketError error, string message);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="error">The error from the WebSocketError enumeration.</param>
  /// <param name="message">The description of the error.</param>
  /// <param name="innerException">Indicates the previous exception that led to the current exception.</param>
  public WebSocketException(WebSocketError error, string message, Exception innerException);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="message">The description of the error.</param>
  public WebSocketException(string message);

  /// <summary>Creates an instance of the `System.Net.WebSockets.WebSocketException` class.</summary>
  /// <param name="message">The description of the error.</param>
  /// <param name="innerException">Indicates the previous exception that led to the current exception.</param>
  public WebSocketException(string message, Exception innerException);

  /// <summary>Sets the SerializationInfo object with the file name and line number where the exception occurred.</summary>
  /// <param name="info">A SerializationInfo object.</param>
  /// <param name="context">The contextual information about the source or destination.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
