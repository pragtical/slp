using System.IO.Pipes;

/// <summary>Exposes a `System.IO.Stream` around a named pipe, supporting both synchronous and asynchronous read and write operations.</summary>
public class NamedPipeServerStream : PipeStream {

  /// <summary>Represents the maximum number of server instances that the system resources allow.</summary>
  public const int MaxAllowedServerInstances;

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeServerStream` class from the specified pipe handle.</summary>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="isAsync">`true` to indicate that the handle was opened asynchronously; otherwise, `false`.</param>
  /// <param name="isConnected">`true` to indicate that the pipe is connected; otherwise, `false`.</param>
  /// <param name="safePipeHandle">A safe handle for the pipe that this `System.IO.Pipes.NamedPipeServerStream` object will encapsulate.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`direction` is not a valid `System.IO.Pipes.PipeDirection` value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`safePipeHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`safePipeHandle` is an invalid handle.</exception>
  /// <exception cref="T:System.IO.IOException">`safePipeHandle` is not a valid pipe handle. -or- The maximum number of server instances has been exceeded.</exception>
  public NamedPipeServerStream(PipeDirection direction, bool isAsync, bool isConnected, SafePipeHandle safePipeHandle);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeServerStream` class with the specified pipe name.</summary>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous".</exception>
  /// <exception cref="T:System.NotSupportedException">`pipeName` contains a colon (":").</exception>
  /// <exception cref="T:System.IO.IOException">The maximum number of server instances has been exceeded.</exception>
  public NamedPipeServerStream(string pipeName);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeServerStream` class with the specified pipe name and pipe direction.</summary>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `direction` is not a valid `System.IO.Pipes.PipeDirection` value.</exception>
  /// <exception cref="T:System.NotSupportedException">`pipeName` contains a colon (":").</exception>
  /// <exception cref="T:System.IO.IOException">The maximum number of server instances has been exceeded.</exception>
  public NamedPipeServerStream(string pipeName, PipeDirection direction);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeServerStream` class with the specified pipe name, pipe direction, and maximum number of server instances.</summary>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="maxNumberOfServerInstances">The maximum number of server instances that share the same name. You can pass `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances` for this value.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `direction` is not a valid `System.IO.Pipes.PipeDirection` value. -or- A non-negative number is required. -or- `maxNumberOfServerInstances` is less than -1 or greater than 254 (-1 indicates `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances`) -or- `System.IO.HandleInheritability.None` or `System.IO.HandleInheritability.Inheritable` is required. -or- Access rights is limited to the `System.IO.Pipes.PipeAccessRights.ChangePermissions` , `System.IO.Pipes.PipeAccessRights.TakeOwnership` , and `System.IO.Pipes.PipeAccessRights.AccessSystemSecurity` flags.</exception>
  /// <exception cref="T:System.NotSupportedException">`pipeName` contains a colon (":").</exception>
  /// <exception cref="T:System.IO.IOException">The maximum number of server instances has been exceeded.</exception>
  public NamedPipeServerStream(string pipeName, PipeDirection direction, int maxNumberOfServerInstances);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeServerStream` class with the specified pipe name, pipe direction, maximum number of server instances, and transmission mode.</summary>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="maxNumberOfServerInstances">The maximum number of server instances that share the same name. You can pass `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances` for this value.</param>
  /// <param name="transmissionMode">One of the enumeration values that determines the transmission mode of the pipe.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `direction` is not a valid `System.IO.Pipes.PipeDirection` value. -or- `maxNumberOfServerInstances` is less than -1 or greater than 254 (-1 indicates `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances`)</exception>
  /// <exception cref="T:System.NotSupportedException">`pipeName` contains a colon (":").</exception>
  /// <exception cref="T:System.IO.IOException">The maximum number of server instances has been exceeded.</exception>
  public NamedPipeServerStream(string pipeName, PipeDirection direction, int maxNumberOfServerInstances, PipeTransmissionMode transmissionMode);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeServerStream` class with the specified pipe name, pipe direction, maximum number of server instances, transmission mode, and pipe options.</summary>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="maxNumberOfServerInstances">The maximum number of server instances that share the same name. You can pass `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances` for this value.</param>
  /// <param name="transmissionMode">One of the enumeration values that determines the transmission mode of the pipe.</param>
  /// <param name="options">One of the enumeration values that determines how to open or create the pipe.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `direction` is not a valid `System.IO.Pipes.PipeDirection` value. -or- `maxNumberOfServerInstances` is less than -1 or greater than 254 (-1 indicates `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances`) -or- `options` is not a valid `System.IO.Pipes.PipeOptions` value.</exception>
  /// <exception cref="T:System.NotSupportedException">`pipeName` contains a colon (":").</exception>
  /// <exception cref="T:System.IO.IOException">The maximum number of server instances has been exceeded.</exception>
  public NamedPipeServerStream(string pipeName, PipeDirection direction, int maxNumberOfServerInstances, PipeTransmissionMode transmissionMode, PipeOptions options);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.NamedPipeServerStream` class with the specified pipe name, pipe direction, maximum number of server instances, transmission mode, pipe options, and recommended in and out buffer sizes.</summary>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="maxNumberOfServerInstances">The maximum number of server instances that share the same name. You can pass `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances` for this value.</param>
  /// <param name="transmissionMode">One of the enumeration values that determines the transmission mode of the pipe.</param>
  /// <param name="options">One of the enumeration values that determines how to open or create the pipe.</param>
  /// <param name="inBufferSize">A positive value greater than 0 that indicates the input buffer size.</param>
  /// <param name="outBufferSize">A positive value greater than 0 that indicates the output buffer size.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pipeName` is set to "anonymous". -or- `direction` is not a valid `System.IO.Pipes.PipeDirection` value. -or- `maxNumberOfServerInstances` is less than -1 or greater than 254 (-1 indicates `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances`) -or- `options` is not a valid `System.IO.Pipes.PipeOptions` value. -or- `inBufferSize` is negative.</exception>
  /// <exception cref="T:System.NotSupportedException">`pipeName` contains a colon (":").</exception>
  /// <exception cref="T:System.IO.IOException">The maximum number of server instances has been exceeded.</exception>
  public NamedPipeServerStream(string pipeName, PipeDirection direction, int maxNumberOfServerInstances, PipeTransmissionMode transmissionMode, PipeOptions options, int inBufferSize, int outBufferSize);

