using System.Net;

/// <summary>Provides an HTTP-specific implementation of the `System.Net.WebRequest` class.</summary>
public class HttpWebRequest : WebRequest {

  /// <summary>Gets or sets the value of the `Accept` HTTP header.</summary>
  /// <returns>The value of the `Accept` HTTP header. The default value is `null`.</returns>
  public string Accept { get; set; }

  /// <summary>Gets the Uniform Resource Identifier (URI) of the Internet resource that actually responds to the request.</summary>
  /// <returns>A `System.Uri` that identifies the Internet resource that actually responds to the request. The default is the URI used by the `System.Net.WebRequest.Create(System.String)` method to initialize the request.</returns>
  public Uri Address { get; }

  /// <summary>Gets or sets a value that indicates whether the request should follow redirection responses.</summary>
  /// <returns>`true` if the request should automatically follow redirection responses from the Internet resource; otherwise, `false`. The default value is `true`.</returns>
  public bool AllowAutoRedirect { get; set; }

  /// <summary>Gets or sets a value that indicates whether to buffer the received from the Internet resource.</summary>
  /// <returns>`true` to enable buffering of the data received from the Internet resource; `false` to disable buffering. The default is `false`.</returns>
  public bool AllowReadStreamBuffering { get; set; }

  /// <summary>Gets or sets a value that indicates whether to buffer the data sent to the Internet resource.</summary>
  /// <returns>`true` to enable buffering of the data sent to the Internet resource; `false` to disable buffering. The default is `true`.</returns>
  public bool AllowWriteStreamBuffering { get; set; }

  /// <summary>Gets or sets the type of decompression that is used.</summary>
  /// <exception cref="T:System.InvalidOperationException">The object's current state does not allow this property to be set.</exception>
  /// <returns>A `System.Net.DecompressionMethods` object that indicates the type of decompression that is used.</returns>
  public DecompressionMethods AutomaticDecompression { get; set; }

  /// <summary>Gets or sets the collection of security certificates that are associated with this request.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <returns>The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` that contains the security certificates associated with this request.</returns>
  public X509CertificateCollection ClientCertificates { get; set; }

  /// <summary>Gets or sets the value of the `Connection` HTTP header.</summary>
  /// <exception cref="T:System.ArgumentException">The value of `System.Net.HttpWebRequest.Connection` is set to Keep-alive or Close.</exception>
  /// <returns>The value of the `Connection` HTTP header. The default value is `null`.</returns>
  public string Connection { get; set; }

  /// <summary>Gets or sets the name of the connection group for the request.</summary>
  /// <returns>The name of the connection group for this request. The default value is `null`.</returns>
  public string ConnectionGroupName { get; set; }

  /// <summary>Gets or sets the `Content-length` HTTP header.</summary>
  /// <exception cref="T:System.InvalidOperationException">The request has been started by calling the `System.Net.HttpWebRequest.GetRequestStream`, `System.Net.HttpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`, `System.Net.HttpWebRequest.GetResponse`, or `System.Net.HttpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The new `System.Net.HttpWebRequest.ContentLength` value is less than 0.</exception>
  /// <returns>The number of bytes of data to send to the Internet resource. The default is -1, which indicates the property has not been set and that there is no request data to send.</returns>
  public long ContentLength { get; set; }

  /// <summary>Gets or sets the value of the `Content-type` HTTP header.</summary>
  /// <returns>The value of the `Content-type` HTTP header. The default value is `null`.</returns>
  public string ContentType { get; set; }

  /// <summary>Gets or sets the delegate method called when an HTTP 100-continue response is received from the Internet resource.</summary>
  /// <returns>A delegate that implements the callback method that executes when an HTTP Continue response is returned from the Internet resource. The default value is `null`.</returns>
  public HttpContinueDelegate ContinueDelegate { get; set; }

  /// <summary>Gets or sets a timeout, in milliseconds, to wait until the 100-Continue is received from the server.</summary>
  /// <returns>The timeout, in milliseconds, to wait until the 100-Continue is received.</returns>
  public int ContinueTimeout { get; set; }

