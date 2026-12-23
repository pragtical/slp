using System.Net.Http;

/// <summary>Represents a HTTP response message including the status code and data.</summary>
public class HttpResponseMessage {

  /// <summary>Gets or sets the content of a HTTP response message.</summary>
  /// <returns>The content of the HTTP response message.</returns>
  public HttpContent Content { get; set; }

  /// <summary>Gets the collection of HTTP response headers.</summary>
  /// <returns>The collection of HTTP response headers.</returns>
  public HttpResponseHeaders Headers { get; }

  /// <summary>Gets a value that indicates if the HTTP response was successful.</summary>
  /// <returns>`true` if `System.Net.Http.HttpResponseMessage.StatusCode` was in the range 200-299; otherwise, `false`.</returns>
  public bool IsSuccessStatusCode { get; }

  /// <summary>Gets or sets the reason phrase, which typically is sent by servers together with the status code.</summary>
  /// <returns>The reason phrase sent by the server.</returns>
  public string ReasonPhrase { get; set; }

  /// <summary>Gets or sets the request message that led to this response message.</summary>
  /// <returns>The request message that led to this response message.</returns>
  public HttpRequestMessage RequestMessage { get; set; }

  /// <summary>Gets or sets the status code of the HTTP response.</summary>
  /// <returns>The status code of the HTTP response.</returns>
  public HttpStatusCode StatusCode { get; set; }

  /// <summary>Gets the collection of trailing headers included in an HTTP response.</summary>
  /// <exception cref="T:System.Net.Http.HttpRequestException">PROTOCOL_ERROR: The HTTP/2 response contains pseudo-headers in the Trailing Headers Frame.</exception>
  /// <returns>The collection of trailing headers in the HTTP response.</returns>
  public HttpResponseHeaders TrailingHeaders { get; }

  /// <summary>Gets or sets the HTTP message version.</summary>
  /// <returns>The HTTP message version. The default is 1.1.</returns>
  public Version Version { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpResponseMessage` class.</summary>
  public HttpResponseMessage();

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpResponseMessage` class with a specific `System.Net.Http.HttpResponseMessage.StatusCode`.</summary>
  /// <param name="statusCode">The status code of the HTTP response.</param>
  public HttpResponseMessage(HttpStatusCode statusCode);

  /// <summary>Releases the unmanaged resources and disposes of unmanaged resources used by the `System.Net.Http.HttpResponseMessage`.</summary>
  public void Dispose();

  /// <summary>Throws an exception if the `System.Net.Http.HttpResponseMessage.IsSuccessStatusCode` property for the HTTP response is `false`.</summary>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The HTTP response is unsuccessful.</exception>
  /// <returns>The HTTP response message if the call is successful.</returns>
  public HttpResponseMessage EnsureSuccessStatusCode();

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string representation of the current object.</returns>
  public string ToString();
}
