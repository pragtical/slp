using System.Net;

/// <summary>Provides a file system implementation of the `System.Net.WebRequest` class.</summary>
public class FileWebRequest : WebRequest {

  /// <summary>Gets or sets the name of the connection group for the request. This property is reserved for future use.</summary>
  /// <returns>The name of the connection group for the request.</returns>
  public string ConnectionGroupName { get; set; }

  /// <summary>Gets or sets the content length of the data being sent.</summary>
  /// <exception cref="T:System.ArgumentException">`System.Net.FileWebRequest.ContentLength` is less than 0.</exception>
  /// <returns>The number of bytes of request data being sent.</returns>
  public long ContentLength { get; set; }

  /// <summary>Gets or sets the content type of the data being sent. This property is reserved for future use.</summary>
  /// <returns>The content type of the data being sent.</returns>
  public string ContentType { get; set; }

  /// <summary>Gets or sets the credentials that are associated with this request. This property is reserved for future use.</summary>
  /// <returns>An `System.Net.ICredentials` that contains the authentication credentials that are associated with this request. The default is `null`.</returns>
  public ICredentials Credentials { get; set; }

  /// <summary>Gets a collection of the name/value pairs that are associated with the request. This property is reserved for future use.</summary>
  /// <returns>A `System.Net.WebHeaderCollection` that contains header name/value pairs associated with this request.</returns>
  public WebHeaderCollection Headers { get; }

  /// <summary>Gets or sets the protocol method used for the request. This property is reserved for future use.</summary>
  /// <exception cref="T:System.ArgumentException">The method is invalid. -or- The method is not supported. -or- Multiple methods were specified.</exception>
  /// <returns>The protocol method to use in this request.</returns>
  public string Method { get; set; }

  /// <summary>Gets or sets a value that indicates whether to preauthenticate a request. This property is reserved for future use.</summary>
  /// <returns>`true` to preauthenticate; otherwise, `false`.</returns>
  public bool PreAuthenticate { get; set; }

  /// <summary>Gets or sets the network proxy to use for this request. This property is reserved for future use.</summary>
  /// <returns>An `System.Net.IWebProxy` that indicates the network proxy to use for this request.</returns>
  public IWebProxy Proxy { get; set; }

  /// <summary>Gets the Uniform Resource Identifier (URI) of the request.</summary>
  /// <returns>A `System.Uri` that contains the URI of the request.</returns>
  public Uri RequestUri { get; }

  /// <summary>Gets or sets the length of time until the request times out.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified is less than or equal to zero and is not `System.Threading.Timeout.Infinite`.</exception>
  /// <returns>The time, in milliseconds, until the request times out, or the value `System.Threading.Timeout.Infinite` to indicate that the request does not time out.</returns>
  public int Timeout { get; set; }

  /// <summary>Always throws a `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">Default credentials are not supported for file Uniform Resource Identifiers (URIs).</exception>
  /// <returns>Always throws a `System.NotSupportedException`.</returns>
  public bool UseDefaultCredentials { get; set; }

  /// <summary>Cancels a request to an Internet resource.</summary>
  public void Abort();

  /// <summary>Begins an asynchronous request for a `System.IO.Stream` object to use to write data.</summary>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.Net.ProtocolViolationException">The `System.Net.FileWebRequest.Method` property is `GET` and the application writes to the stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is being used by a previous call to `System.Net.FileWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.ApplicationException">No write stream is available.</exception>
  /// <exception cref="T:System.Net.WebException">The `System.Net.FileWebRequest` was aborted.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous request.</returns>
  public IAsyncResult BeginGetRequestStream(AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous request for a file system resource.</summary>
  /// <param name="callback">The `System.AsyncCallback` delegate.</param>
  /// <param name="state">An object that contains state information for this request.</param>
  /// <exception cref="T:System.InvalidOperationException">The stream is already in use by a previous call to `System.Net.FileWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.Net.WebException">The `System.Net.FileWebRequest` was aborted.</exception>
  /// <returns>An `System.IAsyncResult` that references the asynchronous request.</returns>
  public IAsyncResult BeginGetResponse(AsyncCallback callback, object state);

  /// <summary>Ends an asynchronous request for a `System.IO.Stream` instance that the application uses to write data.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that references the pending request for a stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <returns>A `System.IO.Stream` object that the application uses to write data.</returns>
  public Stream EndGetRequestStream(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous request for a file system resource.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` that references the pending request for a response.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <returns>A `System.Net.WebResponse` that contains the response from the file system resource.</returns>
  public WebResponse EndGetResponse(IAsyncResult asyncResult);

  /// <summary>Returns a `System.IO.Stream` object for writing data to the file system resource.</summary>
  /// <exception cref="T:System.Net.WebException">The request times out.</exception>
  /// <returns>A `System.IO.Stream` for writing data to the file system resource.</returns>
  public Stream GetRequestStream();

  /// <summary>Returns a stream for writing data to the file system resource as an asynchronous operation.</summary>
  /// <exception cref="T:System.InvalidOperationException">The stream is being used by a previous call to `System.Net.FileWebRequest.BeginGetRequestStream(System.AsyncCallback,System.Object)`. -or- The stream already received a response previous to your request.</exception>
  /// <exception cref="T:System.Net.ProtocolViolationException">The `System.Net.FileWebRequest.Method` property is GET or HEAD.</exception>
  /// <exception cref="T:System.Net.WebException">The `System.Net.FileWebRequest` was aborted.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<Stream> GetRequestStreamAsync();

  /// <summary>Returns a response to a file system request.</summary>
  /// <exception cref="T:System.Net.WebException">The request timed out.</exception>
  /// <returns>A `System.Net.WebResponse` that contains the response from the file system resource.</returns>
  public WebResponse GetResponse();

  /// <summary>Returns a response to a file system request as an asynchronous operation.</summary>
  /// <exception cref="T:System.InvalidOperationException">The stream is already in use by a previous call to `System.Net.FileWebRequest.BeginGetResponse(System.AsyncCallback,System.Object)`.</exception>
  /// <exception cref="T:System.Net.WebException">The `System.Net.FileWebRequest` was aborted.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<WebResponse> GetResponseAsync();
}
