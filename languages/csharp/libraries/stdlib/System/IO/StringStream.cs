using System.IO;

/// <summary>Use `StringStream` from `System.IO.StringStream`.</summary>
public class StringStream : Stream {

  /// <summary>Access the `bool` property `StringStream.CanRead`.</summary>
  public bool CanRead { get; }

  /// <summary>Access the `bool` property `StringStream.CanSeek`.</summary>
  public bool CanSeek { get; }

  /// <summary>Access the `bool` property `StringStream.CanWrite`.</summary>
  public bool CanWrite { get; }

  /// <summary>Access the `Encoding` property `StringStream.Encoding`.</summary>
  public Encoding Encoding { get; }

  /// <summary>Access the `long` property `StringStream.Length`.</summary>
  public long Length { get; }

  /// <summary>Access the `long` property `StringStream.Position`.</summary>
  public long Position { get; set; }

  /// <summary>Call `new StringStream(text, encoding)`.</summary>
  public StringStream(ReadOnlyMemory<char> text, Encoding encoding);

  /// <summary>Call `new StringStream(text, encoding)`.</summary>
  public StringStream(string text, Encoding encoding);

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

  /// <summary>Call `Write(buffer, offset, count)`.</summary>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Call `Write(buffer)`.</summary>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Call `WriteAsync(buffer, offset, count, cancellationToken)` to obtain a `Task` value.</summary>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Call `WriteAsync(buffer, cancellationToken)` to obtain a `ValueTask` value.</summary>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);
}
