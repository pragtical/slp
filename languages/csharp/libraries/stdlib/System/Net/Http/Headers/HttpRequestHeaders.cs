using System.Net.Http.Headers;

/// <summary>Represents the collection of Request Headers as defined in RFC 2616.</summary>
public class HttpRequestHeaders : HttpHeaders {

  /// <summary>Gets the value of the `Accept` header for an HTTP request.</summary>
  /// <returns>The value of the `Accept` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<MediaTypeWithQualityHeaderValue> Accept { get; }

  /// <summary>Gets the value of the `Accept-Charset` header for an HTTP request.</summary>
  /// <returns>The value of the `Accept-Charset` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<StringWithQualityHeaderValue> AcceptCharset { get; }

  /// <summary>Gets the value of the `Accept-Encoding` header for an HTTP request.</summary>
  /// <returns>The value of the `Accept-Encoding` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<StringWithQualityHeaderValue> AcceptEncoding { get; }

  /// <summary>Gets the value of the `Accept-Language` header for an HTTP request.</summary>
  /// <returns>The value of the `Accept-Language` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<StringWithQualityHeaderValue> AcceptLanguage { get; }

  /// <summary>Gets or sets the value of the `Authorization` header for an HTTP request.</summary>
  /// <returns>The value of the `Authorization` header for an HTTP request.</returns>
  public AuthenticationHeaderValue Authorization { get; set; }

  /// <summary>Gets or sets the value of the `Cache-Control` header for an HTTP request.</summary>
  /// <returns>The value of the `Cache-Control` header for an HTTP request.</returns>
  public CacheControlHeaderValue CacheControl { get; set; }

  /// <summary>Gets the value of the `Connection` header for an HTTP request.</summary>
  /// <returns>The value of the `Connection` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<string> Connection { get; }

  /// <summary>Gets or sets a value that indicates if the `Connection` header for an HTTP request contains Close.</summary>
  /// <returns>`true` if the `Connection` header contains Close, otherwise `false`.</returns>
  public Nullable<bool> ConnectionClose { get; set; }

  /// <summary>Gets or sets the value of the `Date` header for an HTTP request.</summary>
  /// <returns>The value of the `Date` header for an HTTP request.</returns>
  public Nullable<DateTimeOffset> Date { get; set; }

  /// <summary>Gets the value of the `Expect` header for an HTTP request.</summary>
  /// <returns>The value of the `Expect` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<NameValueWithParametersHeaderValue> Expect { get; }

  /// <summary>Gets or sets a value that indicates if the `Expect` header for an HTTP request contains Continue.</summary>
  /// <returns>`true` if the `Expect` header contains Continue, otherwise `false`.</returns>
  public Nullable<bool> ExpectContinue { get; set; }

  /// <summary>Gets or sets the value of the `From` header for an HTTP request.</summary>
  /// <returns>The value of the `From` header for an HTTP request.</returns>
  public string From { get; set; }

  /// <summary>Gets or sets the value of the `Host` header for an HTTP request.</summary>
  /// <returns>The value of the `Host` header for an HTTP request.</returns>
  public string Host { get; set; }

  /// <summary>Gets the value of the `If-Match` header for an HTTP request.</summary>
  /// <returns>Returns `System.Net.Http.Headers.HttpHeaderValueCollection`. The value of the `If-Match` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<EntityTagHeaderValue> IfMatch { get; }

  /// <summary>Gets or sets the value of the `If-Modified-Since` header for an HTTP request.</summary>
  /// <returns>The value of the `If-Modified-Since` header for an HTTP request.</returns>
  public Nullable<DateTimeOffset> IfModifiedSince { get; set; }

  /// <summary>Gets the value of the `If-None-Match` header for an HTTP request.</summary>
  /// <returns>Gets the value of the `If-None-Match` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<EntityTagHeaderValue> IfNoneMatch { get; }

  /// <summary>Gets or sets the value of the `If-Range` header for an HTTP request.</summary>
  /// <returns>The value of the `If-Range` header for an HTTP request.</returns>
  public RangeConditionHeaderValue IfRange { get; set; }

  /// <summary>Gets or sets the value of the `If-Unmodified-Since` header for an HTTP request.</summary>
  /// <returns>The value of the `If-Unmodified-Since` header for an HTTP request.</returns>
  public Nullable<DateTimeOffset> IfUnmodifiedSince { get; set; }

  /// <summary>Gets or sets the value of the `Max-Forwards` header for an HTTP request.</summary>
  /// <returns>The value of the `Max-Forwards` header for an HTTP request.</returns>
  public Nullable<int> MaxForwards { get; set; }

  /// <summary>Gets the value of the `Pragma` header for an HTTP request.</summary>
  /// <returns>The value of the `Pragma` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<NameValueHeaderValue> Pragma { get; }

  /// <summary>Gets or sets the value of the `:protocol` pseudo-header for an HTTP request.</summary>
  /// <returns>The value of the `:protocol` pseudo-header for an HTTP request.</returns>
  public string Protocol { get; set; }

  /// <summary>Gets or sets the value of the `Proxy-Authorization` header for an HTTP request.</summary>
  /// <returns>The value of the `Proxy-Authorization` header for an HTTP request.</returns>
  public AuthenticationHeaderValue ProxyAuthorization { get; set; }

  /// <summary>Gets or sets the value of the `Range` header for an HTTP request.</summary>
  /// <returns>The value of the `Range` header for an HTTP request.</returns>
  public RangeHeaderValue Range { get; set; }

  /// <summary>Gets or sets the value of the `Referer` header for an HTTP request.</summary>
  /// <returns>The value of the `Referer` header for an HTTP request.</returns>
  public Uri Referrer { get; set; }

  /// <summary>Gets the value of the `TE` header for an HTTP request.</summary>
  /// <returns>The value of the `TE` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<TransferCodingWithQualityHeaderValue> TE { get; }

  /// <summary>Gets the value of the `Trailer` header for an HTTP request.</summary>
  /// <returns>The value of the `Trailer` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<string> Trailer { get; }

  /// <summary>Gets the value of the `Transfer-Encoding` header for an HTTP request.</summary>
  /// <returns>The value of the `Transfer-Encoding` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<TransferCodingHeaderValue> TransferEncoding { get; }

  /// <summary>Gets or sets a value that indicates if the `Transfer-Encoding` header for an HTTP request contains chunked.</summary>
  /// <returns>`true` if the `Transfer-Encoding` header contains chunked, otherwise `false`.</returns>
  public Nullable<bool> TransferEncodingChunked { get; set; }

  /// <summary>Gets the value of the `Upgrade` header for an HTTP request.</summary>
  /// <returns>The value of the `Upgrade` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<ProductHeaderValue> Upgrade { get; }

  /// <summary>Gets the value of the `User-Agent` header for an HTTP request.</summary>
  /// <returns>The value of the `User-Agent` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<ProductInfoHeaderValue> UserAgent { get; }

  /// <summary>Gets the value of the `Via` header for an HTTP request.</summary>
  /// <returns>The value of the `Via` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<ViaHeaderValue> Via { get; }

  /// <summary>Gets the value of the `Warning` header for an HTTP request.</summary>
  /// <returns>The value of the `Warning` header for an HTTP request.</returns>
  public HttpHeaderValueCollection<WarningHeaderValue> Warning { get; }
}
