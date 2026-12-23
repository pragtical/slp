using System.IO.Pipes;

/// <summary>Exposes a `System.IO.Stream` around a named pipe, which supports both synchronous and asynchronous read and write operations.</summary>
public class NamedPipeClientStream : PipeStream {

  /// <summary>Gets the number of server instances that share the same pipe name.</summary>
  /// <exception cref="T:System.InvalidOperationException">The pipe handle has not been set. -or- The current `System.IO.Pipes.NamedPipeClientStream` object has not yet connected to a `System.IO.Pipes.NamedPipeServerStream` object.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe is broken or an I/O error occurred.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The underlying pipe handle is closed.</exception>
  /// <returns>The number of server instances that share the same pipe name.</returns>
  public int NumberOfServerInstances { get; }

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeClientStream` class for the specified pipe handle with the specified pipe direction.</summary>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="isAsync">`true` to indicate that the handle was opened asynchronously; otherwise, `false`.</param>
  /// <param name="isConnected">`true` to indicate that the pipe is connected; otherwise, `false`.</param>
  /// <param name="safePipeHandle">A safe handle for the pipe that this `System.IO.Pipes.NamedPipeClientStream` object will encapsulate.</param>
  /// <exception cref="T:System.IO.IOException">The stream has been closed.</exception>
  /// <exception cref="T:System.ArgumentException">`safePipeHandle` is not a valid handle.</exception>
  /// <exception cref="T:System.ArgumentNullException">`safePipeHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`direction` is not a valid `System.IO.Pipes.PipeDirection` value.</exception>
  public NamedPipeClientStream(PipeDirection direction, bool isAsync, bool isConnected, SafePipeHandle safePipeHandle);

