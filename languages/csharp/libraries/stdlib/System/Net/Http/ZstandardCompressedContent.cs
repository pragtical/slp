using System.Net.Http;

/// <summary>Use `ZstandardCompressedContent` from `System.Net.Http.ZstandardCompressedContent`.</summary>
public class ZstandardCompressedContent : HttpContent {

  /// <summary>Call `new ZstandardCompressedContent(content, compressionLevel)`.</summary>
  public ZstandardCompressedContent(HttpContent content, CompressionLevel compressionLevel = 0);

  /// <summary>Call `new ZstandardCompressedContent(content, compressionOptions)`.</summary>
  public ZstandardCompressedContent(HttpContent content, ZstandardCompressionOptions compressionOptions);
}
