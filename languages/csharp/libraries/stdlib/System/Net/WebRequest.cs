using System.Net;

/// <summary>Makes a request to a Uniform Resource Identifier (URI). This is an `abstract` class.</summary>
public class WebRequest : MarshalByRefObject {

  /// <summary>Gets or sets values indicating the level of authentication and impersonation used for this request.</summary>
  /// <returns>A bitwise combination of the `System.Net.Security.AuthenticationLevel` values. The default value is `System.Net.Security.AuthenticationLevel.MutualAuthRequested`. In mutual authentication, both the client and server present credentials to establish their identity. The `System.Net.Security.AuthenticationLevel.MutualAuthRequired` and `System.Net.Security.AuthenticationLevel.MutualAuthRequested` values are relevant for Kerberos authentication. Kerberos authentication can be supported directly, or can be used if the Negotiate security protocol is used to select the actual security protocol. For more information about authentication protocols, see Internet Authentication. To determine whether mutual authentication occurred, check the `System.Net.WebResponse.IsMutuallyAuthenticated` property. If you specify the `System.Net.Security.AuthenticationLevel.MutualAuthRequired` authentication flag value and mutual authentication does not occur, your application will receive an `System.IO.IOException` with a `System.Net.ProtocolViolationException` inner exception indicating that mutual authentication failed.</returns>
  public AuthenticationLevel AuthenticationLevel { get; set; }

  /// <summary>Gets or sets the cache policy for this request.</summary>
  /// <returns>A `System.Net.Cache.RequestCachePolicy` object that defines a cache policy.</returns>
  public RequestCachePolicy CachePolicy { get; set; }

  /// <summary>When overridden in a descendant class, gets or sets the name of the connection group for the request.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>The name of the connection group for the request.</returns>
  public string ConnectionGroupName { get; set; }

  /// <summary>When overridden in a descendant class, gets or sets the content length of the request data being sent.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>The number of bytes of request data being sent.</returns>
  public long ContentLength { get; set; }

  /// <summary>When overridden in a descendant class, gets or sets the content type of the request data being sent.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>The content type of the request data.</returns>
  public string ContentType { get; set; }

  /// <summary>When overridden in a descendant class, gets or sets the network credentials used for authenticating the request with the Internet resource.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>An `System.Net.ICredentials` containing the authentication credentials associated with the request. The default is `null`.</returns>
  public ICredentials Credentials { get; set; }

  /// <summary>Gets or sets the default cache policy for this request.</summary>
  /// <returns>A `System.Net.Cache.HttpRequestCachePolicy` that specifies the cache policy in effect for this request when no other policy is applicable.</returns>
  public static RequestCachePolicy DefaultCachePolicy { get; set; }

  /// <summary>Gets or sets the global HTTP proxy.</summary>
  /// <returns>An `System.Net.IWebProxy` used by every call to instances of `System.Net.WebRequest`.</returns>
  public static IWebProxy DefaultWebProxy { get; set; }

  /// <summary>When overridden in a descendant class, gets or sets the collection of header name/value pairs associated with the request.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>A `System.Net.WebHeaderCollection` containing the header name/value pairs associated with this request.</returns>
  public WebHeaderCollection Headers { get; set; }

  /// <summary>Gets or sets the impersonation level for the current request.</summary>
  /// <returns>A `System.Security.Principal.TokenImpersonationLevel` value.</returns>
  public TokenImpersonationLevel ImpersonationLevel { get; set; }

  /// <summary>When overridden in a descendant class, gets or sets the protocol method to use in this request.</summary>
  /// <exception cref="T:System.NotImplementedException">If the property is not overridden in a descendant class, any attempt is made to get or set the property.</exception>
  /// <returns>The protocol method to use in this request.</returns>
  public string Method { get; set; }

  /// <summary>When overridden in a descendant class, indicates whether to pre-authenticate the request.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>`true` to pre-authenticate; otherwise, `false`.</returns>
  public bool PreAuthenticate { get; set; }