  /// <summary>Call `new NamedPipeClientStream(direction, isAsync, safePipeHandle)`.</summary>
  public NamedPipeClientStream(PipeDirection direction, bool isAsync, SafePipeHandle safePipeHandle);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeClientStream` class with the specified pipe name.</summary>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous".</exception>
  public NamedPipeClientStream(string pipeName);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeClientStream` class with the specified pipe and server names.</summary>
  /// <param name="serverName">The name of the remote computer to connect to, or "." to specify the local computer.</param>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` or `serverName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` or `serverName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous".</exception>
  public NamedPipeClientStream(string serverName, string pipeName);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeClientStream` class with the specified pipe and server names, and the specified pipe options, security impersonation level, and inheritability mode.</summary>
  /// <param name="serverName">The name of the remote computer to connect to, or "." to specify the local computer.</param>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="desiredAccessRights">One of the enumeration values that specifies the desired access rights of the pipe.</param>
  /// <param name="options">One of the enumeration values that determines how to open or create the pipe.</param>
  /// <param name="impersonationLevel">One of the enumeration values that determines the security impersonation level.</param>
  /// <param name="inheritability">One of the enumeration values that determines whether the underlying handle will be inheritable by child processes.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` or `serverName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` or `serverName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `options` is not a valid `System.IO.Pipes.PipeOptions` value. -or- `impersonationLevel` is not a valid `System.Security.Principal.TokenImpersonationLevel` value. -or- `inheritability` is not a valid `System.IO.HandleInheritability` value.</exception>
  public NamedPipeClientStream(string serverName, string pipeName, PipeAccessRights desiredAccessRights, PipeOptions options, TokenImpersonationLevel impersonationLevel, HandleInheritability inheritability);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeClientStream` class with the specified pipe and server names, and the specified pipe direction.</summary>
  /// <param name="serverName">The name of the remote computer to connect to, or "." to specify the local computer.</param>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` or `serverName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` or `serverName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `direction` is not a valid `System.IO.Pipes.PipeDirection` value.</exception>
  public NamedPipeClientStream(string serverName, string pipeName, PipeDirection direction);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeClientStream` class with the specified pipe and server names, and the specified pipe direction and pipe options.</summary>
  /// <param name="serverName">The name of the remote computer to connect to, or "." to specify the local computer.</param>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="options">One of the enumeration values that determines how to open or create the pipe.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` or `serverName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` or `serverName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `direction` is not a valid `System.IO.Pipes.PipeDirection` value. -or- `options` is not a valid `System.IO.Pipes.PipeOptions` value.</exception>
  public NamedPipeClientStream(string serverName, string pipeName, PipeDirection direction, PipeOptions options);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeClientStream` class with the specified pipe and server names, and the specified pipe direction, pipe options, and security impersonation level.</summary>
  /// <param name="serverName">The name of the remote computer to connect to, or "." to specify the local computer.</param>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="options">One of the enumeration values that determines how to open or create the pipe.</param>
  /// <param name="impersonationLevel">One of the enumeration values that determines the security impersonation level.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` or `serverName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` or `serverName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `direction` is not a valid `System.IO.Pipes.PipeDirection` value. -or- `options` is not a valid `System.IO.Pipes.PipeOptions` value. -or- `impersonationLevel` is not a valid `System.Security.Principal.TokenImpersonationLevel` value.</exception>
  public NamedPipeClientStream(string serverName, string pipeName, PipeDirection direction, PipeOptions options, TokenImpersonationLevel impersonationLevel);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeClientStream` class with the specified pipe and server names, and the specified pipe direction, pipe options, security impersonation level, and inheritability mode.</summary>
  /// <param name="serverName">The name of the remote computer to connect to, or "." to specify the local computer.</param>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="options">One of the enumeration values that determines how to open or create the pipe.</param>
  /// <param name="impersonationLevel">One of the enumeration values that determines the security impersonation level.</param>
  /// <param name="inheritability">One of the enumeration values that determines whether the underlying handle will be inheritable by child processes.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` or `serverName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` or `serverName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `direction` is not a valid `System.IO.Pipes.PipeDirection` value. -or- `options` is not a valid `System.IO.Pipes.PipeOptions` value. -or- `impersonationLevel` is not a valid `System.Security.Principal.TokenImpersonationLevel` value. -or- `inheritability` is not a valid `System.IO.HandleInheritability` value.</exception>
  public NamedPipeClientStream(string serverName, string pipeName, PipeDirection direction, PipeOptions options, TokenImpersonationLevel impersonationLevel, HandleInheritability inheritability);

  /// <summary>Connects to a waiting server with an infinite time-out value.</summary>
  /// <exception cref="T:System.InvalidOperationException">The client is already connected.</exception>
  public void Connect();

  /// <summary>Connects to a waiting server within the specified time-out period.</summary>
  /// <param name="timeout">The number of milliseconds to wait for the server to respond before the connection times out.</param>
  /// <exception cref="T:System.TimeoutException">Could not connect to the server within the specified `timeout` period.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is less than 0 and not set to `System.Threading.Timeout.Infinite`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The client is already connected.</exception>
  /// <exception cref="T:System.IO.IOException">The server is connected to another client and the time-out period has expired.</exception>
  public void Connect(int timeout);

  /// <summary>Connects to a waiting server within the specified timeout period.</summary>
  /// <param name="timeout">The amount of time to wait for the server to respond before the connection times out.</param>
  public void Connect(TimeSpan timeout);

  /// <summary>Asynchronously connects to a waiting server with an infinite timeout period.</summary>
  /// <returns>A task that represents the asynchronous connect operation.</returns>
  public Task ConnectAsync();

  /// <summary>Asynchronously connects to a waiting server within the specified timeout period.</summary>
  /// <param name="timeout">The number of milliseconds to wait for the server to respond before the connection times out.</param>
  /// <returns>A task that represents the asynchronous connect operation.</returns>
  public Task ConnectAsync(int timeout);

  /// <summary>Asynchronously connects to a waiting server within the specified timeout period and monitors cancellation requests.</summary>
  /// <param name="timeout">The number of milliseconds to wait for the server to respond before the connection times out.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous connect operation.</returns>
  public Task ConnectAsync(int timeout, CancellationToken cancellationToken);

  /// <summary>Asynchronously connects to a waiting server within the specified timeout period and monitors cancellation requests.</summary>
  /// <param name="timeout">The amount of time to wait for the server to respond before the connection times out.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous connect operation.</returns>
  public Task ConnectAsync(TimeSpan timeout, CancellationToken cancellationToken);

  /// <summary>Asynchronously connects to a waiting server and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous connect operation.</returns>
  public Task ConnectAsync(CancellationToken cancellationToken);
}
