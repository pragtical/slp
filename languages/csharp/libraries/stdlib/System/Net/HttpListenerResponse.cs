using System.Net;

/// <summary>Represents a response to a request being handled by an `System.Net.HttpListener` object.</summary>
public class HttpListenerResponse {

  /// <summary>Gets or sets the `System.Text.Encoding` for this response's `System.Net.HttpListenerResponse.OutputStream`.</summary>
  /// <returns>An `System.Text.Encoding` object suitable for use with the data in the `System.Net.HttpListenerResponse.OutputStream` property, or `null` if no encoding is specified.</returns>
  public Encoding ContentEncoding { get; set; }

  /// <summary>Gets or sets the number of bytes in the body data included in the response.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than zero.</exception>
  /// <exception cref="T:System.InvalidOperationException">The response is already being sent.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <returns>The value of the response's `Content-Length` header.</returns>
  public long ContentLength64 { get; set; }

  /// <summary>Gets or sets the MIME type of the content returned.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation is an empty string ("").</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <returns>A `System.String` instance that contains the text of the response's `Content-Type` header.</returns>
  public string ContentType { get; set; }

  /// <summary>Gets or sets the collection of cookies returned with the response.</summary>
  /// <returns>A `System.Net.CookieCollection` that contains cookies to accompany the response. The collection is empty if no cookies have been added to the response.</returns>
  public CookieCollection Cookies { get; set; }

  /// <summary>Gets or sets the collection of header name/value pairs returned by the server.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.WebHeaderCollection` instance specified for a set operation is not valid for a response.</exception>
  /// <returns>A `System.Net.WebHeaderCollection` instance that contains all the explicitly set HTTP headers to be included in the response.</returns>
  public WebHeaderCollection Headers { get; set; }

  /// <summary>Gets or sets a value indicating whether the server requests a persistent connection.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <returns>`true` if the server requests a persistent connection; otherwise, `false`. The default is `true`.</returns>
  public bool KeepAlive { get; set; }

  /// <summary>Gets a `System.IO.Stream` object to which a response can be written.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <returns>A `System.IO.Stream` object to which a response can be written.</returns>
  public Stream OutputStream { get; }

  /// <summary>Gets or sets the HTTP version used for the response.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation does not have its `System.Version.Major` property set to 1 or does not have its `System.Version.Minor` property set to either 0 or 1.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <returns>A `System.Version` object indicating the version of HTTP used when responding to the client. Note that this property is now obsolete.</returns>
  public Version ProtocolVersion { get; set; }

  /// <summary>Gets or sets the value of the HTTP `Location` header in this response.</summary>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation is an empty string ("").</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <returns>A `System.String` that contains the absolute URL to be sent to the client in the `Location` header.</returns>
  public string RedirectLocation { get; set; }

  /// <summary>Gets or sets whether the response uses chunked transfer encoding.</summary>
  /// <returns>`true` if the response is set to use chunked transfer encoding; otherwise, `false`. The default is `false`.</returns>
  public bool SendChunked { get; set; }

  /// <summary>Gets or sets the HTTP status code to be returned to the client.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <exception cref="T:System.Net.ProtocolViolationException">The value specified for a set operation is not valid. Valid values are between 100 and 999 inclusive.</exception>
  /// <returns>An `System.Int32` value that specifies the HTTP status code for the requested resource. The default is `System.Net.HttpStatusCode.OK`, indicating that the server successfully processed the client's request and included the requested resource in the response body.</returns>
  public int StatusCode { get; set; }

  /// <summary>Gets or sets a text description of the HTTP status code returned to the client.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation contains non-printable characters.</exception>
  /// <returns>The text description of the HTTP status code returned to the client. The default is the RFC 2616 description for the `System.Net.HttpListenerResponse.StatusCode` property value, or an empty string ("") if an RFC 2616 description does not exist.</returns>
  public string StatusDescription { get; set; }

  /// <summary>Closes the connection to the client without sending a response.</summary>
  public void Abort();

  /// <summary>Adds the specified header and value to the HTTP headers for this response.</summary>
  /// <param name="name">The name of the HTTP header to set.</param>
  /// <param name="value">The value for the `name` header.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null` or an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentException">You are not allowed to specify a value for the specified header. -or- `name` or `value` contains invalid characters.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of `value` is greater than 65,535 characters.</exception>
  public void AddHeader(string name, string value);

  /// <summary>Adds the specified `System.Net.Cookie` to the collection of cookies for this response.</summary>
  /// <param name="cookie">The `System.Net.Cookie` to add to the collection to be sent with this response.</param>
  /// <exception cref="T:System.ArgumentNullException">`cookie` is `null`.</exception>
  public void AppendCookie(Cookie cookie);

  /// <summary>Appends a value to the specified HTTP header to be sent with this response.</summary>
  /// <param name="name">The name of the HTTP header to append `value` to.</param>
  /// <param name="value">The value to append to the `name` header.</param>
  /// <exception cref="T:System.ArgumentException">`name` is `null` or an empty string (""). -or- You are not allowed to specify a value for the specified header. -or- `name` or `value` contains invalid characters.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of `value` is greater than 65,535 characters.</exception>
  public void AppendHeader(string name, string value);

  /// <summary>Sends the response to the client and releases the resources held by this `System.Net.HttpListenerResponse` instance.</summary>
  public void Close();

  /// <summary>Returns the specified byte array to the client and releases the resources held by this `System.Net.HttpListenerResponse` instance.</summary>
  /// <param name="responseEntity">A `System.Byte` array that contains the response to send to the client.</param>
  /// <param name="willBlock">`true` to block execution while flushing the stream to the client; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`responseEntity` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  public void Close(byte[] responseEntity, bool willBlock);

  /// <summary>Copies properties from the specified `System.Net.HttpListenerResponse` to this response.</summary>
  /// <param name="templateResponse">The `System.Net.HttpListenerResponse` instance to copy.</param>
  public void CopyFrom(HttpListenerResponse templateResponse);

  /// <summary>Configures the response to redirect the client to the specified URL.</summary>
  /// <param name="url">The URL that the client should use to locate the requested resource.</param>
  public void Redirect(string url);

  /// <summary>Adds or updates a `System.Net.Cookie` in the collection of cookies sent with this response.</summary>
  /// <param name="cookie">A `System.Net.Cookie` for this response.</param>
  /// <exception cref="T:System.ArgumentNullException">`cookie` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The cookie already exists in the collection and could not be replaced.</exception>
  public void SetCookie(Cookie cookie);
}
