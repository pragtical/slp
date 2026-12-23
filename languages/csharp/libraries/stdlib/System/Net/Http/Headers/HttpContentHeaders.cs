using System.Net.Http.Headers;

/// <summary>Represents the collection of Content Headers as defined in RFC 2616.</summary>
public class HttpContentHeaders : HttpHeaders {

  /// <summary>Gets the value of the `Allow` content header on an HTTP response.</summary>
  /// <returns>The value of the `Allow` header on an HTTP response.</returns>
  public ICollection<string> Allow { get; }

  /// <summary>Gets the value of the `Content-Disposition` content header on an HTTP response.</summary>
  /// <returns>The value of the `Content-Disposition` content header on an HTTP response.</returns>
  public ContentDispositionHeaderValue ContentDisposition { get; set; }

  /// <summary>Gets the value of the `Content-Encoding` content header on an HTTP response.</summary>
  /// <returns>The value of the `Content-Encoding` content header on an HTTP response.</returns>
  public ICollection<string> ContentEncoding { get; }

  /// <summary>Gets the value of the `Content-Language` content header on an HTTP response.</summary>
  /// <returns>The value of the `Content-Language` content header on an HTTP response.</returns>
  public ICollection<string> ContentLanguage { get; }

  /// <summary>Gets or sets the value of the `Content-Length` content header on an HTTP response.</summary>
  /// <returns>The value of the `Content-Length` content header on an HTTP response.</returns>
  public Nullable<long> ContentLength { get; set; }

  /// <summary>Gets or sets the value of the `Content-Location` content header on an HTTP response.</summary>
  /// <returns>The value of the `Content-Location` content header on an HTTP response.</returns>
  public Uri ContentLocation { get; set; }

  /// <summary>Gets or sets the value of the `Content-MD5` content header on an HTTP response.</summary>
  /// <returns>The value of the `Content-MD5` content header on an HTTP response.</returns>
  public byte[] ContentMD5 { get; set; }

  /// <summary>Gets or sets the value of the `Content-Range` content header on an HTTP response.</summary>
  /// <returns>The value of the `Content-Range` content header on an HTTP response.</returns>
  public ContentRangeHeaderValue ContentRange { get; set; }

  /// <summary>Gets or sets the value of the `Content-Type` content header on an HTTP response.</summary>
  /// <returns>The value of the `Content-Type` content header on an HTTP response.</returns>
  public MediaTypeHeaderValue ContentType { get; set; }

  /// <summary>Gets or sets the value of the `Expires` content header on an HTTP response.</summary>
  /// <returns>The value of the `Expires` content header on an HTTP response.</returns>
  public Nullable<DateTimeOffset> Expires { get; set; }

  /// <summary>Gets or sets the value of the `Last-Modified` content header on an HTTP response.</summary>
  /// <returns>The value of the `Last-Modified` content header on an HTTP response.</returns>
  public Nullable<DateTimeOffset> LastModified { get; set; }
}
