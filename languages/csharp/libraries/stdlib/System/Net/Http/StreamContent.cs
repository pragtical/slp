using System.Net.Http;

/// <summary>Provides HTTP content based on a stream.</summary>
public class StreamContent : HttpContent {

  /// <summary>Creates a new instance of the `System.Net.Http.StreamContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.StreamContent`.</param>
  public StreamContent(Stream content);

  /// <summary>Creates a new instance of the `System.Net.Http.StreamContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.StreamContent`.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer for the `System.Net.Http.StreamContent`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `content` was `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `bufferSize` was less than or equal to zero.</exception>
  public StreamContent(Stream content, int bufferSize);
}
