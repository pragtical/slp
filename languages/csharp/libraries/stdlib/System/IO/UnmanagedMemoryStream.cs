using System.IO;

/// <summary>Provides access to unmanaged blocks of memory from managed code.</summary>
public class UnmanagedMemoryStream : Stream {

  /// <summary>Gets a value indicating whether a stream supports reading.</summary>
  /// <returns>`false` if the object was created by a constructor with an `access` parameter that did not include reading the stream and if the stream is closed; otherwise, `true`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether a stream supports seeking.</summary>
  /// <returns>`false` if the stream is closed; otherwise, `true`.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value indicating whether a stream supports writing.</summary>
  /// <returns>`false` if the object was created by a constructor with an `access` parameter value that supports writing or was created by a constructor that had no parameters, or if the stream is closed; otherwise, `true`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets the stream length (size) or the total amount of memory assigned to a stream (capacity).</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <returns>The size or capacity of the stream.</returns>
  public long Capacity { get; }

  /// <summary>Gets the length of the data in a stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <returns>The length of the data in the stream.</returns>
  public long Length { get; }

  /// <summary>Gets or sets the current position in a stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The position is set to a value that is less than zero, or the position is larger than `System.Int32.MaxValue` or results in overflow when added to the current pointer.</exception>
  /// <returns>The current position in the stream.</returns>
  public long Position { get; set; }

  /// <summary>Gets or sets a byte pointer to a stream based on the current position in the stream.</summary>
  /// <exception cref="T:System.IndexOutOfRangeException">The current position is larger than the capacity of the stream.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The position is being set is not a valid position in the current stream.</exception>
  /// <exception cref="T:System.IO.IOException">The pointer is being set to a lower value than the starting position of the stream.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream was initialized for use with a `System.Runtime.InteropServices.SafeBuffer`. The `System.IO.UnmanagedMemoryStream.PositionPointer` property is valid only for streams that are initialized with a `System.Byte` pointer.</exception>
  /// <returns>A byte pointer.</returns>
  public byte* PositionPointer { get; set; }

  /// <summary>Initializes a new instance of the `System.IO.UnmanagedMemoryStream` class using the specified location and memory length.</summary>
  /// <param name="pointer">A pointer to an unmanaged memory location.</param>
  /// <param name="length">The length of the memory to use.</param>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `pointer` value is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `length` value is less than zero. -or- The `length` is large enough to cause an overflow.</exception>
  public UnmanagedMemoryStream(byte* pointer, long length);

  /// <summary>Initializes a new instance of the `System.IO.UnmanagedMemoryStream` class using the specified location, memory length, total amount of memory, and file access values.</summary>
  /// <param name="pointer">A pointer to an unmanaged memory location.</param>
  /// <param name="length">The length of the memory to use.</param>
  /// <param name="capacity">The total amount of memory assigned to the stream.</param>
  /// <param name="access">One of the `System.IO.FileAccess` values.</param>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `pointer` value is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `length` value is less than zero. -or- The `capacity` value is less than zero. -or- The `length` value is greater than the `capacity` value.</exception>
  public UnmanagedMemoryStream(byte* pointer, long length, long capacity, FileAccess access);

  /// <summary>Initializes a new instance of the `System.IO.UnmanagedMemoryStream` class in a safe buffer with a specified offset and length.</summary>
  /// <param name="buffer">The buffer to contain the unmanaged memory stream.</param>
  /// <param name="offset">The byte position in the buffer at which to start the unmanaged memory stream.</param>
  /// <param name="length">The length of the unmanaged memory stream.</param>
  public UnmanagedMemoryStream(SafeBuffer buffer, long offset, long length);

  /// <summary>Initializes a new instance of the `System.IO.UnmanagedMemoryStream` class in a safe buffer with a specified offset, length, and file access.</summary>
  /// <param name="buffer">The buffer to contain the unmanaged memory stream.</param>
  /// <param name="offset">The byte position in the buffer at which to start the unmanaged memory stream.</param>
  /// <param name="length">The length of the unmanaged memory stream.</param>
  /// <param name="access">The mode of file access to the unmanaged memory stream.</param>
  public UnmanagedMemoryStream(SafeBuffer buffer, long offset, long length, FileAccess access);

