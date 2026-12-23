using System.IO.Compression;

/// <summary>Specifies values that indicate whether a compression operation emphasizes speed or compression size.</summary>
public enum CompressionLevel {

  /// <summary>The compression operation should optimally balance compression speed and output size.</summary>
  Optimal,

  /// <summary>The compression operation should complete as quickly as possible, even if the resulting file is not optimally compressed.</summary>
  Fastest,

  /// <summary>No compression should be performed on the file.</summary>
  NoCompression,

  /// <summary>The compression operation should create output as small as possible, even if the operation takes a longer time to complete.</summary>
  SmallestSize,
}
