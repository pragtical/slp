using System.Net.Http;

/// <summary>Use `BrotliCompressedContent` from `System.Net.Http.BrotliCompressedContent`.</summary>
public class BrotliCompressedContent : HttpContent {

  /// <summary>Call `new BrotliCompressedContent(content, compressionOptions)`.</summary>
  public BrotliCompressedContent(HttpContent content, BrotliCompressionOptions compressionOptions);

  /// <summary>Call `new BrotliCompressedContent(content, compressionLevel)`.</summary>
  public BrotliCompressedContent(HttpContent content, CompressionLevel compressionLevel = 0);
}
