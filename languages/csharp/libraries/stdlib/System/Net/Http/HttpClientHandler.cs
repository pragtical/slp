using System.Net.Http;

/// <summary>The default message handler used by `System.Net.Http.HttpClient` in .NET Framework and .NET Core 2.0 and earlier.</summary>
public class HttpClientHandler : HttpMessageHandler {

  /// <summary>Gets or sets a value that indicates whether the handler should follow redirection responses.</summary>
  /// <returns>`true` if the handler should follow redirection responses; otherwise `false`. The default value is `true`.</returns>
  public bool AllowAutoRedirect { get; set; }

  /// <summary>Gets or sets the type of decompression method used by the handler for automatic decompression of the HTTP content response.</summary>
  /// <returns>The automatic decompression method used by the handler.</returns>
  public DecompressionMethods AutomaticDecompression { get; set; }

  /// <summary>Gets or sets a value that indicates whether the certificate is checked against the certificate authority revocation list.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Framework 4.7.1 only: This property is not implemented.</exception>
  /// <returns>`true` if the certificate revocation list is checked; otherwise, `false`.</returns>
  public bool CheckCertificateRevocationList { get; set; }

  /// <summary>Gets or sets a value that indicates if the certificate is automatically picked from the certificate store or if the caller is allowed to pass in a specific client certificate.</summary>
  /// <returns>One of the enumeration values. The default value is `System.Net.Http.ClientCertificateOption.Manual`.</returns>
  public ClientCertificateOption ClientCertificateOptions { get; set; }

  /// <summary>Gets the collection of security certificates that are associated with requests to the server.</summary>
  /// <returns>The X509CertificateCollection that is presented to the server when performing certificate based client authentication.</returns>
  public X509CertificateCollection ClientCertificates { get; }

  /// <summary>Gets or sets the cookie container used to store server cookies by the handler.</summary>
  /// <returns>The cookie container used to store server cookies by the handler.</returns>
  public CookieContainer CookieContainer { get; set; }

  /// <summary>Gets or sets authentication information used by this handler.</summary>
  /// <returns>The authentication credentials associated with the handler. The default is `null`.</returns>
  public ICredentials Credentials { get; set; }

  /// <summary>Gets a cached delegate that always returns `true`.</summary>
  /// <returns>A cached delegate that always returns `true`.</returns>
  public static Func<HttpRequestMessage,X509Certificate2,X509Chain,SslPolicyErrors,bool> DangerousAcceptAnyServerCertificateValidator { get; }

  /// <summary>When the default (system) proxy is being used, gets or sets the credentials to submit to the default proxy server for authentication. The default proxy is used only when `System.Net.Http.HttpClientHandler.UseProxy` is set to `true` and `System.Net.Http.HttpClientHandler.Proxy` is set to `null`.</summary>
  /// <returns>The credentials needed to authenticate a request to the default proxy server.</returns>
  public ICredentials DefaultProxyCredentials { get; set; }

  /// <summary>Gets or sets the maximum number of redirects that the handler follows.</summary>
  /// <returns>The maximum number of redirection responses that the handler follows. The default value is 50.</returns>
  public int MaxAutomaticRedirections { get; set; }

  /// <summary>Gets or sets the maximum number of concurrent connections (per server endpoint) allowed when making requests using an `System.Net.Http.HttpClient` object. Note that the limit is per server endpoint, so for example a value of 256 would permit 256 concurrent connections to http://www.adatum.com/ and another 256 to http://www.adventure-works.com/.</summary>
  /// <returns>The maximum number of concurrent connections (per server endpoint) allowed by an `System.Net.Http.HttpClient` object.</returns>
  public int MaxConnectionsPerServer { get; set; }

  /// <summary>Gets or sets the maximum request content buffer size used by the handler.</summary>
  /// <returns>The maximum request content buffer size in bytes. The default value is 2 gigabytes.</returns>
  public long MaxRequestContentBufferSize { get; set; }

  /// <summary>Gets or sets the maximum length, in kilobytes (1024 bytes), of the response headers. For example, if the value is 64, then 65536 bytes are allowed for the maximum response headers' length.</summary>
  /// <returns>The maximum length, in kilobytes (1024 bytes), of the response headers.</returns>
  public int MaxResponseHeadersLength { get; set; }

