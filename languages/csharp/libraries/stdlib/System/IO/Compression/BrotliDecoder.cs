using System.IO.Compression;

/// <summary>Provides non-allocating, performant Brotli decompression methods. The methods decompress in a single pass without using a `System.IO.Compression.BrotliStream` instance.</summary>
public struct BrotliDecoder {

  /// <summary>Decompresses data that was compressed using the Brotli algorithm.</summary>
  /// <param name="source">A buffer containing the compressed data.</param>
  /// <param name="destination">When this method returns, a byte span containing the decompressed data.</param>
  /// <param name="bytesConsumed">The total number of bytes that were read from `source`.</param>
  /// <param name="bytesWritten">The total number of bytes that were written in the `destination`.</param>
  /// <returns>One of the enumeration values that indicates the status of the decompression operation.</returns>
  public OperationStatus Decompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten);

  /// <summary>Releases all resources used by the current Brotli decoder instance.</summary>
  public void Dispose();

  /// <summary>Attempts to decompress data that was compressed with the Brotli algorithm.</summary>
  /// <param name="source">A buffer containing the compressed data.</param>
  /// <param name="destination">When this method returns, a byte span containing the decompressed data.</param>
  /// <param name="bytesWritten">The total number of bytes that were written in the `destination`.</param>
  /// <returns>`true` on success; `false` otherwise.</returns>
  public static bool TryDecompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);
}
