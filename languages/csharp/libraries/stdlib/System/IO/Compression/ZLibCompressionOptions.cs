using System.IO.Compression;

/// <summary>Provides compression options to be used with `System.IO.Compression.ZLibStream`, `System.IO.Compression.DeflateStream`, and `System.IO.Compression.GZipStream`.</summary>
public class ZLibCompressionOptions {

  /// <summary>Access the `int` property `ZLibCompressionOptions.DefaultWindowLog2`.</summary>
  public static int DefaultWindowLog2 { get; }

  /// <summary>Access the `int` property `ZLibCompressionOptions.MaxWindowLog2`.</summary>
  public static int MaxWindowLog2 { get; }

  /// <summary>Access the `int` property `ZLibCompressionOptions.MinWindowLog2`.</summary>
  public static int MinWindowLog2 { get; }

  /// <summary>Gets or sets the compression level for a compression stream.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value is less than -1 or greater than 9.</exception>
  /// <returns>The compression level for a compression stream. The default value is -1.</returns>
  public int CompressionLevel { get; set; }

  /// <summary>Gets or sets the compression algorithm for a compression stream.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value is not a valid `System.IO.Compression.ZLibCompressionStrategy` value.</exception>
  public ZLibCompressionStrategy CompressionStrategy { get; set; }

  /// <summary>Access the `int` property `ZLibCompressionOptions.WindowLog2`.</summary>
  public int WindowLog2 { get; set; }

  /// <summary>Initializes a `System.IO.Compression.ZLibCompressionOptions` instance with default values.</summary>
  public ZLibCompressionOptions();
}
