using System.IO.Compression;

/// <summary>Use `DeflateDecoder` from `System.IO.Compression.DeflateDecoder`.</summary>
public class DeflateDecoder {

  /// <summary>Call `new DeflateDecoder()`.</summary>
  public DeflateDecoder();

  /// <summary>Call `Decompress(source, destination, bytesConsumed, bytesWritten)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Decompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Reset()`.</summary>
  public void Reset();

  /// <summary>Call `DeflateDecoder.TryDecompress(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryDecompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);
}
