using System.IO.Compression;

/// <summary>Use `ZipCompressionMethod` from `System.IO.Compression.ZipCompressionMethod`.</summary>
public enum ZipCompressionMethod {

  /// <summary>Read `ZipCompressionMethod.Stored` as a `ZipCompressionMethod` value.</summary>
  Stored,

  /// <summary>Read `ZipCompressionMethod.Deflate` as a `ZipCompressionMethod` value.</summary>
  Deflate,

  /// <summary>Read `ZipCompressionMethod.Deflate64` as a `ZipCompressionMethod` value.</summary>
  Deflate64,
}
