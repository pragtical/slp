using System.IO.Compression;

/// <summary>Specifies whether to compress data to or decompress data from the underlying stream.</summary>
public enum CompressionMode {

  /// <summary>Decompresses data from the underlying stream.</summary>
  Decompress,

  /// <summary>Compresses data to the underlying stream.</summary>
  Compress,
}