  /// <summary>Gets or sets the `System.Diagnostics.Metrics.IMeterFactory` to create a custom `System.Diagnostics.Metrics.Meter` for the `System.Net.Http.HttpClientHandler` instance.</summary>
  public IMeterFactory MeterFactory { get; set; }

  /// <summary>Gets or sets a value that indicates whether the handler sends an Authorization header with the request.</summary>
  /// <returns>`true` for the handler to send an HTTP Authorization header with requests after authentication has taken place; otherwise, `false`. The default is `false`.</returns>
  public bool PreAuthenticate { get; set; }

  /// <summary>Gets a writable dictionary (that is, a map) of custom properties for the `System.Net.Http.HttpClient` requests. The dictionary is initialized empty; you can insert and query key-value pairs for your custom handlers and special processing.</summary>
  /// <returns>a writable dictionary of custom properties.</returns>
  public IDictionary<string,object> Properties { get; }

  /// <summary>Gets or sets proxy information used by the handler.</summary>
  /// <returns>The proxy information used by the handler. The default value is `null`.</returns>
  public IWebProxy Proxy { get; set; }

  /// <summary>Gets or sets a callback method to validate the server certificate.</summary>
  /// <returns>A callback method to validate the server certificate.</returns>
  public Func<HttpRequestMessage,X509Certificate2,X509Chain,SslPolicyErrors,bool> ServerCertificateCustomValidationCallback { get; set; }

  /// <summary>Gets or sets the TLS/SSL protocols used by the `System.Net.Http.HttpClient` objects managed by the HttpClientHandler object.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Framework 4.7.1 only: This property is not implemented.</exception>
  /// <returns>A bitwise combination of the enumeration values that specify the TLS/SSL protocols.</returns>
  public SslProtocols SslProtocols { get; set; }

  /// <summary>Gets a value that indicates whether the handler supports automatic response content decompression.</summary>
  /// <returns>`true` if the handler supports automatic response content decompression; otherwise `false`. The default value is `true`.</returns>
  public bool SupportsAutomaticDecompression { get; }

  /// <summary>Gets a value that indicates whether the handler supports proxy settings.</summary>
  /// <returns>`true` if the if the handler supports proxy settings; otherwise `false`. The default value is `true`.</returns>
  public bool SupportsProxy { get; }

  /// <summary>Gets a value that indicates whether the handler supports configuration settings for the `System.Net.Http.HttpClientHandler.AllowAutoRedirect` and `System.Net.Http.HttpClientHandler.MaxAutomaticRedirections` properties.</summary>
  /// <returns>`true` if the if the handler supports configuration settings for the `System.Net.Http.HttpClientHandler.AllowAutoRedirect` and `System.Net.Http.HttpClientHandler.MaxAutomaticRedirections` properties; otherwise `false`. The default value is `true`.</returns>
  public bool SupportsRedirectConfiguration { get; }

  /// <summary>Gets or sets a value that indicates whether the handler uses the `System.Net.Http.HttpClientHandler.CookieContainer` property to store server cookies and uses these cookies when sending requests.</summary>
  /// <returns>`true` if the if the handler supports uses the `System.Net.Http.HttpClientHandler.CookieContainer` property to store server cookies and uses these cookies when sending requests; otherwise `false`. The default value is `true`.</returns>
  public bool UseCookies { get; set; }

  /// <summary>Gets or sets a value that controls whether default credentials are sent with requests by the handler.</summary>
  /// <returns>`true` if the default credentials are used; otherwise `false`. The default value is `false`.</returns>
  public bool UseDefaultCredentials { get; set; }

  /// <summary>Gets or sets a value that indicates whether the handler uses a proxy for requests.</summary>
  /// <returns>`true` if the handler should use a proxy for requests; otherwise `false`. The default value is `true`.</returns>
  public bool UseProxy { get; set; }

  /// <summary>Creates an instance of a `System.Net.Http.HttpClientHandler` class.</summary>
  public HttpClientHandler();
}
