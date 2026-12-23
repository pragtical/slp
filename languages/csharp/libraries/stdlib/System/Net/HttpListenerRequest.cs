using System.Net;

/// <summary>Describes an incoming HTTP request to an `System.Net.HttpListener` object. This class cannot be inherited.</summary>
public class HttpListenerRequest {

  /// <summary>Gets the MIME types accepted by the client.</summary>
  /// <returns>A `System.String` array that contains the type names specified in the request's `Accept` header or `null` if the client request did not include an `Accept` header.</returns>
  public string[] AcceptTypes { get; }

  /// <summary>Gets an error code that identifies a problem with the `System.Security.Cryptography.X509Certificates.X509Certificate` provided by the client.</summary>
  /// <exception cref="T:System.InvalidOperationException">The client certificate has not been initialized yet by a call to the `System.Net.HttpListenerRequest.BeginGetClientCertificate(System.AsyncCallback,System.Object)` or `System.Net.HttpListenerRequest.GetClientCertificate` methods -or - The operation is still in progress.</exception>
  /// <returns>An `System.Int32` value that contains a Windows error code.</returns>
  public int ClientCertificateError { get; }

  /// <summary>Gets the content encoding that can be used with data sent with the request.</summary>
  /// <returns>An `System.Text.Encoding` object suitable for use with the data in the `System.Net.HttpListenerRequest.InputStream` property.</returns>
  public Encoding ContentEncoding { get; }

  /// <summary>Gets the length of the body data included in the request.</summary>
  /// <returns>The value from the request's `Content-Length` header. This value is -1 if the content length is not known.</returns>
  public long ContentLength64 { get; }

  /// <summary>Gets the MIME type of the body data included in the request.</summary>
  /// <returns>A `System.String` that contains the text of the request's `Content-Type` header.</returns>
  public string ContentType { get; }

