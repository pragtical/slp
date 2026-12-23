using System.IO.Compression;

/// <summary>Defines the compression algorithms that can be used for `System.IO.Compression.DeflateStream`, `System.IO.Compression.GZipStream`, and `System.IO.Compression.ZLibStream`.</summary>
public enum ZLibCompressionStrategy {

  /// <summary>Used for normal data.</summary>
  Default,

  /// <summary>Used for data produced by a filter (or predictor). The effect of Filtered is to force more Huffman coding and less string matching; it's an intermediate between Default and HuffmanOnly.</summary>
  Filtered,

  /// <summary>Used to force Huffman encoding only (no string match).</summary>
  HuffmanOnly,

  /// <summary>Used to limit match distances to one (run-length encoding). Gives better compression for PNG image data.</summary>
  RunLengthEncoding,

  /// <summary>Prevents the use of dynamic Huffman codes, allowing for a simpler decoder for special applications.</summary>
  Fixed,
}
