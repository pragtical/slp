using System.Net;

/// <summary>Provides an HTTP-specific implementation of the `System.Net.WebResponse` class.</summary>
public class HttpWebResponse : WebResponse {

  /// <summary>Gets the character set of the response.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A string that contains the character set of the response.</returns>
  public string CharacterSet { get; }

  /// <summary>Gets the method that is used to encode the body of the response.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A string that describes the method that is used to encode the body of the response.</returns>
  public string ContentEncoding { get; }

  /// <summary>Gets the length of the content returned by the request.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The number of bytes returned by the request. Content length does not include header information.</returns>
  public long ContentLength { get; }

  /// <summary>Gets the content type of the response.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A string that contains the content type of the response.</returns>
  public string ContentType { get; }

  /// <summary>Gets or sets the cookies that are associated with this response.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A `System.Net.CookieCollection` that contains the cookies that are associated with this response.</returns>
  public CookieCollection Cookies { get; set; }

  /// <summary>Gets the headers that are associated with this response from the server.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A `System.Net.WebHeaderCollection` that contains the header information returned with the response.</returns>
  public WebHeaderCollection Headers { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether both client and server were authenticated.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>`true` if mutual authentication occurred; otherwise, `false`.</returns>
  public bool IsMutuallyAuthenticated { get; }

  /// <summary>Gets the last date and time that the contents of the response were modified.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A `System.DateTime` that contains the date and time that the contents of the response were modified.</returns>
  public DateTime LastModified { get; }

  /// <summary>Gets the method that is used to return the response.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A string that contains the HTTP method that is used to return the response.</returns>
  public string Method { get; }

  /// <summary>Gets the version of the HTTP protocol that is used in the response.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A `System.Version` that contains the HTTP protocol version of the response.</returns>
  public Version ProtocolVersion { get; }

  /// <summary>Gets the URI of the Internet resource that responded to the request.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The URI of the Internet resource that responded to the request.</returns>
  public Uri ResponseUri { get; }

  /// <summary>Gets the name of the server that sent the response.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A string that contains the name of the server that sent the response.</returns>
  public string Server { get; }

  /// <summary>Gets the status of the response.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>One of the `System.Net.HttpStatusCode` values.</returns>
  public HttpStatusCode StatusCode { get; }

  /// <summary>Gets the status description returned with the response.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A string that describes the status of the response.</returns>
  public string StatusDescription { get; }

  /// <summary>Gets a value that indicates whether headers are supported.</summary>
  /// <returns>`true` if headers are supported; otherwise, `false`. Always returns `true`.</returns>
  public bool SupportsHeaders { get; }

  /// <summary>Initializes a new instance of the `System.Net.HttpWebResponse` class.</summary>
  public HttpWebResponse();

  /// <summary>Closes the response stream.</summary>
  /// <exception cref="T:System.ObjectDisposedException">.NET Core only: This `System.Net.HttpWebResponse` object has been disposed.</exception>
  public void Close();

  /// <summary>Gets the contents of a header that was returned with the response.</summary>
  /// <param name="headerName">The header value to return.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The contents of the specified header.</returns>
  public string GetResponseHeader(string headerName);

  /// <summary>Gets the stream that is used to read the body of the response from the server.</summary>
  /// <exception cref="T:System.Net.ProtocolViolationException">There is no response stream.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>A `System.IO.Stream` containing the body of the response.</returns>
  public Stream GetResponseStream();
}
