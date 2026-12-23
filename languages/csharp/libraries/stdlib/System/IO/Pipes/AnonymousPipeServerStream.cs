using System.IO.Pipes;

/// <summary>Exposes a stream around an anonymous pipe, which supports both synchronous and asynchronous read and write operations.</summary>
public class AnonymousPipeServerStream : PipeStream {

  /// <summary>Gets the safe handle for the `System.IO.Pipes.AnonymousPipeClientStream` object that is currently connected to the `System.IO.Pipes.AnonymousPipeServerStream` object.</summary>
  /// <returns>A handle for the `System.IO.Pipes.AnonymousPipeClientStream` object that is currently connected to the `System.IO.Pipes.AnonymousPipeServerStream` object.</returns>
  public SafePipeHandle ClientSafePipeHandle { get; }

  /// <summary>Sets the reading mode for the `System.IO.Pipes.AnonymousPipeServerStream` object. For anonymous pipes, transmission mode must be `System.IO.Pipes.PipeTransmissionMode.Byte`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The transmission mode is not valid. For anonymous pipes, only `System.IO.Pipes.PipeTransmissionMode.Byte` is supported.</exception>
  /// <exception cref="T:System.NotSupportedException">The property is set to `System.IO.Pipes.PipeTransmissionMode.Message`, which is not supported for anonymous pipes.</exception>
  /// <exception cref="T:System.IO.IOException">The connection is broken or another I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <returns>The reading mode for the `System.IO.Pipes.AnonymousPipeServerStream` object.</returns>
  public PipeTransmissionMode ReadMode { set; }

  /// <summary>Gets the pipe transmission mode that is supported by the current pipe.</summary>
  /// <returns>The `System.IO.Pipes.PipeTransmissionMode` that is supported by the current pipe.</returns>
  public PipeTransmissionMode TransmissionMode { get; }

  /// <summary>Initializes a new instance of the `System.IO.Pipes.AnonymousPipeServerStream` class.</summary>
  public AnonymousPipeServerStream();

  /// <summary>Initializes a new instance of the `System.IO.Pipes.AnonymousPipeServerStream` class with the specified pipe direction.</summary>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe. Anonymous pipes can only be in one direction, so `direction` cannot be set to `System.IO.Pipes.PipeDirection.InOut`.</param>
  /// <exception cref="T:System.NotSupportedException">`direction` is set to `System.IO.Pipes.PipeDirection.InOut`.</exception>
  public AnonymousPipeServerStream(PipeDirection direction);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.AnonymousPipeServerStream` class from the specified pipe handles.</summary>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe. Anonymous pipes can only be in one direction, so `direction` cannot be set to `System.IO.Pipes.PipeDirection.InOut`.</param>
  /// <param name="serverSafePipeHandle">A safe handle for the pipe that this `System.IO.Pipes.AnonymousPipeServerStream` object will encapsulate.</param>
  /// <param name="clientSafePipeHandle">A safe handle for the `System.IO.Pipes.AnonymousPipeClientStream` object.</param>
  /// <exception cref="T:System.ArgumentException">`serverSafePipeHandle` or `clientSafePipeHandle` is an invalid handle.</exception>
  /// <exception cref="T:System.ArgumentNullException">`serverSafePipeHandle` or `clientSafePipeHandle` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`direction` is set to `System.IO.Pipes.PipeDirection.InOut`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as a disk error, has occurred. -or- The stream has been closed.</exception>
  public AnonymousPipeServerStream(PipeDirection direction, SafePipeHandle serverSafePipeHandle, SafePipeHandle clientSafePipeHandle);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.AnonymousPipeServerStream` class with the specified pipe direction and inheritability mode.</summary>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe. Anonymous pipes can only be in one direction, so `direction` cannot be set to `System.IO.Pipes.PipeDirection.InOut`.</param>
  /// <param name="inheritability">One of the enumeration values that determines whether the underlying handle can be inherited by child processes. Must be set to either `System.IO.HandleInheritability.None` or `System.IO.HandleInheritability.Inheritable`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inheritability` is not set to either `System.IO.HandleInheritability.None` or `System.IO.HandleInheritability.Inheritable`.</exception>
  /// <exception cref="T:System.NotSupportedException">`direction` is set to `System.IO.Pipes.PipeDirection.InOut`.</exception>
  public AnonymousPipeServerStream(PipeDirection direction, HandleInheritability inheritability);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.AnonymousPipeServerStream` class with the specified pipe direction, inheritability mode, and buffer size.</summary>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe. Anonymous pipes can only be in one direction, so `direction` cannot be set to `System.IO.Pipes.PipeDirection.InOut`.</param>
  /// <param name="inheritability">One of the enumeration values that determines whether the underlying handle can be inherited by child processes. Must be set to either `System.IO.HandleInheritability.None` or `System.IO.HandleInheritability.Inheritable`.</param>
  /// <param name="bufferSize">The size of the buffer. This value must be greater than or equal to 0.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inheritability` is not set to either `System.IO.HandleInheritability.None` or `System.IO.HandleInheritability.Inheritable`. -or- `bufferSize` is less than 0.</exception>
  /// <exception cref="T:System.NotSupportedException">`direction` is set to `System.IO.Pipes.PipeDirection.InOut`.</exception>
  public AnonymousPipeServerStream(PipeDirection direction, HandleInheritability inheritability, int bufferSize);

  /// <summary>Closes the local copy of the `System.IO.Pipes.AnonymousPipeClientStream` object's handle.</summary>
  public void DisposeLocalCopyOfClientHandle();

  /// <summary>Gets the connected `System.IO.Pipes.AnonymousPipeClientStream` object's handle as a string.</summary>
  /// <returns>A string that represents the connected `System.IO.Pipes.AnonymousPipeClientStream` object's handle.</returns>
  public string GetClientHandleAsString();
}