  /// <summary>Overrides the `System.IO.Stream.Flush` method so that no action is performed.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Flush();

  /// <summary>Overrides the `System.IO.Stream.FlushAsync(System.Threading.CancellationToken)` method so that the operation is cancelled if specified, but no other action is performed.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Reads the specified number of bytes into the specified array.</summary>
  /// <param name="buffer">When this method returns, contains the specified byte array with the values between `offset` and (`offset` + `count` - 1) replaced by the bytes read from the current source. This parameter is passed uninitialized.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin storing the data read from the current stream.</param>
  /// <param name="count">The maximum number of bytes to read from the current stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The underlying memory does not support reading. -or- The `System.IO.UnmanagedMemoryStream.CanRead` property is set to `false`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter is set to `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` parameter is less than zero. -or- The `count` parameter is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The length of the buffer array minus the `offset` parameter is less than the `count` parameter.</exception>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes requested if that many bytes are not currently available, or zero (0) if the end of the stream has been reached.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads all the bytes of this unmanaged memory stream into the specified span of bytes.</summary>
  /// <returns>The total number of bytes read into the destination.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously reads the specified number of bytes into the specified array.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads the unmanaged memory stream bytes into the memory region.</summary>
  /// <param name="buffer">When the asynchronous method finishes, this memory region contains all the bytes read from the unmanaged memory stream.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, and wraps the total number of bytes read into the buffer.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from a stream and advances the position within the stream by one byte, or returns -1 if at the end of the stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The underlying memory does not support reading. -or- The current position is at the end of the stream.</exception>
  /// <returns>The unsigned byte cast to an `System.Int32` object, or -1 if at the end of the stream.</returns>
  public int ReadByte();

  /// <summary>Sets the current position of the current stream to the given value.</summary>
  /// <param name="offset">The point relative to `origin` to begin seeking from.</param>
  /// <param name="loc">Specifies the beginning, the end, or the current position as a reference point for `origin`, using a value of type `System.IO.SeekOrigin`.</param>
  /// <exception cref="T:System.IO.IOException">An attempt was made to seek before the beginning of the stream.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` value is larger than the maximum size of the stream.</exception>
  /// <exception cref="T:System.ArgumentException">`loc` is invalid.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <returns>The new position in the stream.</returns>
  public long Seek(long offset, SeekOrigin loc);

  /// <summary>Sets the length of a stream to a specified value.</summary>
  /// <param name="value">The length of the stream.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The underlying memory does not support writing. -or- An attempt is made to write to the stream and the `System.IO.UnmanagedMemoryStream.CanWrite` property is `false`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified `value` exceeds the capacity of the stream. -or- The specified `value` is negative.</exception>
  public void SetLength(long value);

  /// <summary>Writes a block of bytes to the current stream using data from a buffer.</summary>
  /// <param name="buffer">The byte array from which to copy bytes to the current stream.</param>
  /// <param name="offset">The offset in the buffer at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The number of bytes to write to the current stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The underlying memory does not support writing. -or- An attempt is made to write to the stream and the `System.IO.UnmanagedMemoryStream.CanWrite` property is `false`. -or- The `count` value is greater than the capacity of the stream. -or- The position is at the end of the stream capacity.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">One of the specified parameters is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The `offset` parameter minus the length of the `buffer` parameter is less than the `count` parameter.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `buffer` parameter is `null`.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes a block of bytes to the current unmanaged memory stream using data from the provided span of bytes.</summary>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin copying bytes to the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a span of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current position in the file stream.</summary>
  /// <param name="value">A byte value written to the stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The underlying memory does not support writing. -or- An attempt is made to write to the stream and the `System.IO.UnmanagedMemoryStream.CanWrite` property is `false`. -or- The current position is at the end of the capacity of the stream.</exception>
  /// <exception cref="T:System.IO.IOException">The supplied `value` causes the stream exceed its maximum capacity.</exception>
  public void WriteByte(byte value);
}
