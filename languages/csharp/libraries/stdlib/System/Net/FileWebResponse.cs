using System.Net;

/// <summary>Provides a file system implementation of the `System.Net.WebResponse` class.</summary>
public class FileWebResponse : WebResponse {

  /// <summary>Gets the length of the content in the file system resource.</summary>
  /// <returns>The number of bytes returned from the file system resource.</returns>
  public long ContentLength { get; }

  /// <summary>Gets the content type of the file system resource.</summary>
  /// <returns>The value "binary/octet-stream".</returns>
  public string ContentType { get; }

  /// <summary>Gets a collection of header name/value pairs associated with the response.</summary>
  /// <returns>A `System.Net.WebHeaderCollection` that contains the header name/value pairs associated with the response.</returns>
  public WebHeaderCollection Headers { get; }

  /// <summary>Gets the URI of the file system resource that provided the response.</summary>
  /// <returns>A `System.Uri` that contains the URI of the file system resource that provided the response.</returns>
  public Uri ResponseUri { get; }

  /// <summary>Gets a value that indicates whether the `System.Net.FileWebResponse.Headers` property is supported by the `System.Net.FileWebResponse` instance.</summary>
  /// <returns>`true` if the `System.Net.FileWebResponse.Headers` property is supported by the `System.Net.FileWebResponse` instance; otherwise, `false`.</returns>
  public bool SupportsHeaders { get; }

  /// <summary>Closes the response stream.</summary>
  public void Close();

  /// <summary>Returns the data stream from the file system resource.</summary>
  /// <returns>A `System.IO.Stream` for reading data from the file system resource.</returns>
  public Stream GetResponseStream();
}
