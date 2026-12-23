using System.IO.Compression;

/// <summary>Use `GZipDecoder` from `System.IO.Compression.GZipDecoder`.</summary>
public class GZipDecoder {

  /// <summary>Call `new GZipDecoder()`.</summary>
  public GZipDecoder();

  /// <summary>Call `Decompress(source, destination, bytesConsumed, bytesWritten)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Decompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Reset()`.</summary>
  public void Reset();

  /// <summary>Call `GZipDecoder.TryDecompress(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryDecompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);
}
