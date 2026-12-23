using System.Net.Http;

/// <summary>Provides HTTP content based on a byte array.</summary>
public class ByteArrayContent : HttpContent {

  /// <summary>Initializes a new instance of the `System.Net.Http.ByteArrayContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.ByteArrayContent`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `content` parameter is `null`.</exception>
  public ByteArrayContent(byte[] content);

  /// <summary>Initializes a new instance of the `System.Net.Http.ByteArrayContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.ByteArrayContent`.</param>
  /// <param name="offset">The offset, in bytes, in the `content` parameter used to initialize the `System.Net.Http.ByteArrayContent`.</param>
  /// <param name="count">The number of bytes in the `content` starting from the `offset` parameter used to initialize the `System.Net.Http.ByteArrayContent`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `content` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `offset` parameter is less than zero. -or- The `offset` parameter is greater than the length of content specified by the `content` parameter. -or- The `count` parameter is less than zero. -or- The `count` parameter is greater than the length of content specified by the `content` parameter - minus the `offset` parameter.</exception>
  public ByteArrayContent(byte[] content, int offset, int count);
}
