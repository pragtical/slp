using System.IO.Pipes;

/// <summary>Exposes the client side of an anonymous pipe stream, which supports both synchronous and asynchronous read and write operations (without cancellation support on Windows platforms).</summary>
public class AnonymousPipeClientStream : PipeStream {

  /// <summary>Sets the reading mode for the `System.IO.Pipes.AnonymousPipeClientStream` object.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The transmission mode is not valid. For anonymous pipes, only `System.IO.Pipes.PipeTransmissionMode.Byte` is supported.</exception>
  /// <exception cref="T:System.NotSupportedException">The transmission mode is `System.IO.Pipes.PipeTransmissionMode.Message`.</exception>
  /// <exception cref="T:System.IO.IOException">The connection is broken or another I/O error occurs.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The pipe is closed.</exception>
  /// <returns>The `System.IO.Pipes.PipeTransmissionMode` for the `System.IO.Pipes.AnonymousPipeClientStream` object.</returns>
  public PipeTransmissionMode ReadMode { set; }

  /// <summary>Gets the pipe transmission mode supported by the current pipe.</summary>
  /// <returns>The `System.IO.Pipes.PipeTransmissionMode` supported by the current pipe.</returns>
  public PipeTransmissionMode TransmissionMode { get; }

  /// <summary>Initializes a new instance of the `System.IO.Pipes.AnonymousPipeClientStream` class from the specified handle.</summary>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe. Anonymous pipes can only be in one direction, so `direction` cannot be set to `System.IO.Pipes.PipeDirection.InOut`.</param>
  /// <param name="safePipeHandle">A safe handle for the pipe that this `System.IO.Pipes.AnonymousPipeClientStream` object will encapsulate.</param>
  /// <exception cref="T:System.ArgumentException">`safePipeHandle` is not a valid handle.</exception>
  /// <exception cref="T:System.ArgumentNullException">`safePipeHandle` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`direction` is set to `System.IO.Pipes.PipeDirection.InOut`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as a disk error, has occurred. -or- The stream has been closed.</exception>
  public AnonymousPipeClientStream(PipeDirection direction, SafePipeHandle safePipeHandle);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.AnonymousPipeClientStream` class with the specified pipe direction and a string representation of the pipe handle.</summary>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe. Anonymous pipes can only be in one direction, so `direction` cannot be set to `System.IO.Pipes.PipeDirection.InOut`.</param>
  /// <param name="pipeHandleAsString">A string that represents the pipe handle.</param>
  /// <exception cref="T:System.ArgumentException">`pipeHandleAsString` is an invalid handle.</exception>
  /// <exception cref="T:System.ArgumentNullException">`pipeHandleAsString` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`direction` is set to `System.IO.Pipes.PipeDirection.InOut`.</exception>
  public AnonymousPipeClientStream(PipeDirection direction, string pipeHandleAsString);

  /// <summary>Initializes a new instance of the `System.IO.Pipes.AnonymousPipeClientStream` class with the specified string representation of the pipe handle.</summary>
  /// <param name="pipeHandleAsString">A string that represents the pipe handle.</param>
  /// <exception cref="T:System.IO.IOException">`pipeHandleAsString` is not a valid pipe handle.</exception>
  public AnonymousPipeClientStream(string pipeHandleAsString);
}
