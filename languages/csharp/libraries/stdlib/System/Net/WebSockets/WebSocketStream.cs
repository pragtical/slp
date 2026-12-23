using System.Net.WebSockets;

/// <summary>Provides a `System.IO.Stream` that delegates to a wrapped `System.Net.WebSockets.WebSocketStream.WebSocket`.</summary>
public class WebSocketStream : Stream {

  /// <summary>When overridden in a derived class, gets a value indicating whether the current stream supports reading.</summary>
  /// <returns>`true` if the stream supports reading; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current stream supports seeking.</summary>
  /// <returns>`true` if the stream supports seeking; otherwise, `false`.</returns>
  public bool CanSeek { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the current stream supports writing.</summary>
  /// <returns>`true` if the stream supports writing; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>When overridden in a derived class, gets the length in bytes of the stream.</summary>
  /// <returns>A long value representing the length of the stream in bytes.</returns>
  public long Length { get; }

  /// <summary>When overridden in a derived class, gets or sets the position within the current stream.</summary>
  /// <returns>The current position within the stream.</returns>
  public long Position { get; set; }

  /// <summary>Gets the underlying `System.Net.WebSockets.WebSocketStream.WebSocket` wrapped by this `System.Net.WebSockets.WebSocketStream`.</summary>
  public WebSocket WebSocket { get; }

  /// <summary>Begins an asynchronous write operation. (Consider using `` instead.)</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The byte offset in `buffer` from which to begin writing.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the write is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <returns>An `IAsyncResult` that represents the asynchronous write, which could still be pending.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous read operation. (Consider using `` instead.)</summary>
  /// <param name="buffer">The buffer to read the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data read from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="callback">An optional asynchronous callback, to be called when the read is complete.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <returns>An `` that represents the asynchronous read, which could still be pending.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Creates a `System.Net.WebSockets.WebSocketStream` that delegates to a wrapped `System.Net.WebSockets.WebSocketStream.WebSocket`.</summary>
  /// <param name="webSocket">The wrapped `System.Net.WebSockets.WebSocketStream.WebSocket`.</param>
  /// <param name="writeMessageType">The type of messages that should be written as part of `erload:System.IO.Stream.WriteAsync` calls. Each write produces a message.</param>
  /// <param name="ownsWebSocket">`true` if disposing the `System.IO.Stream` should close the underlying `System.Net.WebSockets.WebSocketStream.WebSocket`; otherwise, `false`. Defaults to `false`.</param>
  /// <returns>A new instance of `System.Net.WebSockets.WebSocketStream` that forwards reads and writes on the `System.IO.Stream` to the underlying `System.Net.WebSockets.WebSocketStream.WebSocket`.</returns>
  public static WebSocketStream Create(WebSocket webSocket, WebSocketMessageType writeMessageType, bool ownsWebSocket = false);

  /// <summary>Creates a `System.Net.WebSockets.WebSocketStream` that delegates to a wrapped `System.Net.WebSockets.WebSocketStream.WebSocket`.</summary>
  /// <param name="webSocket">The wrapped `System.Net.WebSockets.WebSocketStream.WebSocket`.</param>
  /// <param name="writeMessageType">The type of messages that should be written as part of `erload:System.IO.Stream.WriteAsync` calls. Each write produces a message.</param>
  /// <param name="closeTimeout">The amount of time that disposing the `System.Net.WebSockets.WebSocketStream` will wait for a graceful closing of the `System.Net.WebSockets.WebSocketStream.WebSocket`'s output.</param>
  /// <returns>A new instance of `System.Net.WebSockets.WebSocketStream` that forwards reads and writes on the `System.IO.Stream` to the underlying `System.Net.WebSockets.WebSocketStream.WebSocket`.</returns>
  public static WebSocketStream Create(WebSocket webSocket, WebSocketMessageType writeMessageType, TimeSpan closeTimeout);

  /// <summary>Creates a `System.Net.WebSockets.WebSocketStream` that writes a single message to the underlying `System.Net.WebSockets.WebSocketStream.WebSocket`.</summary>
  /// <param name="webSocket">The wrapped `System.Net.WebSockets.WebSocketStream.WebSocket`.</param>
  /// <param name="writeMessageType">The type of messages that should be written as part of `erload:System.IO.Stream.WriteAsync` calls. Each write on the `System.IO.Stream` results in writing a partial message to the underlying `System.Net.WebSockets.WebSocketStream.WebSocket`. When the `System.IO.Stream` is disposed, it will write an empty message to the underlying `System.Net.WebSockets.WebSocketStream.WebSocket` to signal the end of the message.</param>
  /// <returns>A new instance of `System.Net.WebSockets.WebSocketStream` that forwards writes on the `System.IO.Stream` to the underlying `System.Net.WebSockets.WebSocketStream.WebSocket`.</returns>
  public static WebSocketStream CreateWritableMessageStream(WebSocket webSocket, WebSocketMessageType writeMessageType);

  /// <summary>Creates a `System.Net.WebSockets.WebSocketStream` that reads a single message from the underlying `System.Net.WebSockets.WebSocketStream.WebSocket`.</summary>
  /// <param name="webSocket">The wrapped `System.Net.WebSockets.WebSocketStream.WebSocket`.</param>
  /// <returns>A new instance of `System.Net.WebSockets.WebSocketStream` that forwards reads on the `System.IO.Stream` to the underlying `System.Net.WebSockets.WebSocketStream.WebSocket`.</returns>
  public static WebSocketStream CreateReadableMessageStream(WebSocket webSocket);

  /// <summary>Call `DisposeAsync()` to obtain a `ValueTask` value.</summary>
  public ValueTask DisposeAsync();

  /// <summary>Waits for the pending asynchronous read to complete. (Consider using `` instead.)</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to finish.</param>
  /// <returns>The number of bytes read from the stream, between zero (0) and the number of bytes requested. ReadAsync returns zero (0) only if zero bytes were requested or if no more bytes will be available because it's at the end of the stream; otherwise, read operations do not complete until at least one byte is available. If zero bytes are requested, read operations may complete immediately or may not complete until at least one byte is available (but without consuming any data).</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation. (Consider using `` instead.)</summary>
  /// <param name="asyncResult">A reference to the outstanding asynchronous I/O request.</param>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>When overridden in a derived class, clears all buffers for this stream and causes any buffered data to be written to the underlying device.</summary>
  public void Flush();

  /// <summary>Asynchronously clears all buffers for this stream, causes any buffered data to be written to the underlying device, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is ``.</param>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>When overridden in a derived class, reads a sequence of bytes from the current stream and advances the position within the stream by the number of bytes read.</summary>
  /// <param name="buffer">An array of bytes. When this method returns, the buffer contains the specified byte array with the values between `offset` and (`offset` + `count` - 1) replaced by the bytes read from the current source.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin storing the data read from the current stream.</param>
  /// <param name="count">The maximum number of bytes to be read from the current stream.</param>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes requested if that many bytes are not currently available, or zero (0) if `count` is 0 or the end of the stream has been reached.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is ``.</param>
  /// <returns>A task that represents the asynchronous read operation. The value of the `TResult` parameter contains the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if `count` is 0 or if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current stream, advances the position within the stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is ``.</param>
  /// <returns>A task that represents the asynchronous read operation. The value of its `` property contains the total number of bytes read into the buffer. The result value can be less than the length of the buffer if that many bytes are not currently available, or it can be 0 (zero) if the length of the buffer is 0 or if the end of the stream has been reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>When overridden in a derived class, sets the position within the current stream.</summary>
  /// <param name="offset">A byte offset relative to the `origin` parameter.</param>
  /// <param name="origin">A value of type `` indicating the reference point used to obtain the new position.</param>
  /// <returns>The new position within the current stream.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>When overridden in a derived class, sets the length of the current stream.</summary>
  /// <param name="value">The desired length of the current stream in bytes.</param>
  public void SetLength(long value);

  /// <summary>When overridden in a derived class, writes a sequence of bytes to the current stream and advances the current position within this stream by the number of bytes written.</summary>
  /// <param name="buffer">An array of bytes. This method copies `count` bytes from `buffer` to the current stream.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The number of bytes to be written to the current stream.</param>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin copying bytes to the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is ``.</param>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is ``.</param>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);
}