  /// <summary>When overridden in a descendant class, gets or sets the network proxy to use to access this Internet resource.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>The `System.Net.IWebProxy` to use to access the Internet resource.</returns>
  public IWebProxy Proxy { get; set; }

  /// <summary>When overridden in a descendant class, gets the URI of the Internet resource associated with the request.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>A `System.Uri` representing the resource associated with the request.</returns>
  public Uri RequestUri { get; }

  /// <summary>Gets or sets the length of time, in milliseconds, before the request times out.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to get or set the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>The length of time, in milliseconds, until the request times out, or the value `System.Threading.Timeout.Infinite` to indicate that the request does not time out. The default value is defined by the descendant class.</returns>
  public int Timeout { get; set; }

  /// <summary>When overridden in a descendant class, gets or sets a `System.Boolean` value that controls whether `System.Net.CredentialCache.DefaultCredentials` are sent with requests.</summary>
  /// <exception cref="T:System.InvalidOperationException">You attempted to set this property after the request was sent.</exception>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the property, when the property is not overridden in a descendant class.</exception>
  /// <returns>`true` if the default credentials are used; otherwise `false`. The default value is `false`.</returns>
  public bool UseDefaultCredentials { get; set; }

  /// <summary>Aborts the request.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the method, when the method is not overridden in a descendant class.</exception>
  public void Abort();

  /// <summary>When overridden in a descendant class, provides an asynchronous version of the `System.Net.WebRequest.GetRequestStream` method.</summary>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object containing state information for this asynchronous request.</param>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the method, when the method is not overridden in a descendant class.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous request.</returns>
  public IAsyncResult BeginGetRequestStream(AsyncCallback callback, object state);

  /// <summary>When overridden in a descendant class, begins an asynchronous request for an Internet resource.</summary>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object containing state information for this asynchronous request.</param>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the method, when the method is not overridden in a descendant class.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous request.</returns>
  public IAsyncResult BeginGetResponse(AsyncCallback callback, object state);

  /// <summary>Initializes a new `System.Net.WebRequest` instance for the specified URI scheme.</summary>
  /// <param name="requestUriString">The URI that identifies the Internet resource.</param>
  /// <exception cref="T:System.NotSupportedException">The request scheme specified in `requestUriString` has not been registered.</exception>
  /// <exception cref="T:System.ArgumentNullException">`requestUriString` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have `System.Net.WebPermissionAttribute` permission to connect to the requested URI or a URI that the request is redirected to.</exception>
  /// <exception cref="T:System.UriFormatException">The URI specified in `requestUriString` is not a valid URI. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.FormatException`, instead.</exception>
  /// <returns>A `System.Net.WebRequest` descendant for the specific URI scheme.</returns>
  public static WebRequest Create(string requestUriString);

  /// <summary>Initializes a new `System.Net.WebRequest` instance for the specified URI scheme.</summary>
  /// <param name="requestUri">A `System.Uri` containing the URI of the requested resource.</param>
  /// <exception cref="T:System.NotSupportedException">The request scheme specified in `requestUri` is not registered.</exception>
  /// <exception cref="T:System.ArgumentNullException">`requestUri` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have `System.Net.WebPermissionAttribute` permission to connect to the requested URI or a URI that the request is redirected to.</exception>
  /// <returns>A `System.Net.WebRequest` descendant for the specified URI scheme.</returns>
  public static WebRequest Create(Uri requestUri);

  /// <summary>Initializes a new `System.Net.WebRequest` instance for the specified URI scheme.</summary>
  /// <param name="requestUri">A `System.Uri` containing the URI of the requested resource.</param>
  /// <exception cref="T:System.NotSupportedException">The request scheme specified in `requestUri` is not registered.</exception>
  /// <exception cref="T:System.ArgumentNullException">`requestUri` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have `System.Net.WebPermissionAttribute` permission to connect to the requested URI or a URI that the request is redirected to.</exception>
  /// <returns>A `System.Net.WebRequest` descendant for the specified URI scheme.</returns>
  public static WebRequest CreateDefault(Uri requestUri);

