using System.Net;

/// <summary>Provides a response from a Uniform Resource Identifier (URI). This is an `abstract` class.</summary>
public class WebResponse : MarshalByRefObject {

  /// <summary>When overridden in a descendant class, gets or sets the content length of data being received.</summary>
  /// <exception cref="T:System.NotSupportedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>The number of bytes returned from the Internet resource.</returns>
  public long ContentLength { get; set; }

  /// <summary>When overridden in a derived class, gets or sets the content type of the data being received.</summary>
  /// <exception cref="T:System.NotSupportedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>A string that contains the content type of the response.</returns>
  public string ContentType { get; set; }

  /// <summary>When overridden in a derived class, gets a collection of header name-value pairs associated with this request.</summary>
  /// <exception cref="T:System.NotSupportedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>An instance of the `System.Net.WebHeaderCollection` class that contains header values associated with this response.</returns>
  public WebHeaderCollection Headers { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether this response was obtained from the cache.</summary>
  /// <returns>`true` if the response was taken from the cache; otherwise, `false`.</returns>
  public bool IsFromCache { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether mutual authentication occurred.</summary>
  /// <returns>`true` if both client and server were authenticated; otherwise, `false`.</returns>
  public bool IsMutuallyAuthenticated { get; }

  /// <summary>When overridden in a derived class, gets the URI of the Internet resource that actually responded to the request.</summary>
  /// <exception cref="T:System.NotSupportedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>An instance of the `System.Uri` class that contains the URI of the Internet resource that actually responded to the request.</returns>
  public Uri ResponseUri { get; }

  /// <summary>Gets a value that indicates if headers are supported.</summary>
  /// <returns>Returns `System.Boolean`. `true` if headers are supported; otherwise, `false`.</returns>
  public bool SupportsHeaders { get; }

  /// <summary>When overridden by a descendant class, closes the response stream.</summary>
  /// <exception cref="T:System.NotSupportedException">Any attempt is made to access the method, when the method is not overridden in a descendant class.</exception>
  public void Close();

  /// <summary>Releases the unmanaged resources used by the `System.Net.WebResponse` object.</summary>
  public void Dispose();

  /// <summary>When overridden in a descendant class, returns the data stream from the Internet resource.</summary>
  /// <exception cref="T:System.NotSupportedException">Any attempt is made to access the method, when the method is not overridden in a descendant class.</exception>
  /// <returns>An instance of the `System.IO.Stream` class for reading data from the Internet resource.</returns>
  public Stream GetResponseStream();
}