  /// <summary>Gets or sets the cookies associated with the request.</summary>
  /// <returns>A `System.Net.CookieContainer` that contains the cookies associated with this request.</returns>
  public CookieContainer CookieContainer { get; set; }

  /// <summary>Gets or sets authentication information for the request.</summary>
  /// <returns>An `System.Net.ICredentials` that contains the authentication credentials associated with the request. The default is `null`.</returns>
  public ICredentials Credentials { get; set; }

  /// <summary>Gets or sets the `Date` HTTP header value to use in an HTTP request.</summary>
  /// <returns>The Date header value in the HTTP request.</returns>
  public DateTime Date { get; set; }

  /// <summary>Gets or sets the default cache policy for this request.</summary>
  /// <returns>A `System.Net.Cache.HttpRequestCachePolicy` that specifies the cache policy in effect for this request when no other policy is applicable.</returns>
  public static RequestCachePolicy DefaultCachePolicy { get; set; }

  /// <summary>Gets or sets the default maximum length of an HTTP error response.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value is less than 0 and is not equal to -1.</exception>
  /// <returns>The default maximum length, in kilobytes (1024 bytes), of an HTTP error response.</returns>
  public static int DefaultMaximumErrorResponseLength { get; set; }

  /// <summary>Gets or sets the default for the `System.Net.HttpWebRequest.MaximumResponseHeadersLength` property.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value is less than zero.</exception>
  /// <returns>The length, in kilobytes (1024 bytes), of the default maximum for response headers received. The default configuration file sets this value to 64 kilobytes.</returns>
  public static int DefaultMaximumResponseHeadersLength { get; set; }

  /// <summary>Gets or sets the value of the `Expect` HTTP header.</summary>
  /// <exception cref="T:System.ArgumentException">`Expect` is set to a string that contains "100-continue" as a substring.</exception>
  /// <returns>The contents of the `Expect` HTTP header. The default value is `null`.</returns>
  public string Expect { get; set; }

  /// <summary>Gets a value that indicates whether a response has been received from an Internet resource.</summary>
  /// <returns>`true` if a response has been received; otherwise, `false`.</returns>
  public bool HaveResponse { get; }

  /// <summary>Specifies a collection of the name/value pairs that make up the HTTP headers.</summary>
  /// <exception cref="T:System.InvalidOperationException">The request has been started by calling the `System.Net.HttpWebRequest.GetRequestStream`, `System.Net.HttpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`, `System.Net.HttpWebRequest.GetResponse`, or `System.Net.HttpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)` method.</exception>
  /// <returns>A `System.Net.WebHeaderCollection` that contains the name/value pairs that make up the headers for the HTTP request.</returns>
  public WebHeaderCollection Headers { get; set; }

  /// <summary>Gets or sets the Host header value to use in an HTTP request independent from the request URI.</summary>
  /// <exception cref="T:System.ArgumentNullException">The Host header cannot be set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The Host header cannot be set to an invalid value.</exception>
  /// <exception cref="T:System.InvalidOperationException">The Host header cannot be set after the `System.Net.HttpWebRequest` has already started to be sent.</exception>
  /// <returns>The Host header value in the HTTP request.</returns>
  public string Host { get; set; }

  /// <summary>Gets or sets the value of the `If-Modified-Since` HTTP header.</summary>
  /// <returns>A `System.DateTime` that contains the contents of the `If-Modified-Since` HTTP header.</returns>
  public DateTime IfModifiedSince { get; set; }

  /// <summary>Gets or sets a value that indicates whether to make a persistent connection to the Internet resource.</summary>
  /// <returns>`true` if the request to the Internet resource should contain a `Connection` HTTP header with the value Keep-alive; otherwise, `false`. The default is `true`.</returns>
  public bool KeepAlive { get; set; }

