using System.IO.Compression;

/// <summary>Provides compression options to be used with `System.IO.Compression.BrotliStream`.</summary>
public class BrotliCompressionOptions {

  /// <summary>Gets or sets the compression quality for a Brotli compression stream.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value is less than 0 or greater than 11.</exception>
  /// <returns>The compression quality for a Brotli compression stream. The default value is 4.</returns>
  public int Quality { get; set; }

  /// <summary>Access the `int` property `BrotliCompressionOptions.WindowLog2`.</summary>
  public int WindowLog2 { get; set; }

  /// <summary>Initializes a `System.IO.Compression.BrotliCompressionOptions` instance with default values.</summary>
  public BrotliCompressionOptions();
}
