using System.Net.Http;

/// <summary>Provides a collection of `System.Net.Http.HttpContent` objects that get serialized using the multipart/* content type specification.</summary>
public class MultipartContent : HttpContent {

  /// <summary>Gets or sets a callback that decode response header values.</summary>
  /// <returns>The header encoding selector callback to decode the value for the specified response header name, or `null` to indicate the default behavior.</returns>
  public HeaderEncodingSelector<HttpContent> HeaderEncodingSelector { get; set; }

  /// <summary>Creates a new instance of the `System.Net.Http.MultipartContent` class.</summary>
  public MultipartContent();

  /// <summary>Creates a new instance of the `System.Net.Http.MultipartContent` class.</summary>
  /// <param name="subtype">The subtype of the multipart content.</param>
  /// <exception cref="T:System.ArgumentException">The `subtype` was `null` or contains only white space characters.</exception>
  public MultipartContent(string subtype);

  /// <summary>Creates a new instance of the `System.Net.Http.MultipartContent` class.</summary>
  /// <param name="subtype">The subtype of the multipart content.</param>
  /// <param name="boundary">The boundary string for the multipart content.</param>
  /// <exception cref="T:System.ArgumentException">The `subtype` was `null` or an empty string. The `boundary` was `null` or contains only white space characters. -or- The `boundary` ends with a space character.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the `boundary` was greater than 70.</exception>
  public MultipartContent(string subtype, string boundary);

  /// <summary>Add multipart HTTP content to a collection of `System.Net.Http.HttpContent` objects that get serialized using the multipart/* content type specification.</summary>
  /// <param name="content">The HTTP content to add to the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">The `content` was `null`.</exception>
  public void Add(HttpContent content);

  /// <summary>Returns an enumerator that iterates through the collection of `System.Net.Http.HttpContent` objects that get serialized using the multipart/* content type specification.</summary>
  /// <returns>An object that can be used to iterate through the collection.</returns>
  public IEnumerator<HttpContent> GetEnumerator();
}