  /// <summary>Gets or sets the maximum number of redirects that the request follows.</summary>
  /// <exception cref="T:System.ArgumentException">The value is set to 0 or less.</exception>
  /// <returns>The maximum number of redirection responses that the request follows. The default value is 50.</returns>
  public int MaximumAutomaticRedirections { get; set; }

  /// <summary>Gets or sets the maximum allowed length of the response headers.</summary>
  /// <exception cref="T:System.InvalidOperationException">The property is set after the request has already been submitted.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value is less than 0.</exception>
  /// <returns>The length, in kilobytes (1024 bytes), of the response headers.</returns>
  public int MaximumResponseHeadersLength { get; set; }

  /// <summary>Gets or sets the media type of the request.</summary>
  /// <returns>The media type of the request. The default value is `null`.</returns>
  public string MediaType { get; set; }

  /// <summary>Gets or sets the method for the request.</summary>
  /// <exception cref="T:System.ArgumentException">No method is supplied. -or- The method string contains invalid characters.</exception>
  /// <returns>The request method to use to contact the Internet resource. The default value is GET.</returns>
  public string Method { get; set; }

  /// <summary>Gets or sets a value that indicates whether to pipeline the request to the Internet resource.</summary>
  /// <returns>`true` if the request should be pipelined; otherwise, `false`. The default is `true`.</returns>
  public bool Pipelined { get; set; }

  /// <summary>Gets or sets a value that indicates whether to send an Authorization header with the request.</summary>
  /// <returns>`true` to send an HTTP Authorization header with requests after authentication has taken place; otherwise, `false`. The default is `false`.</returns>
  public bool PreAuthenticate { get; set; }

  /// <summary>Gets or sets the version of HTTP to use for the request.</summary>
  /// <exception cref="T:System.ArgumentException">The HTTP version is set to a value other than 1.0 or 1.1.</exception>
  /// <returns>The HTTP version to use for the request. The default is `System.Net.HttpVersion.Version11`.</returns>
  public Version ProtocolVersion { get; set; }

  /// <summary>Gets or sets proxy information for the request.</summary>
  /// <exception cref="T:System.ArgumentNullException">`System.Net.HttpWebRequest.Proxy` is set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The request has been started by calling `System.Net.HttpWebRequest.GetRequestStream`, `System.Net.HttpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`, `System.Net.HttpWebRequest.GetResponse`, or `System.Net.HttpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have permission for the requested operation.</exception>
  /// <returns>The `System.Net.IWebProxy` object to use to proxy the request. The default value is set by calling the `System.Net.GlobalProxySelection.Select` property.</returns>
  public IWebProxy Proxy { get; set; }

  /// <summary>Gets or sets a time-out in milliseconds when writing to or reading from a stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">The request has already been sent.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than or equal to zero and is not equal to `System.Threading.Timeout.Infinite`</exception>
  /// <returns>The number of milliseconds before the writing or reading times out. The default value is 300,000 milliseconds (5 minutes).</returns>
  public int ReadWriteTimeout { get; set; }

  /// <summary>Gets or sets the value of the `Referer` HTTP header.</summary>
  /// <returns>The value of the `Referer` HTTP header. The default value is `null`.</returns>
  public string Referer { get; set; }

  /// <summary>Gets the original Uniform Resource Identifier (URI) of the request.</summary>
  /// <returns>A `System.Uri` that contains the URI of the Internet resource passed to the `System.Net.WebRequest.Create(System.String)` method.</returns>
  public Uri RequestUri { get; }

  /// <summary>Gets or sets a value that indicates whether to send data in segments to the Internet resource.</summary>
  /// <exception cref="T:System.InvalidOperationException">The request has been started by calling the `System.Net.HttpWebRequest.GetRequestStream`, `System.Net.HttpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`, `System.Net.HttpWebRequest.GetResponse`, or `System.Net.HttpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)` method.</exception>
  /// <returns>`true` to send data to the Internet resource in segments; otherwise, `false`. The default value is `false`.</returns>
  public bool SendChunked { get; set; }

