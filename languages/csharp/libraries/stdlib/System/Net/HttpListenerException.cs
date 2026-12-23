using System.Net;

/// <summary>The exception that is thrown when an error occurs processing an HTTP request.</summary>
public class HttpListenerException : Win32Exception {

  /// <summary>Gets a value that identifies the error that occurred.</summary>
  /// <returns>A `System.Int32` value.</returns>
  public int ErrorCode { get; }

  /// <summary>Initializes a new instance of the `System.Net.HttpListenerException` class.</summary>
  public HttpListenerException();

  /// <summary>Initializes a new instance of the `System.Net.HttpListenerException` class using the specified error code.</summary>
  /// <param name="errorCode">A `System.Int32` value that identifies the error that occurred.</param>
  public HttpListenerException(int errorCode);

  /// <summary>Initializes a new instance of the `System.Net.HttpListenerException` class using the specified error code and message.</summary>
  /// <param name="errorCode">A `System.Int32` value that identifies the error that occurred.</param>
  /// <param name="message">A `System.String` that describes the error that occurred.</param>
  public HttpListenerException(int errorCode, string message);
}
