using System.IO.Compression;

/// <summary>Use `ZLibEncoder` from `System.IO.Compression.ZLibEncoder`.</summary>
public class ZLibEncoder {

  /// <summary>Call `new ZLibEncoder()`.</summary>
  public ZLibEncoder();

  /// <summary>Call `new ZLibEncoder(quality)`.</summary>
  public ZLibEncoder(int quality);

  /// <summary>Call `new ZLibEncoder(quality, windowLog2)`.</summary>
  public ZLibEncoder(int quality, int windowLog2);

  /// <summary>Call `new ZLibEncoder(options)`.</summary>
  public ZLibEncoder(ZLibCompressionOptions options);

  /// <summary>Call `Compress(source, destination, bytesConsumed, bytesWritten, isFinalBlock)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Compress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten, bool isFinalBlock);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Flush(destination, bytesWritten)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Flush(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `ZLibEncoder.GetMaxCompressedLength(inputLength)` to obtain a `long` value.</summary>
  public static long GetMaxCompressedLength(long inputLength);

  /// <summary>Call `Reset()`.</summary>
  public void Reset();

  /// <summary>Call `ZLibEncoder.TryCompress(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `ZLibEncoder.TryCompress(source, destination, bytesWritten, quality)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, int quality);

  /// <summary>Call `ZLibEncoder.TryCompress(source, destination, bytesWritten, quality, windowLog2)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, int quality, int windowLog2);
}
