using System.Net;

/// <summary>Implements a File Transfer Protocol (FTP) client.</summary>
public class FtpWebRequest : WebRequest {

  /// <summary>Gets or sets the certificates used for establishing an encrypted connection to the FTP server.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509CertificateCollection` object that contains the client certificates.</returns>
  public X509CertificateCollection ClientCertificates { get; set; }

  /// <summary>Gets or sets the name of the connection group that contains the service point used to send the current request.</summary>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <returns>A `System.String` value that contains a connection group name.</returns>
  public string ConnectionGroupName { get; set; }

  /// <summary>Gets or sets a value that is ignored by the `System.Net.FtpWebRequest` class.</summary>
  /// <returns>An `System.Int64` value that should be ignored.</returns>
  public long ContentLength { get; set; }

  /// <summary>Gets or sets a byte offset into the file being downloaded by this request.</summary>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for this property is less than zero.</exception>
  /// <returns>An `System.Int64` instance that specifies the file offset, in bytes. The default value is zero.</returns>
  public long ContentOffset { get; set; }

  /// <summary>Always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">Content type information is not supported for FTP.</exception>
  /// <returns>Always throws a `System.NotSupportedException`.</returns>
  public string ContentType { get; set; }

  /// <summary>Gets or sets the credentials used to communicate with the FTP server.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value specified for a set operation is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An `System.Net.ICredentials` of a type other than `System.Net.NetworkCredential` was specified for a set operation.</exception>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <returns>An `System.Net.ICredentials` instance; otherwise, `null` if the property has not been set.</returns>
  public ICredentials Credentials { get; set; }

  /// <summary>Defines the default cache policy for all FTP requests.</summary>
  /// <exception cref="T:System.ArgumentNullException">The caller tried to set this property to `null`.</exception>
  /// <returns>A `System.Net.Cache.RequestCachePolicy` that defines the cache policy for FTP requests.</returns>
  public static RequestCachePolicy DefaultCachePolicy { get; set; }

  /// <summary>Gets or sets a `System.Boolean` that specifies that an SSL connection should be used.</summary>
  /// <exception cref="T:System.InvalidOperationException">The connection to the FTP server has already been established.</exception>
  /// <returns>`true` if control and data transmissions are encrypted; otherwise, `false`. The default value is `false`.</returns>
  public bool EnableSsl { get; set; }

