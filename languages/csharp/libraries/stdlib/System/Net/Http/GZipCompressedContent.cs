using System.Net.Http;

/// <summary>Use `GZipCompressedContent` from `System.Net.Http.GZipCompressedContent`.</summary>
public class GZipCompressedContent : HttpContent {

  /// <summary>Call `new GZipCompressedContent(content, compressionLevel)`.</summary>
  public GZipCompressedContent(HttpContent content, CompressionLevel compressionLevel = 0);

  /// <summary>Call `new GZipCompressedContent(content, compressionOptions)`.</summary>
  public GZipCompressedContent(HttpContent content, ZLibCompressionOptions compressionOptions);
}
