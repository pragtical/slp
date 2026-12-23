using System.Net.Http.Headers;

/// <summary>Represents the collection of Response Headers as defined in RFC 2616.</summary>
public class HttpResponseHeaders : HttpHeaders {

  /// <summary>Gets the value of the `Accept-Ranges` header for an HTTP response.</summary>
  /// <returns>The value of the `Accept-Ranges` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<string> AcceptRanges { get; }

  /// <summary>Gets or sets the value of the `Age` header for an HTTP response.</summary>
  /// <returns>The value of the `Age` header for an HTTP response.</returns>
  public Nullable<TimeSpan> Age { get; set; }

  /// <summary>Gets or sets the value of the `Cache-Control` header for an HTTP response.</summary>
  /// <returns>The value of the `Cache-Control` header for an HTTP response.</returns>
  public CacheControlHeaderValue CacheControl { get; set; }

  /// <summary>Gets the value of the `Connection` header for an HTTP response.</summary>
  /// <returns>The value of the `Connection` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<string> Connection { get; }

  /// <summary>Gets or sets a value that indicates if the `Connection` header for an HTTP response contains Close.</summary>
  /// <returns>`true` if the `Connection` header contains Close, otherwise `false`.</returns>
  public Nullable<bool> ConnectionClose { get; set; }

  /// <summary>Gets or sets the value of the `Date` header for an HTTP response.</summary>
  /// <returns>The value of the `Date` header for an HTTP response.</returns>
  public Nullable<DateTimeOffset> Date { get; set; }

  /// <summary>Gets or sets the value of the `ETag` header for an HTTP response.</summary>
  /// <returns>The value of the `ETag` header for an HTTP response.</returns>
  public EntityTagHeaderValue ETag { get; set; }

  /// <summary>Gets or sets the value of the `Location` header for an HTTP response.</summary>
  /// <returns>The value of the `Location` header for an HTTP response.</returns>
  public Uri Location { get; set; }

  /// <summary>Gets the value of the `Pragma` header for an HTTP response.</summary>
  /// <returns>Returns `System.Net.Http.Headers.HttpHeaderValueCollection`. The value of the `Pragma` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<NameValueHeaderValue> Pragma { get; }

  /// <summary>Gets the value of the `Proxy-Authenticate` header for an HTTP response.</summary>
  /// <returns>The value of the `Proxy-Authenticate` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<AuthenticationHeaderValue> ProxyAuthenticate { get; }

  /// <summary>Gets or sets the value of the `Retry-After` header for an HTTP response.</summary>
  /// <returns>The value of the `Retry-After` header for an HTTP response.</returns>
  public RetryConditionHeaderValue RetryAfter { get; set; }

  /// <summary>Gets the value of the `Server` header for an HTTP response.</summary>
  /// <returns>The value of the `Server` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<ProductInfoHeaderValue> Server { get; }

  /// <summary>Gets the value of the `Trailer` header for an HTTP response.</summary>
  /// <returns>The value of the `Trailer` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<string> Trailer { get; }

  /// <summary>Gets the value of the `Transfer-Encoding` header for an HTTP response.</summary>
  /// <returns>The value of the `Transfer-Encoding` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<TransferCodingHeaderValue> TransferEncoding { get; }

  /// <summary>Gets or sets a value that indicates if the `Transfer-Encoding` header for an HTTP response contains chunked.</summary>
  /// <returns>`true` if the `Transfer-Encoding` header contains chunked, otherwise `false`.</returns>
  public Nullable<bool> TransferEncodingChunked { get; set; }

  /// <summary>Gets the value of the `Upgrade` header for an HTTP response.</summary>
  /// <returns>The value of the `Upgrade` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<ProductHeaderValue> Upgrade { get; }

  /// <summary>Gets the value of the `Vary` header for an HTTP response.</summary>
  /// <returns>The value of the `Vary` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<string> Vary { get; }

  /// <summary>Gets the value of the `Via` header for an HTTP response.</summary>
  /// <returns>The value of the `Via` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<ViaHeaderValue> Via { get; }

  /// <summary>Gets the value of the `Warning` header for an HTTP response.</summary>
  /// <returns>The value of the `Warning` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<WarningHeaderValue> Warning { get; }

  /// <summary>Gets the value of the `WWW-Authenticate` header for an HTTP response.</summary>
  /// <returns>The value of the `WWW-Authenticate` header for an HTTP response.</returns>
  public HttpHeaderValueCollection<AuthenticationHeaderValue> WwwAuthenticate { get; }
}
