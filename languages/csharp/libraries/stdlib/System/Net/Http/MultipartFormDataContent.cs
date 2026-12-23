using System.Net.Http;

/// <summary>Provides a container for content encoded using multipart/form-data MIME type.</summary>
public class MultipartFormDataContent : MultipartContent {

  /// <summary>Creates a new instance of the `System.Net.Http.MultipartFormDataContent` class.</summary>
  public MultipartFormDataContent();

  /// <summary>Creates a new instance of the `System.Net.Http.MultipartFormDataContent` class.</summary>
  /// <param name="boundary">The boundary string for the multipart form data content.</param>
  /// <exception cref="T:System.ArgumentException">The `boundary` was `null` or contains only white space characters. -or- The `boundary` ends with a space character.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of the `boundary` was greater than 70.</exception>
  public MultipartFormDataContent(string boundary);

  /// <summary>Add HTTP content to a collection of `System.Net.Http.HttpContent` objects that get serialized to multipart/form-data MIME type.</summary>
  /// <param name="content">The HTTP content to add to the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">The `content` was `null`.</exception>
  public void Add(HttpContent content);

  /// <summary>Add HTTP content to a collection of `System.Net.Http.HttpContent` objects that get serialized to multipart/form-data MIME type.</summary>
  /// <param name="content">The HTTP content to add to the collection.</param>
  /// <param name="name">The name for the HTTP content to add.</param>
  /// <exception cref="T:System.ArgumentException">The `name` was `null` or contains only white space characters.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `content` was `null`.</exception>
  public void Add(HttpContent content, string name);

  /// <summary>Add HTTP content to a collection of `System.Net.Http.HttpContent` objects that get serialized to multipart/form-data MIME type.</summary>
  /// <param name="content">The HTTP content to add to the collection.</param>
  /// <param name="name">The name for the HTTP content to add.</param>
  /// <param name="fileName">The file name for the HTTP content to add to the collection.</param>
  /// <exception cref="T:System.ArgumentException">The `name` was `null` or contains only white space characters. -or- The `fileName` was `null` or contains only white space characters.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `content` was `null`.</exception>
  public void Add(HttpContent content, string name, string fileName);
}