  /// <summary>Initializes a new `System.Net.HttpWebRequest` instance for the specified URI string.</summary>
  /// <param name="requestUriString">A URI string that identifies the Internet resource.</param>
  /// <exception cref="T:System.NotSupportedException">The request scheme specified in `requestUriString` is the http or https scheme.</exception>
  /// <exception cref="T:System.ArgumentNullException">`requestUriString` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have `System.Net.WebPermissionAttribute` permission to connect to the requested URI or a URI that the request is redirected to.</exception>
  /// <exception cref="T:System.UriFormatException">The URI specified in `requestUriString` is not a valid URI.</exception>
  /// <returns>An `System.Net.HttpWebRequest` instance for the specific URI string.</returns>
  public static HttpWebRequest CreateHttp(string requestUriString);

  /// <summary>Initializes a new `System.Net.HttpWebRequest` instance for the specified URI.</summary>
  /// <param name="requestUri">A URI that identifies the Internet resource.</param>
  /// <exception cref="T:System.NotSupportedException">The request scheme specified in `requestUri` is the http or https scheme.</exception>
  /// <exception cref="T:System.ArgumentNullException">`requestUri` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have `System.Net.WebPermissionAttribute` permission to connect to the requested URI or a URI that the request is redirected to.</exception>
  /// <exception cref="T:System.UriFormatException">The URI specified in `requestUri` is not a valid URI.</exception>
  /// <returns>An `System.Net.HttpWebRequest` instance for the specific URI string.</returns>
  public static HttpWebRequest CreateHttp(Uri requestUri);

  /// <summary>When overridden in a descendant class, returns a `System.IO.Stream` for writing data to the Internet resource.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that references a pending request for a stream.</param>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the method, when the method is not overridden in a descendant class.</exception>
  /// <returns>A `System.IO.Stream` to write data to.</returns>
  public Stream EndGetRequestStream(IAsyncResult asyncResult);

  /// <summary>When overridden in a descendant class, returns a `System.Net.WebResponse`.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that references a pending request for a response.</param>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the method, when the method is not overridden in a descendant class.</exception>
  /// <returns>A `System.Net.WebResponse` that contains a response to the Internet request.</returns>
  public WebResponse EndGetResponse(IAsyncResult asyncResult);

  /// <summary>When overridden in a descendant class, returns a `System.IO.Stream` for writing data to the Internet resource.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the method, when the method is not overridden in a descendant class.</exception>
  /// <returns>A `System.IO.Stream` for writing data to the Internet resource.</returns>
  public Stream GetRequestStream();

  /// <summary>When overridden in a descendant class, returns a `System.IO.Stream` for writing data to the Internet resource as an asynchronous operation.</summary>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<Stream> GetRequestStreamAsync();

  /// <summary>When overridden in a descendant class, returns a response to an Internet request.</summary>
  /// <exception cref="T:System.NotImplementedException">Any attempt is made to access the method, when the method is not overridden in a descendant class.</exception>
  /// <returns>A `System.Net.WebResponse` containing the response to the Internet request.</returns>
  public WebResponse GetResponse();

  /// <summary>When overridden in a descendant class, returns a response to an Internet request as an asynchronous operation.</summary>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<WebResponse> GetResponseAsync();

  /// <summary>Returns a proxy configured with the Internet options settings of the currently impersonated user.</summary>
  /// <returns>An `System.Net.IWebProxy` used by every call to instances of `System.Net.WebRequest`.</returns>
  public static IWebProxy GetSystemWebProxy();

  /// <summary>Registers a `System.Net.WebRequest` descendant for the specified URI.</summary>
  /// <param name="prefix">The complete URI or URI prefix that the `System.Net.WebRequest` descendant services.</param>
  /// <param name="creator">The create method that the `System.Net.WebRequest` calls to create the `System.Net.WebRequest` descendant.</param>
  /// <exception cref="T:System.ArgumentNullException">`prefix` is `null` -or- `creator` is `null`.</exception>
  /// <returns>`true` if registration is successful; otherwise, `false`.</returns>
  public static bool RegisterPrefix(string prefix, IWebRequestCreate creator);
}
