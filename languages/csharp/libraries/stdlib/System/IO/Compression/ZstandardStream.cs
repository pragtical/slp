using System.IO.Compression;

/// <summary>Use `ZstandardStream` from `System.IO.Compression.ZstandardStream`.</summary>
public class ZstandardStream : Stream {

  /// <summary>Access the `Stream` property `ZstandardStream.BaseStream`.</summary>
  public Stream BaseStream { get; }

  /// <summary>Access the `bool` property `ZstandardStream.CanRead`.</summary>
  public bool CanRead { get; }

  /// <summary>Access the `bool` property `ZstandardStream.CanSeek`.</summary>
  public bool CanSeek { get; }

  /// <summary>Access the `bool` property `ZstandardStream.CanWrite`.</summary>
  public bool CanWrite { get; }

  /// <summary>Access the `long` property `ZstandardStream.Length`.</summary>
  public long Length { get; }

  /// <summary>Access the `long` property `ZstandardStream.Position`.</summary>
  public long Position { get; set; }

  /// <summary>Call `new ZstandardStream(stream, compressionLevel)`.</summary>
  public ZstandardStream(Stream stream, CompressionLevel compressionLevel);

  /// <summary>Call `new ZstandardStream(stream, compressionLevel, leaveOpen)`.</summary>
  public ZstandardStream(Stream stream, CompressionLevel compressionLevel, bool leaveOpen);

  /// <summary>Call `new ZstandardStream(stream, mode)`.</summary>
  public ZstandardStream(Stream stream, CompressionMode mode);

  /// <summary>Call `new ZstandardStream(stream, mode, leaveOpen)`.</summary>
  public ZstandardStream(Stream stream, CompressionMode mode, bool leaveOpen);

  /// <summary>Call `new ZstandardStream(stream, mode, dictionary, leaveOpen)`.</summary>
  public ZstandardStream(Stream stream, CompressionMode mode, ZstandardDictionary dictionary, bool leaveOpen = false);

  /// <summary>Call `new ZstandardStream(stream, compressionOptions, leaveOpen)`.</summary>
  public ZstandardStream(Stream stream, ZstandardCompressionOptions compressionOptions, bool leaveOpen = false);

  /// <summary>Call `new ZstandardStream(stream, decoder, leaveOpen)`.</summary>
  public ZstandardStream(Stream stream, ZstandardDecoder decoder, bool leaveOpen = false);

  /// <summary>Call `new ZstandardStream(stream, decompressionOptions, leaveOpen)`.</summary>
  public ZstandardStream(Stream stream, ZstandardDecompressionOptions decompressionOptions, bool leaveOpen = false);

  /// <summary>Call `new ZstandardStream(stream, encoder, leaveOpen)`.</summary>
  public ZstandardStream(Stream stream, ZstandardEncoder encoder, bool leaveOpen = false);

  /// <summary>Call `BeginRead(buffer, offset, count, callback, state)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Call `BeginWrite(buffer, offset, count, callback, state)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Call `DisposeAsync()` to obtain a `ValueTask` value.</summary>
  public ValueTask DisposeAsync();

  /// <summary>Call `EndRead(asyncResult)` to obtain a `int` value.</summary>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Call `EndWrite(asyncResult)`.</summary>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Call `Flush()`.</summary>
  public void Flush();

  /// <summary>Call `FlushAsync(cancellationToken)` to obtain a `Task` value.</summary>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Call `Read(buffer, offset, count)` to obtain a `int` value.</summary>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Call `Read(buffer)` to obtain a `int` value.</summary>
  public int Read(Span<byte> buffer);

  /// <summary>Call `ReadAsync(buffer, offset, count, cancellationToken)` to obtain a `Task&lt;int&gt;` value.</summary>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Call `ReadAsync(buffer, cancellationToken)` to obtain a `ValueTask&lt;int&gt;` value.</summary>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Call `ReadByte()` to obtain a `int` value.</summary>
  public int ReadByte();

  /// <summary>Call `Seek(offset, origin)` to obtain a `long` value.</summary>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Call `SetLength(value)`.</summary>
  public void SetLength(long value);

  /// <summary>Call `SetSourceLength(length)`.</summary>
  public void SetSourceLength(long length);

  /// <summary>Call `Write(buffer, offset, count)`.</summary>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Call `Write(buffer)`.</summary>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Call `WriteAsync(buffer, offset, count, cancellationToken)` to obtain a `Task` value.</summary>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Call `WriteAsync(buffer, cancellationToken)` to obtain a `ValueTask` value.</summary>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Call `WriteByte(value)`.</summary>
  public void WriteByte(byte value);
}
