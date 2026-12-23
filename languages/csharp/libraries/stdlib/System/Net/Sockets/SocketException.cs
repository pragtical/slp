using System.Net.Sockets;

/// <summary>The exception that is thrown when a socket error occurs.</summary>
public class SocketException : Win32Exception {

  /// <summary>Gets the error code that is associated with this exception.</summary>
  /// <returns>An integer error code that is associated with this exception.</returns>
  public int ErrorCode { get; }

  /// <summary>Gets the error message that is associated with this exception.</summary>
  /// <returns>A string that contains the error message.</returns>
  public string Message { get; }

  /// <summary>Gets the error code that is associated with this exception.</summary>
  /// <returns>An integer error code that is associated with this exception.</returns>
  public SocketError SocketErrorCode { get; }

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SocketException` class with the last operating system error code.</summary>
  public SocketException();

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SocketException` class with the specified error code.</summary>
  /// <param name="errorCode">The error code that indicates the error that occurred.</param>
  public SocketException(int errorCode);

  /// <summary>Initializes a new instance of the `System.Net.Sockets.SocketException` class with the specified error code and message.</summary>
  /// <param name="errorCode">The error code that indicates the error that occurred.</param>
  /// <param name="message">The message that describes the error.</param>
  public SocketException(int errorCode, string message);
}
