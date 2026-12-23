using System.IO.Compression;

/// <summary>Use `ZstandardEncoder` from `System.IO.Compression.ZstandardEncoder`.</summary>
public class ZstandardEncoder {

  /// <summary>Call `new ZstandardEncoder()`.</summary>
  public ZstandardEncoder();

  /// <summary>Call `new ZstandardEncoder(quality)`.</summary>
  public ZstandardEncoder(int quality);

  /// <summary>Call `new ZstandardEncoder(quality, windowLog2)`.</summary>
  public ZstandardEncoder(int quality, int windowLog2);

  /// <summary>Call `new ZstandardEncoder(compressionOptions)`.</summary>
  public ZstandardEncoder(ZstandardCompressionOptions compressionOptions);

  /// <summary>Call `new ZstandardEncoder(dictionary)`.</summary>
  public ZstandardEncoder(ZstandardDictionary dictionary);

  /// <summary>Call `new ZstandardEncoder(dictionary, windowLog2)`.</summary>
  public ZstandardEncoder(ZstandardDictionary dictionary, int windowLog2);

  /// <summary>Call `Compress(source, destination, bytesConsumed, bytesWritten, isFinalBlock)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Compress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten, bool isFinalBlock);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Flush(destination, bytesWritten)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Flush(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `ZstandardEncoder.GetMaxCompressedLength(inputLength)` to obtain a `long` value.</summary>
  public static long GetMaxCompressedLength(long inputLength);

  /// <summary>Call `Reset()`.</summary>
  public void Reset();

  /// <summary>Call `SetPrefix(prefix)`.</summary>
  public void SetPrefix(ReadOnlyMemory<byte> prefix);

  /// <summary>Call `SetSourceLength(length)`.</summary>
  public void SetSourceLength(long length);

  /// <summary>Call `ZstandardEncoder.TryCompress(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `ZstandardEncoder.TryCompress(source, destination, bytesWritten, quality, windowLog2)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, int quality, int windowLog2);

  /// <summary>Call `ZstandardEncoder.TryCompress(source, destination, bytesWritten, dictionary, windowLog2)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, ZstandardDictionary dictionary, int windowLog2);
}
