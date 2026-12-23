using System.Net.Http;

/// <summary>Provides HTTP content based on a `System.ReadOnlyMemory`.</summary>
public class ReadOnlyMemoryContent : HttpContent {

  /// <summary>Initializes a new instance of the `System.Net.Http.ReadOnlyMemoryContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.ReadOnlyMemoryContent`.</param>
  public ReadOnlyMemoryContent(ReadOnlyMemory<byte> content);
}