  /// <summary>Begins an asynchronous operation to wait for a client to connect.</summary>
  /// <param name="callback">The method to call when a client connects to the `System.IO.Pipes.NamedPipeServerStream` object.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous request from other requests.</param>
  /// <exception cref="T:System.InvalidOperationException">The pipe was not opened asynchronously. -or- A pipe connection has already been established. -or- The pipe handle has not been set.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe connection has been broken.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <returns>An object that references the asynchronous request.</returns>
  public IAsyncResult BeginWaitForConnection(AsyncCallback callback, object state);

  /// <summary>Disconnects the current connection.</summary>
  /// <exception cref="T:System.InvalidOperationException">No pipe connections have been made yet. -or- The connected pipe has already disconnected. -or- The pipe handle has not been set.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  public void Disconnect();

  /// <summary>Ends an asynchronous operation to wait for a client to connect.</summary>
  /// <param name="asyncResult">The pending asynchronous request.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The pipe was not opened asynchronously. -or- The pipe handle has not been set.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe connection has been broken.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  public void EndWaitForConnection(IAsyncResult asyncResult);

  /// <summary>Gets the user name of the client on the other end of the pipe.</summary>
  /// <exception cref="T:System.InvalidOperationException">No pipe connections have been made yet. -or- The connected pipe has already disconnected. -or- The pipe handle has not been set.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe connection has been broken. -or- The user name of the client is longer than 19 characters.</exception>
  /// <returns>The user name of the client on the other end of the pipe.</returns>
  public string GetImpersonationUserName();

  /// <summary>Calls a delegate while impersonating the client.</summary>
  /// <param name="impersonationWorker">The delegate that specifies a method to call.</param>
  /// <exception cref="T:System.InvalidOperationException">No pipe connections have been made yet. -or- The connected pipe has already disconnected. -or- The pipe handle has not been set.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe connection has been broken. -or- An I/O error occurred.</exception>
  public void RunAsClient(PipeStreamImpersonationWorker impersonationWorker);

  /// <summary>Waits for a client to connect to this `System.IO.Pipes.NamedPipeServerStream` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">A pipe connection has already been established. -or- The pipe handle has not been set.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <exception cref="T:System.IO.IOException">The pipe connection has been broken.</exception>
  public void WaitForConnection();

  /// <summary>Asynchronously waits for a client to connect to this `System.IO.Pipes.NamedPipeServerStream` object.</summary>
  /// <returns>A task that represents the asynchronous wait operation.</returns>
  public Task WaitForConnectionAsync();

  /// <summary>Asynchronously waits for a client to connect to this `System.IO.Pipes.NamedPipeServerStream` object and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous wait operation.</returns>
  public Task WaitForConnectionAsync(CancellationToken cancellationToken);
}