  /// <summary>Gets an empty `System.Net.WebHeaderCollection` object.</summary>
  /// <returns>An empty `System.Net.WebHeaderCollection` object.</returns>
  public WebHeaderCollection Headers { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether the control connection to the FTP server is closed after the request completes.</summary>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <returns>`true` if the connection to the server should not be destroyed; otherwise, `false`. The default value is `true`.</returns>
  public bool KeepAlive { get; set; }

  /// <summary>Gets or sets the command to send to the FTP server.</summary>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <exception cref="T:System.ArgumentException">The method is invalid. -or- The method is not supported. -or- Multiple methods were specified.</exception>
  /// <returns>A `System.String` value that contains the FTP command to send to the server. The default value is `System.Net.WebRequestMethods.Ftp.DownloadFile`.</returns>
  public string Method { get; set; }

  /// <summary>Always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">Preauthentication is not supported for FTP.</exception>
  /// <returns>Always throws a `System.NotSupportedException`.</returns>
  public bool PreAuthenticate { get; set; }

  /// <summary>Gets or sets the proxy used to communicate with the FTP server.</summary>
  /// <exception cref="T:System.ArgumentNullException">This property cannot be set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <returns>An `System.Net.IWebProxy` instance responsible for communicating with the FTP server. On .NET Core, its value is `null`.</returns>
  public IWebProxy Proxy { get; set; }

  /// <summary>Gets or sets a time-out when reading from or writing to a stream.</summary>
  /// <exception cref="T:System.InvalidOperationException">The request has already been sent.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is less than or equal to zero and is not equal to `System.Threading.Timeout.Infinite`.</exception>
  /// <returns>The number of milliseconds before the reading or writing times out. The default value is 300,000 milliseconds (5 minutes).</returns>
  public int ReadWriteTimeout { get; set; }

  /// <summary>Gets or sets the new name of a file being renamed.</summary>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation is `null` or an empty string.</exception>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <returns>The new name of the file being renamed.</returns>
  public string RenameTo { get; set; }

  /// <summary>Gets the URI requested by this instance.</summary>
  /// <returns>A `System.Uri` instance that identifies a resource that is accessed using the File Transfer Protocol.</returns>
  public Uri RequestUri { get; }

  /// <summary>Gets the `System.Net.ServicePoint` object used to connect to the FTP server.</summary>
  /// <returns>A `System.Net.ServicePoint` object that can be used to customize connection behavior.</returns>
  public ServicePoint ServicePoint { get; }

  /// <summary>Gets or sets the number of milliseconds to wait for a request.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than zero and is not `System.Threading.Timeout.Infinite`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <returns>An `System.Int32` value that contains the number of milliseconds to wait before a request times out. The default value is `System.Threading.Timeout.Infinite`.</returns>
  public int Timeout { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies the data type for file transfers.</summary>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <returns>`true` to indicate to the server that the data to be transferred is binary; `false` to indicate that the data is text. The default value is `true`.</returns>
  public bool UseBinary { get; set; }

  /// <summary>Always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">Default credentials are not supported for FTP.</exception>
  /// <returns>Always throws a `System.NotSupportedException`.</returns>
  public bool UseDefaultCredentials { get; set; }

  /// <summary>Gets or sets the behavior of a client application's data transfer process.</summary>
  /// <exception cref="T:System.InvalidOperationException">A new value was specified for this property for a request that is already in progress.</exception>
  /// <returns>`false` if the client application's data transfer process listens for a connection on the data port; otherwise, `true` if the client should initiate a connection on the data port. The default value is `true`.</returns>
  public bool UsePassive { get; set; }

  /// <summary>Terminates an asynchronous FTP operation.</summary>
  public void Abort();

  /// <summary>Begins asynchronously opening a request's content stream for writing.</summary>
  /// <param name="callback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the operation. This object is passed to the `callback` delegate when the operation completes.</param>
  /// <exception cref="T:System.InvalidOperationException">A previous call to this method or `System.Net.FtpWebRequest.GetRequestStream` has not yet completed.</exception>
  /// <exception cref="T:System.Net.WebException">A connection to the FTP server could not be established.</exception>
  /// <exception cref="T:System.Net.ProtocolViolationException">The `System.Net.FtpWebRequest.Method` property is not set to `System.Net.WebRequestMethods.Ftp.UploadFile`.</exception>
  /// <returns>An `System.IAsyncResult` instance that indicates the status of the operation.</returns>
  public IAsyncResult BeginGetRequestStream(AsyncCallback callback, object state);

  /// <summary>Begins sending a request and receiving a response from an FTP server asynchronously.</summary>
  /// <param name="callback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the operation. This object is passed to the `callback` delegate when the operation completes.</param>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.FtpWebRequest.GetResponse` or `System.Net.FtpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)` has already been called for this instance.</exception>
  /// <returns>An `System.IAsyncResult` instance that indicates the status of the operation.</returns>
  public IAsyncResult BeginGetResponse(AsyncCallback callback, object state);

  /// <summary>Ends a pending asynchronous operation started with `System.Net.FtpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` object that was returned when the operation started.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not obtained by calling `System.Net.FtpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This method was already called for the operation identified by `asyncResult`.</exception>
  /// <returns>A writable `System.IO.Stream` instance associated with this instance.</returns>
  public Stream EndGetRequestStream(IAsyncResult asyncResult);

  /// <summary>Ends a pending asynchronous operation started with `System.Net.FtpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)`.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` that was returned when the operation started.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not obtained by calling `System.Net.FtpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This method was already called for the operation identified by `asyncResult`.</exception>
  /// <exception cref="T:System.Net.WebException">An error occurred using an HTTP proxy.</exception>
  /// <returns>A `System.Net.WebResponse` reference that contains an `System.Net.FtpWebResponse` instance. This object contains the FTP server's response to the request.</returns>
  public WebResponse EndGetResponse(IAsyncResult asyncResult);

  /// <summary>Retrieves the stream used to upload data to an FTP server.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.FtpWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)` has been called and has not completed. -or- An HTTP proxy is enabled, and you attempted to use an FTP command other than `System.Net.WebRequestMethods.Ftp.DownloadFile`, `System.Net.WebRequestMethods.Ftp.ListDirectory`, or `System.Net.WebRequestMethods.Ftp.ListDirectoryDetails`.</exception>
  /// <exception cref="T:System.Net.WebException">A connection to the FTP server could not be established.</exception>
  /// <exception cref="T:System.Net.ProtocolViolationException">The `System.Net.FtpWebRequest.Method` property is not set to `System.Net.WebRequestMethods.Ftp.UploadFile` or `System.Net.WebRequestMethods.Ftp.AppendFile`.</exception>
  /// <returns>A writable `System.IO.Stream` instance used to store data to be sent to the server by the current request.</returns>
  public Stream GetRequestStream();

  /// <summary>Returns the FTP server response.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Net.FtpWebRequest.GetResponse` or `System.Net.FtpWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)` has already been called for this instance. -or- An HTTP proxy is enabled, and you attempted to use an FTP command other than `System.Net.WebRequestMethods.Ftp.DownloadFile`, `System.Net.WebRequestMethods.Ftp.ListDirectory`, or `System.Net.WebRequestMethods.Ftp.ListDirectoryDetails`.</exception>
  /// <exception cref="T:System.Net.WebException">`System.Net.FtpWebRequest.EnableSsl` is set to `true`, but the server does not support this feature. -or- A `System.Net.FtpWebRequest.Timeout` was specified and the timeout has expired.</exception>
  /// <returns>A `System.Net.WebResponse` reference that contains an `System.Net.FtpWebResponse` instance. This object contains the FTP server's response to the request.</returns>
  public WebResponse GetResponse();
}
