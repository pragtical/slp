using System.Net.Http;

/// <summary>Provides HTTP content based on a string.</summary>
public class StringContent : ByteArrayContent {

  /// <summary>Creates a new instance of the `System.Net.Http.StringContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.StringContent`.</param>
  public StringContent(string content);

  /// <summary>Creates a new instance of the `System.Net.Http.StringContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.StringContent`.</param>
  /// <param name="mediaType">The media type to use for the content.</param>
  public StringContent(string content, MediaTypeHeaderValue mediaType);

  /// <summary>Creates a new instance of the `System.Net.Http.StringContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.StringContent`.</param>
  /// <param name="encoding">The encoding to use for the content.</param>
  public StringContent(string content, Encoding encoding);

  /// <summary>Creates a new instance of the `System.Net.Http.StringContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.StringContent`.</param>
  /// <param name="encoding">The encoding to use for the content.</param>
  /// <param name="mediaType">The media type to use for the content.</param>
  public StringContent(string content, Encoding encoding, MediaTypeHeaderValue mediaType);

  /// <summary>Creates a new instance of the `System.Net.Http.StringContent` class.</summary>
  /// <param name="content">The content used to initialize the `System.Net.Http.StringContent`.</param>
  /// <param name="encoding">The encoding to use for the content.</param>
  /// <param name="mediaType">The media type to use for the content.</param>
  public StringContent(string content, Encoding encoding, string mediaType);
}
