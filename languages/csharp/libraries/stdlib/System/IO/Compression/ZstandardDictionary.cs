using System.IO.Compression;

/// <summary>Use `ZstandardDictionary` from `System.IO.Compression.ZstandardDictionary`.</summary>
public class ZstandardDictionary {

  /// <summary>Access the `ReadOnlyMemory&lt;byte&gt;` property `ZstandardDictionary.Data`.</summary>
  public ReadOnlyMemory<byte> Data { get; }

  /// <summary>Call `ZstandardDictionary.Create(buffer)` to obtain a `ZstandardDictionary` value.</summary>
  public static ZstandardDictionary Create(ReadOnlySpan<byte> buffer);

  /// <summary>Call `ZstandardDictionary.Create(buffer, quality)` to obtain a `ZstandardDictionary` value.</summary>
  public static ZstandardDictionary Create(ReadOnlySpan<byte> buffer, int quality);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `ZstandardDictionary.Train(samples, sampleLengths, maxDictionarySize)` to obtain a `byte[]` value.</summary>
  public static byte[] Train(ReadOnlySpan<byte> samples, ReadOnlySpan<int> sampleLengths, int maxDictionarySize);
}
