using System.IO.Compression;

/// <summary>Use `ZstandardDecoder` from `System.IO.Compression.ZstandardDecoder`.</summary>
public class ZstandardDecoder {

  /// <summary>Call `new ZstandardDecoder()`.</summary>
  public ZstandardDecoder();

  /// <summary>Call `new ZstandardDecoder(maxWindowLog2)`.</summary>
  public ZstandardDecoder(int maxWindowLog2);

  /// <summary>Call `new ZstandardDecoder(decompressionOptions)`.</summary>
  public ZstandardDecoder(ZstandardDecompressionOptions decompressionOptions);

  /// <summary>Call `new ZstandardDecoder(dictionary)`.</summary>
  public ZstandardDecoder(ZstandardDictionary dictionary);

  /// <summary>Call `new ZstandardDecoder(dictionary, maxWindowLog2)`.</summary>
  public ZstandardDecoder(ZstandardDictionary dictionary, int maxWindowLog2);

  /// <summary>Call `Decompress(source, destination, bytesConsumed, bytesWritten)` to obtain a `OperationStatus` value.</summary>
  public OperationStatus Decompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesConsumed, out int bytesWritten);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Reset()`.</summary>
  public void Reset();

  /// <summary>Call `SetPrefix(prefix)`.</summary>
  public void SetPrefix(ReadOnlyMemory<byte> prefix);

  /// <summary>Call `ZstandardDecoder.TryDecompress(source, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public static bool TryDecompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `ZstandardDecoder.TryDecompress(source, destination, bytesWritten, dictionary)` to obtain a `bool` value.</summary>
  public static bool TryDecompress(ReadOnlySpan<byte> source, Span<byte> destination, out int bytesWritten, ZstandardDictionary dictionary);

  /// <summary>Call `ZstandardDecoder.TryGetMaxDecompressedLength(data, length)` to obtain a `bool` value.</summary>
  public static bool TryGetMaxDecompressedLength(ReadOnlySpan<byte> data, out long length);
}
