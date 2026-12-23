using System.Net.Http;

/// <summary>Represents a HTTP request message.</summary>
public class HttpRequestMessage {

  /// <summary>Access the `Nullable&lt;long&gt;` property `HttpRequestMessage.ConnectionId`.</summary>
  public Nullable<long> ConnectionId { get; set; }

  /// <summary>Gets or sets the contents of the HTTP message.</summary>
  /// <returns>The content of a message.</returns>
  public HttpContent Content { get; set; }

  /// <summary>Gets the collection of HTTP request headers.</summary>
  /// <returns>The collection of HTTP request headers.</returns>
  public HttpRequestHeaders Headers { get; }

  /// <summary>Gets or sets the HTTP method used by the HTTP request message.</summary>
  /// <returns>The HTTP method used by the request message. The default is the GET method.</returns>
  public HttpMethod Method { get; set; }

  /// <summary>Gets the collection of options to configure the HTTP request.</summary>
  public HttpRequestOptions Options { get; }

  /// <summary>Gets a set of properties for the HTTP request.</summary>
  /// <returns>Returns `System.Collections.Generic.IDictionary`.</returns>
  public IDictionary<string,object> Properties { get; }

  /// <summary>Gets or sets the `System.Uri` used for the HTTP request.</summary>
  /// <returns>The `System.Uri` used for the HTTP request.</returns>
  public Uri RequestUri { get; set; }

  /// <summary>Gets or sets the HTTP message version.</summary>
  /// <returns>The HTTP message version. The default value is `1.1`, unless you're targeting .NET Core 2.1 or 2.2. In that case, the default value is `2.0`.</returns>
  public Version Version { get; set; }

  /// <summary>Gets or sets the policy that determines how `stem.Net.Http.HttpRequestMessage.Version` is interpreted and how the final HTTP version is negotiated with the server.</summary>
  /// <returns>The HttpVersionPolicy used when the HTTP connection is established.</returns>
  public HttpVersionPolicy VersionPolicy { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpRequestMessage` class.</summary>
  public HttpRequestMessage();

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpRequestMessage` class with an HTTP method and a request `System.Uri`.</summary>
  /// <param name="method">The HTTP method.</param>
  /// <param name="requestUri">A string that represents the request `System.Uri`.</param>
  public HttpRequestMessage(HttpMethod method, string requestUri);

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpRequestMessage` class with an HTTP method and a request `System.Uri`.</summary>
  /// <param name="method">The HTTP method.</param>
  /// <param name="requestUri">The `System.Uri` to request.</param>
  public HttpRequestMessage(HttpMethod method, Uri requestUri);

  /// <summary>Releases the unmanaged resources and disposes of the managed resources used by the `System.Net.Http.HttpRequestMessage`.</summary>
  public void Dispose();

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string representation of the current object.</returns>
  public string ToString();
}