  /// <summary>Gets the cookies sent with the request.</summary>
  /// <returns>A `System.Net.CookieCollection` that contains cookies that accompany the request. This property returns an empty collection if the request does not contain cookies.</returns>
  public CookieCollection Cookies { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the request has associated body data.</summary>
  /// <returns>`true` if the request has associated body data; otherwise, `false`.</returns>
  public bool HasEntityBody { get; }

  /// <summary>Gets the collection of header name/value pairs sent in the request.</summary>
  /// <returns>A `System.Net.WebHeaderCollection` that contains the HTTP headers included in the request.</returns>
  public NameValueCollection Headers { get; }

  /// <summary>Gets the HTTP method specified by the client.</summary>
  /// <returns>A `System.String` that contains the method used in the request.</returns>
  public string HttpMethod { get; }

  /// <summary>Gets a stream that contains the body data sent by the client.</summary>
  /// <returns>A readable `System.IO.Stream` object that contains the bytes sent by the client in the body of the request. This property returns `System.IO.Stream.Null` if no data is sent with the request.</returns>
  public Stream InputStream { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the client sending this request is authenticated.</summary>
  /// <returns>`true` if the client was authenticated; otherwise, `false`.</returns>
  public bool IsAuthenticated { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the request is sent from the local computer.</summary>
  /// <returns>`true` if the request originated on the same computer as the `System.Net.HttpListener` object that provided the request; otherwise, `false`.</returns>
  public bool IsLocal { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the TCP connection used to send the request is using the Secure Sockets Layer (SSL) protocol.</summary>
  /// <returns>`true` if the TCP connection is using SSL; otherwise, `false`.</returns>
  public bool IsSecureConnection { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the TCP connection was a WebSocket request.</summary>
  /// <returns>Returns `System.Boolean`. `true` if the TCP connection is a WebSocket request; otherwise, `false`.</returns>
  public bool IsWebSocketRequest { get; }

  /// <summary>Gets a `System.Boolean` value that indicates whether the client requests a persistent connection.</summary>
  /// <returns>`true` if the connection should be kept open; otherwise, `false`.</returns>
  public bool KeepAlive { get; }

  /// <summary>Gets the server IP address and port number to which the request is directed.</summary>
  /// <returns>An `System.Net.IPEndPoint` that represents the IP address that the request is sent to.</returns>
  public IPEndPoint LocalEndPoint { get; }

  /// <summary>Gets the HTTP version used by the requesting client.</summary>
  /// <returns>A `System.Version` that identifies the client's version of HTTP.</returns>
  public Version ProtocolVersion { get; }

  /// <summary>Gets the query string included in the request.</summary>
  /// <returns>A `System.Collections.Specialized.NameValueCollection` object that contains the query data included in the request `System.Net.HttpListenerRequest.Url`.</returns>
  public NameValueCollection QueryString { get; }

  /// <summary>Gets the URL information (without the host and port) requested by the client.</summary>
  /// <returns>A `System.String` that contains the raw URL for this request.</returns>
  public string RawUrl { get; }

  /// <summary>Gets the client IP address and port number from which the request originated.</summary>
  /// <returns>An `System.Net.IPEndPoint` that represents the IP address and port number from which the request originated.</returns>
  public IPEndPoint RemoteEndPoint { get; }

  /// <summary>Gets the request identifier of the incoming HTTP request.</summary>
  /// <returns>A `System.Guid` object that contains the identifier of the HTTP request.</returns>
  public Guid RequestTraceIdentifier { get; }

  /// <summary>Gets the Service Provider Name (SPN) that the client sent on the request.</summary>
  /// <returns>A `System.String` that contains the SPN the client sent on the request.</returns>
  public string ServiceName { get; }

  /// <summary>Gets the `System.Net.TransportContext` for the client request.</summary>
  /// <returns>A `System.Net.TransportContext` object for the client request.</returns>
  public TransportContext TransportContext { get; }

  /// <summary>Gets the `System.Uri` object requested by the client.</summary>
  /// <returns>A `System.Uri` object that identifies the resource requested by the client.</returns>
  public Uri Url { get; }

  /// <summary>Gets the Uniform Resource Identifier (URI) of the resource that referred the client to the server.</summary>
  /// <returns>A `System.Uri` object that contains the text of the request's `System.Net.HttpRequestHeader.Referer` header, or `null` if the header was not included in the request.</returns>
  public Uri UrlReferrer { get; }

  /// <summary>Gets the user agent presented by the client.</summary>
  /// <returns>A `System.String` object that contains the text of the request's `User-Agent` header.</returns>
  public string UserAgent { get; }

  /// <summary>Gets the server IP address and port number to which the request is directed.</summary>
  /// <returns>A `System.String` that contains the host address information.</returns>
  public string UserHostAddress { get; }

  /// <summary>Gets the DNS name and, if provided, the port number specified by the client.</summary>
  /// <returns>A `System.String` value that contains the text of the request's `Host` header.</returns>
  public string UserHostName { get; }

  /// <summary>Gets the natural languages that are preferred for the response.</summary>
  /// <returns>A `System.String` array that contains the languages specified in the request's `System.Net.HttpRequestHeader.AcceptLanguage` header or `null` if the client request did not include an `System.Net.HttpRequestHeader.AcceptLanguage` header.</returns>
  public string[] UserLanguages { get; }

  /// <summary>Begins an asynchronous request for the client's X.509 v.3 certificate.</summary>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the operation. This object is passed to the callback delegate when the operation completes.</param>
  /// <returns>An `System.IAsyncResult` that indicates the status of the operation.</returns>
  public IAsyncResult BeginGetClientCertificate(AsyncCallback requestCallback, object state);

  /// <summary>Ends an asynchronous request for the client's X.509 v.3 certificate.</summary>
  /// <param name="asyncResult">The pending request for the certificate.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not obtained by calling `System.Net.HttpListenerRequest.BeginGetClientCertificate(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This method was already called for the operation identified by `asyncResult`.</exception>
  /// <returns>The `System.IAsyncResult` object that is returned when the operation started.</returns>
  public X509Certificate2 EndGetClientCertificate(IAsyncResult asyncResult);

  /// <summary>Retrieves the client's X.509 v.3 certificate.</summary>
  /// <exception cref="T:System.InvalidOperationException">A call to this method to retrieve the client's X.509 v.3 certificate is in progress and therefore another call to this method cannot be made.</exception>
  /// <returns>A `System.Security.Cryptography.X509Certificates` object that contains the client's X.509 v.3 certificate.</returns>
  public X509Certificate2 GetClientCertificate();

  /// <summary>Retrieves the client's X.509 v.3 certificate as an asynchronous operation.</summary>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Security.Cryptography.X509Certificates` object that contains the client's X.509 v.3 certificate.</returns>
  public Task<X509Certificate2> GetClientCertificateAsync();
}