  /// <summary>Gets or sets a callback function to validate the server certificate.</summary>
  /// <returns>A callback function to validate the server certificate.</returns>
  public RemoteCertificateValidationCallback ServerCertificateValidationCallback { get; set; }

  /// <summary>Gets the service point to use for the request.</summary>
  /// <returns>A `System.Net.ServicePoint` that represents the network connection to the Internet resource.</returns>
  public ServicePoint ServicePoint { get; }

  /// <summary>Gets a value that indicates whether the request provides support for a `System.Net.CookieContainer`.</summary>
  /// <returns>`true` if the request provides support for a `System.Net.CookieContainer`; otherwise, `false`.</returns>
  public bool SupportsCookieContainer { get; }

  /// <summary>Gets or sets the time-out value in milliseconds for the `System.Net.HttpWebRequest.GetResponse` and `System.Net.HttpWebRequest.GetRequestStream` methods.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than zero and is not `System.Threading.Timeout.Infinite`.</exception>
  /// <returns>The number of milliseconds to wait before the request times out. The default value is 100,000 milliseconds (100 seconds).</returns>
  public int Timeout { get; set; }

  /// <summary>Gets or sets the value of the `Transfer-encoding` HTTP header.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.HttpWebRequest.TransferEncoding` is set when `System.Net.HttpWebRequest.SendChunked` is `false`.</exception>
  /// <exception cref="T:System.ArgumentException">`System.Net.HttpWebRequest.TransferEncoding` is set to the value "Chunked".</exception>
  /// <returns>The value of the `Transfer-encoding` HTTP header. The default value is `null`.</returns>
  public string TransferEncoding { get; set; }

