using System.Net;

/// <summary>Represents the file compression and decompression encoding format to be used to compress the data received in response to an `System.Net.HttpWebRequest`.</summary>
public enum DecompressionMethods {

  /// <summary>Use all compression-decompression algorithms.</summary>
  All,

  /// <summary>Do not use compression.</summary>
  None,

  /// <summary>Use the gZip compression-decompression algorithm.</summary>
  GZip,

  /// <summary>Use the deflate compression-decompression algorithm.</summary>
  Deflate,

  /// <summary>Use the Brotli compression-decompression algorithm.</summary>
  Brotli,

  /// <summary>Read `DecompressionMethods.Zstandard` as a `DecompressionMethods` value.</summary>
  Zstandard,
}
