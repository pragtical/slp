using System.IO.Compression;

/// <summary>Use `GZipEncoder` from `System.IO.Compression.GZipEncoder`.</summary>
public class GZipEncoder {

  /// <summary>Call `new GZipEncoder()`.</summary>
  public GZipEncoder();

  /// <summary>Call `new GZipEncoder(quality)`.</summary>
  public GZipEncoder(int quality);

  /// <summary>Call `new GZipEncoder(quality, windowLog2)`.</summary>
  public GZipEncoder(int quality, int windowLog2);

  /// <summary>Call `new GZipEncoder(options)`.</summary>
  public GZipEncoder(ZLibCompressionOptions options);

  /// <summary>Call `Compress(source, destination, bytesConsumed, bytesWritten, isFinalBlock)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Compress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten, bool isFinalBlock);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Flush(destination, bytesWritten)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Flush(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `GZipEncoder.GetMaxCompressedLength(inputLength)` to obtain a `long` value.</summary>
  public static long GetMaxCompressedLength(long inputLength);

  /// <summary>Call `Reset()`.</summary>
  public void Reset();

  /// <summary>Call `GZipEncoder.TryCompress(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `GZipEncoder.TryCompress(source, destination, bytesWritten, quality)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, int quality);

  /// <summary>Call `GZipEncoder.TryCompress(source, destination, bytesWritten, quality, windowLog2)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, int quality, int windowLog2);
}
