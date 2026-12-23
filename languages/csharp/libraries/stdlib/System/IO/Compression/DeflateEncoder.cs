using System.IO.Compression;

/// <summary>Use `DeflateEncoder` from `System.IO.Compression.DeflateEncoder`.</summary>
public class DeflateEncoder {

  /// <summary>Call `new DeflateEncoder()`.</summary>
  public DeflateEncoder();

  /// <summary>Call `new DeflateEncoder(quality)`.</summary>
  public DeflateEncoder(int quality);

  /// <summary>Call `new DeflateEncoder(quality, windowLog2)`.</summary>
  public DeflateEncoder(int quality, int windowLog2);

  /// <summary>Call `new DeflateEncoder(options)`.</summary>
  public DeflateEncoder(ZLibCompressionOptions options);

  /// <summary>Call `Compress(source, destination, bytesConsumed, bytesWritten, isFinalBlock)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Compress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten, bool isFinalBlock);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Flush(destination, bytesWritten)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Flush(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `DeflateEncoder.GetMaxCompressedLength(inputLength)` to obtain a `long` value.</summary>
  public static long GetMaxCompressedLength(long inputLength);

  /// <summary>Call `Reset()`.</summary>
  public void Reset();

  /// <summary>Call `DeflateEncoder.TryCompress(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `DeflateEncoder.TryCompress(source, destination, bytesWritten, quality)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, int quality);

  /// <summary>Call `DeflateEncoder.TryCompress(source, destination, bytesWritten, quality, windowLog2)` to obtain a `bool` value.</summary>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, int quality, int windowLog2);
}