  /// <summary>Gets or sets a value that indicates whether to allow high-speed NTLM-authenticated connection sharing.</summary>
  /// <returns>`true` to keep the authenticated connection open; otherwise, `false`.</returns>
  public bool UnsafeAuthenticatedConnectionSharing { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that controls whether default credentials are sent with requests.</summary>
  /// <exception cref="T:System.InvalidOperationException">You attempted to set this property after the request was sent.</exception>
  /// <returns>`true` if the default credentials are used; otherwise, `false`. The default value is `false`.</returns>
  public bool UseDefaultCredentials { get; set; }

  /// <summary>Gets or sets the value of the `User-agent` HTTP header.</summary>
  /// <returns>The value of the `User-agent` HTTP header. The default value is `null`.</returns>
  public string UserAgent { get; set; }

  /// <summary>Cancels a request to an Internet resource.</summary>
  public void Abort();

  /// <summary>Adds a byte range header to a request for a specific range from the beginning or end of the requested data.</summary>
  /// <param name="range">The starting or ending point of the range.</param>
  /// <exception cref="T:System.ArgumentException">`range` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The range header could not be added.</exception>
  public void AddRange(int range);

  /// <summary>Adds a byte range header to the request for a specified range.</summary>
  /// <param name="from">The position at which to start sending data.</param>
  /// <param name="to">The position at which to stop sending data.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`from` is greater than `to` -or- `from` or `to` is less than 0.</exception>
  /// <exception cref="T:System.InvalidOperationException">The range header could not be added.</exception>
  public void AddRange(int from, int to);

  /// <summary>Adds a byte range header to a request for a specific range from the beginning or end of the requested data.</summary>
  /// <param name="range">The starting or ending point of the range.</param>
  /// <exception cref="T:System.ArgumentException">`range` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The range header could not be added.</exception>
  public void AddRange(long range);

  /// <summary>Adds a byte range header to the request for a specified range.</summary>
  /// <param name="from">The position at which to start sending data.</param>
  /// <param name="to">The position at which to stop sending data.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`from` is greater than `to` -or- `from` or `to` is less than 0.</exception>
  /// <exception cref="T:System.InvalidOperationException">The range header could not be added.</exception>
  public void AddRange(long from, long to);

  /// <summary>Adds a Range header to a request for a specific range from the beginning or end of the requested data.</summary>
  /// <param name="rangeSpecifier">The description of the range.</param>
  /// <param name="range">The starting or ending point of the range.</param>
  /// <exception cref="T:System.ArgumentNullException">`rangeSpecifier` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`rangeSpecifier` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The range header could not be added.</exception>
  public void AddRange(string rangeSpecifier, int range);

  /// <summary>Adds a range header to a request for a specified range.</summary>
  /// <param name="rangeSpecifier">The description of the range.</param>
  /// <param name="from">The position at which to start sending data.</param>
  /// <param name="to">The position at which to stop sending data.</param>
  /// <exception cref="T:System.ArgumentNullException">`rangeSpecifier` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`from` is greater than `to` -or- `from` or `to` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`rangeSpecifier` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The range header could not be added.</exception>
  public void AddRange(string rangeSpecifier, int from, int to);

  /// <summary>Adds a Range header to a request for a specific range from the beginning or end of the requested data.</summary>
  /// <param name="rangeSpecifier">The description of the range.</param>
  /// <param name="range">The starting or ending point of the range.</param>
  /// <exception cref="T:System.ArgumentNullException">`rangeSpecifier` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`rangeSpecifier` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The range header could not be added.</exception>
  public void AddRange(string rangeSpecifier, long range);

  /// <summary>Adds a range header to a request for a specified range.</summary>
  /// <param name="rangeSpecifier">The description of the range.</param>
  /// <param name="from">The position at which to start sending data.</param>
  /// <param name="to">The position at which to stop sending data.</param>
  /// <exception cref="T:System.ArgumentNullException">`rangeSpecifier` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`from` is greater than `to` -or- `from` or `to` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`rangeSpecifier` is invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">The range header could not be added.</exception>
  public void AddRange(string rangeSpecifier, long from, long to);

  /// <summary>Begins an asynchronous request for a `System.IO.Stream` object to use to write data.</summary>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">The state object for this request.</param>
  /// <exception cref="T:System.Net.ProtocolViolationException">The `System.Net.HttpWebRequest.Method` property is GET or HEAD. -or- `System.Net.HttpWebRequest.KeepAlive` is `true`, `System.Net.HttpWebRequest.AllowWriteStreamBuffering` is `false`, `System.Net.HttpWebRequest.ContentLength` is -1, `System.Net.HttpWebRequest.SendChunked` is `false`, and `System.Net.HttpWebRequest.Method` is POST or PUT.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is being used by a previous call to `System.Net.HttpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)` -or- `System.Net.HttpWebRequest.TransferEncoding` is set to a value and `System.Net.HttpWebRequest.SendChunked` is `false`. -or- The thread pool is running out of threads.</exception>
  /// <exception cref="T:System.NotSupportedException">The request cache validator indicated that the response for this request can be served from the cache; however, requests that write data must not use the cache. This exception can occur if you are using a custom cache validator that is incorrectly implemented.</exception>
  /// <exception cref="T:System.Net.WebException">`System.Net.HttpWebRequest.Abort` was previously called.</exception>
  /// <exception cref="T:System.ObjectDisposedException">In a .NET Compact Framework application, a request stream with zero content length was not obtained and closed correctly. For more information about handling zero content length requests, see Network Programming in the .NET Compact Framework.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous request.</returns>
  public IAsyncResult BeginGetRequestStream(AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous request to an Internet resource.</summary>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">The state object for this request.</param>
  /// <exception cref="T:System.InvalidOperationException">The stream is already in use by a previous call to `System.Net.HttpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)` -or- `System.Net.HttpWebRequest.TransferEncoding` is set to a value and `System.Net.HttpWebRequest.SendChunked` is `false`. -or- The thread pool is running out of threads.</exception>
  /// <exception cref="T:System.Net.ProtocolViolationException">`System.Net.HttpWebRequest.Method` is GET or HEAD, and either `System.Net.HttpWebRequest.ContentLength` is greater than zero or `System.Net.HttpWebRequest.SendChunked` is `true`. -or- `System.Net.HttpWebRequest.KeepAlive` is `true`, `System.Net.HttpWebRequest.AllowWriteStreamBuffering` is `false`, and either `System.Net.HttpWebRequest.ContentLength` is -1, `System.Net.HttpWebRequest.SendChunked` is `false` and `System.Net.HttpWebRequest.Method` is POST or PUT. -or- The `System.Net.HttpWebRequest` has an entity body but the `System.Net.HttpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)` method is called without calling the `System.Net.HttpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)` method. -or- The `System.Net.HttpWebRequest.ContentLength` is greater than zero, but the application does not write all of the promised data.</exception>
  /// <exception cref="T:System.Net.WebException">`System.Net.HttpWebRequest.Abort` was previously called.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous request for a response.</returns>
  public IAsyncResult BeginGetResponse(AsyncCallback callback, object state);

  /// <summary>Ends an asynchronous request for a `System.IO.Stream` object to use to write data.</summary>
  /// <param name="asyncResult">The pending request for a stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">The request did not complete, and no stream is available.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by the current instance from a call to `System.Net.HttpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This method was called previously using `asyncResult`.</exception>
  /// <exception cref="T:System.Net.WebException">`System.Net.HttpWebRequest.Abort` was previously called. -or- An error occurred while processing the request.</exception>
  /// <returns>A `System.IO.Stream` to use to write request data.</returns>
  public Stream EndGetRequestStream(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous request for a `System.IO.Stream` object to use to write data and outputs the `System.Net.TransportContext` associated with the stream.</summary>
  /// <param name="asyncResult">The pending request for a stream.</param>
  /// <param name="context">The `System.Net.TransportContext` for the `System.IO.Stream`.</param>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by the current instance from a call to `System.Net.HttpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This method was called previously using `asyncResult`.</exception>
  /// <exception cref="T:System.IO.IOException">The request did not complete, and no stream is available.</exception>
  /// <exception cref="T:System.Net.WebException">`System.Net.HttpWebRequest.Abort` was previously called. -or- An error occurred while processing the request.</exception>
  /// <returns>A `System.IO.Stream` to use to write request data.</returns>
  public Stream EndGetRequestStream(IAsyncResult asyncResult, out TransportContext context);

  /// <summary>Ends an asynchronous request to an Internet resource.</summary>
  /// <param name="asyncResult">The pending request for a response.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This method was called previously using `asyncResult`. -or- The `System.Net.HttpWebRequest.ContentLength` property is greater than 0 but the data has not been written to the request stream.</exception>
  /// <exception cref="T:System.Net.WebException">`System.Net.HttpWebRequest.Abort` was previously called. -or- An error occurred while processing the request.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not returned by the current instance from a call to `System.Net.HttpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)`.</exception>
  /// <returns>A `System.Net.WebResponse` that contains the response from the Internet resource.</returns>
  public WebResponse EndGetResponse(IAsyncResult asyncResult);

  /// <summary>Gets a `System.IO.Stream` object to use to write request data.</summary>
  /// <exception cref="T:System.Net.ProtocolViolationException">The `System.Net.HttpWebRequest.Method` property is GET or HEAD. -or- `System.Net.HttpWebRequest.KeepAlive` is `true`, `System.Net.HttpWebRequest.AllowWriteStreamBuffering` is `false`, `System.Net.HttpWebRequest.ContentLength` is -1, `System.Net.HttpWebRequest.SendChunked` is `false`, and `System.Net.HttpWebRequest.Method` is POST or PUT.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.HttpWebRequest.GetRequestStream` method is called more than once. -or- `System.Net.HttpWebRequest.TransferEncoding` is set to a value and `System.Net.HttpWebRequest.SendChunked` is `false`.</exception>
  /// <exception cref="T:System.NotSupportedException">The request cache validator indicated that the response for this request can be served from the cache; however, requests that write data must not use the cache. This exception can occur if you are using a custom cache validator that is incorrectly implemented.</exception>
  /// <exception cref="T:System.Net.WebException">`System.Net.HttpWebRequest.Abort` was previously called. -or- The time-out period for the request expired. -or- An error occurred while processing the request.</exception>
  /// <exception cref="T:System.ObjectDisposedException">In a .NET Compact Framework application, a request stream with zero content length was not obtained and closed correctly. For more information about handling zero content length requests, see Network Programming in the .NET Compact Framework.</exception>
  /// <returns>A `System.IO.Stream` to use to write request data.</returns>
  public Stream GetRequestStream();

  /// <summary>Gets a `System.IO.Stream` object to use to write request data and outputs the `System.Net.TransportContext` associated with the stream.</summary>
  /// <param name="context">The `System.Net.TransportContext` for the `System.IO.Stream`.</param>
  /// <exception cref="T:System.Exception">The `System.Net.HttpWebRequest.GetRequestStream` method was unable to obtain the `System.IO.Stream`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.HttpWebRequest.GetRequestStream` method is called more than once. -or- `System.Net.HttpWebRequest.TransferEncoding` is set to a value and `System.Net.HttpWebRequest.SendChunked` is `false`.</exception>
  /// <exception cref="T:System.NotSupportedException">The request cache validator indicated that the response for this request can be served from the cache; however, requests that write data must not use the cache. This exception can occur if you are using a custom cache validator that is incorrectly implemented.</exception>
  /// <exception cref="T:System.Net.ProtocolViolationException">The `System.Net.HttpWebRequest.Method` property is GET or HEAD. -or- `System.Net.HttpWebRequest.KeepAlive` is `true`, `System.Net.HttpWebRequest.AllowWriteStreamBuffering` is `false`, `System.Net.HttpWebRequest.ContentLength` is -1, `System.Net.HttpWebRequest.SendChunked` is `false`, and `System.Net.HttpWebRequest.Method` is POST or PUT.</exception>
  /// <exception cref="T:System.Net.WebException">`System.Net.HttpWebRequest.Abort` was previously called. -or- The time-out period for the request expired. -or- An error occurred while processing the request.</exception>
  /// <returns>A `System.IO.Stream` to use to write request data.</returns>
  public Stream GetRequestStream(out TransportContext context);

  /// <summary>Returns a response from an Internet resource.</summary>
  /// <exception cref="T:System.InvalidOperationException">The stream is already in use by a previous call to `System.Net.HttpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)`. -or- `System.Net.HttpWebRequest.TransferEncoding` is set to a value and `System.Net.HttpWebRequest.SendChunked` is `false`.</exception>
  /// <exception cref="T:System.Net.ProtocolViolationException">`System.Net.HttpWebRequest.Method` is GET or HEAD, and either `System.Net.HttpWebRequest.ContentLength` is greater or equal to zero or `System.Net.HttpWebRequest.SendChunked` is `true`. -or- `System.Net.HttpWebRequest.KeepAlive` is `true`, `System.Net.HttpWebRequest.AllowWriteStreamBuffering` is `false`, `System.Net.HttpWebRequest.ContentLength` is -1, `System.Net.HttpWebRequest.SendChunked` is `false`, and `System.Net.HttpWebRequest.Method` is POST or PUT. -or- The `System.Net.HttpWebRequest` has an entity body but the `System.Net.HttpWebRequest.GetResponse` method is called without calling the `System.Net.HttpWebRequest.GetRequestStream` method. -or- The `System.Net.HttpWebRequest.ContentLength` is greater than zero, but the application does not write all of the promised data.</exception>
  /// <exception cref="T:System.NotSupportedException">The request cache validator indicated that the response for this request can be served from the cache; however, this request includes data to be sent to the server. Requests that send data must not use the cache. This exception can occur if you are using a custom cache validator that is incorrectly implemented.</exception>
  /// <exception cref="T:System.Net.WebException">`System.Net.HttpWebRequest.Abort` was previously called. -or- The time-out period for the request expired. -or- An error occurred while processing the request.</exception>
  /// <returns>A `System.Net.WebResponse` that contains the response from the Internet resource.</returns>
  public WebResponse GetResponse();
}
