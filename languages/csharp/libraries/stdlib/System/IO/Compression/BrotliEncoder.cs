using System.IO.Compression;

/// <summary>Provides methods and static methods to encode and decode data in a streamless, non-allocating, and performant manner using the Brotli data format specification.</summary>
public struct BrotliEncoder {

  /// <summary>Initializes a new instance of the `System.IO.Compression.BrotliEncoder` structure using the specified quality and window.</summary>
  /// <param name="quality">A number representing quality of the Brotli compression. 0 is the minimum (no compression), 11 is the maximum.</param>
  /// <param name="window">A number representing the encoder window bits. The minimum value is 10, and the maximum value is 24.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`quality` is not between the minimum value of 0 and the maximum value of 11. -or- `window` is not between the minimum value of 10 and the maximum value of 24.</exception>
  /// <exception cref="T:System.IO.IOException">Failed to create the `System.IO.Compression.BrotliEncoder` instance.</exception>
  public BrotliEncoder(int quality, int window);

  /// <summary>Compresses a read-only byte span into a destination span.</summary>
  /// <param name="source">A read-only span of bytes containing the source data to compress.</param>
  /// <param name="destination">When this method returns, a byte span where the compressed is stored.</param>
  /// <param name="bytesConsumed">When this method returns, the total number of bytes that were read from `source`.</param>
  /// <param name="bytesWritten">When this method returns, the total number of bytes that were written to `destination`.</param>
  /// <param name="isFinalBlock">`true` to finalize the internal stream, which prevents adding more input data when this method returns; `false` to allow the encoder to postpone the production of output until it has processed enough input.</param>
  /// <returns>One of the enumeration values that describes the status with which the span-based operation finished.</returns>
  public OperationStatus Compress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten, bool isFinalBlock);

  /// <summary>Frees and disposes unmanaged resources.</summary>
  public void Dispose();

  /// <summary>Compresses an empty read-only span of bytes into its destination, which ensures that output is produced for all the processed input. An actual flush is performed when the source is depleted and there is enough space in the destination for the remaining data.</summary>
  /// <param name="destination">When this method returns, a span of bytes where the compressed data will be stored.</param>
  /// <param name="bytesWritten">When this method returns, the total number of bytes that were written to `destination`.</param>
  /// <returns>One of the enumeration values that describes the status with which the operation finished.</returns>
  public OperationStatus Flush(Span<byte> destination, out int bytesWritten);

  /// <summary>Gets the maximum expected compressed length for the provided input size.</summary>
  /// <param name="inputSize">The input size to get the maximum expected compressed length from. Must be greater or equal than 0 and less or equal than `System.Int32.MaxValue` - 515.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inputSize` is less than 0, the minimum allowed input size, or greater than `System.Int32.MaxValue` - 515, the maximum allowed input size.</exception>
  /// <returns>A number representing the maximum compressed length for the provided input size.</returns>
  public static int GetMaxCompressedLength(int inputSize);

  /// <summary>Tries to compress a source byte span into a destination span.</summary>
  /// <param name="source">A read-only span of bytes containing the source data to compress.</param>
  /// <param name="destination">When this method returns, a span of bytes where the compressed data is stored.</param>
  /// <param name="bytesWritten">When this method returns, the total number of bytes that were written to `destination`.</param>
  /// <returns>`true` if the compression operation was successful; `false` otherwise.</returns>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Tries to compress a source byte span into a destination byte span, using the provided compression quality leven and encoder window bits.</summary>
  /// <param name="source">A read-only span of bytes containing the source data to compress.</param>
  /// <param name="destination">When this method returns, a span of bytes where the compressed data is stored.</param>
  /// <param name="bytesWritten">When this method returns, the total number of bytes that were written to `destination`.</param>
  /// <param name="quality">A number representing quality of the Brotli compression. 0 is the minimum (no compression), 11 is the maximum.</param>
  /// <param name="window">A number representing the encoder window bits. The minimum value is 10, and the maximum value is 24.</param>
  /// <returns>`true` if the compression operation was successful; `false` otherwise.</returns>
  public static bool TryCompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, int quality, int window);
}
