using System.Net.Http;

/// <summary>Provides a class for sending HTTP requests and receiving HTTP responses from a resource identified by a URI.</summary>
public class HttpClient : HttpMessageInvoker {

  /// <summary>Gets or sets the base address of Uniform Resource Identifier (URI) of the Internet resource used when sending requests.</summary>
  /// <exception cref="T:System.ArgumentException">The `System.Uri` specified is not an absolute URI.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Http.HttpClient` instance has already started one or more requests.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Http.HttpClient` instance has already been disposed.</exception>
  /// <returns>The base address of Uniform Resource Identifier (URI) of the Internet resource used when sending requests.</returns>
  public Uri BaseAddress { get; set; }

  /// <summary>Gets or sets the global HTTP proxy.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value passed cannot be `null`.</exception>
  /// <returns>A proxy used by every HTTP request.</returns>
  public static IWebProxy DefaultProxy { get; set; }

  /// <summary>Gets the headers which should be sent with each request.</summary>
  /// <returns>The headers which should be sent with each request.</returns>
  public HttpRequestHeaders DefaultRequestHeaders { get; }

  /// <summary>Gets or sets the default HTTP version used on subsequent requests made by this `System.Net.Http.HttpClient` instance.</summary>
  /// <exception cref="T:System.ArgumentNullException">In a set operation, `DefaultRequestVersion` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Http.HttpClient` instance has already started one or more requests.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Http.HttpClient` instance has already been disposed.</exception>
  /// <returns>The default version to use for any requests made with this `System.Net.Http.HttpClient` instance.</returns>
  public Version DefaultRequestVersion { get; set; }

  /// <summary>Gets or sets the default version policy for implicitly created requests in convenience methods, for example, `System.Net.Http.HttpClient.GetAsync(System.String)` and `System.Net.Http.HttpClient.PostAsync(System.String,System.Net.Http.HttpContent)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.Http.HttpClient` instance has already started one or more requests.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.Http.HttpClient` instance has already been disposed.</exception>
  /// <returns>The HttpVersionPolicy used when the HTTP connection is established.</returns>
  public HttpVersionPolicy DefaultVersionPolicy { get; set; }

  /// <summary>Gets or sets the maximum number of bytes to buffer when reading the response content.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The size specified is less than or equal to zero -or- The size specified is greater than the maximum allowed buffer size.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The maximum number of bytes to buffer when reading the response content. The default value for this property is 2 gigabytes.</returns>
  public long MaxResponseContentBufferSize { get; set; }

  /// <summary>Gets or sets the timespan to wait before the request times out.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The timeout specified is less than or equal to zero and is not `System.Threading.Timeout.InfiniteTimeSpan` -or- The timeout specified is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.InvalidOperationException">An operation has already been started on the current instance.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has been disposed.</exception>
  /// <returns>The timespan to wait before the request times out.</returns>
  public TimeSpan Timeout { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpClient` class using a `System.Net.Http.HttpClientHandler` that is disposed when this instance is disposed.</summary>
  public HttpClient();

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpClient` class with the specified handler. The handler is disposed when this instance is disposed.</summary>
  /// <param name="handler">The HTTP handler stack to use for sending requests.</param>
  /// <exception cref="T:System.ArgumentNullException">The `handler` is `null`.</exception>
  public HttpClient(HttpMessageHandler handler);

  /// <summary>Initializes a new instance of the `System.Net.Http.HttpClient` class with the provided handler, and specifies whether that handler should be disposed when this instance is disposed.</summary>
  /// <param name="handler">The `System.Net.Http.HttpMessageHandler` responsible for processing the HTTP response messages.</param>
  /// <param name="disposeHandler">`true` if the inner handler should be disposed of by HttpClient.Dispose; `false` if you intend to reuse the inner handler.</param>
  /// <exception cref="T:System.ArgumentNullException">The `handler` is `null`.</exception>
  public HttpClient(HttpMessageHandler handler, bool disposeHandler);

  /// <summary>Cancel all pending requests on this instance.</summary>
  public void CancelPendingRequests();

  /// <summary>Send a DELETE request to the specified URI as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance. -or- The `requestUri` is not an absolute URI. -or- `System.Net.Http.HttpClient.BaseAddress` is not set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`. -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> DeleteAsync(string requestUri);

  /// <summary>Send a DELETE request to the specified URI with a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance. -or- The `requestUri` is not an absolute URI. -or- `System.Net.Http.HttpClient.BaseAddress` is not set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> DeleteAsync(string requestUri, CancellationToken cancellationToken);

  /// <summary>Send a DELETE request to the specified URI as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance. -or- The `requestUri` is not an absolute URI. -or- `System.Net.Http.HttpClient.BaseAddress` is not set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> DeleteAsync(Uri requestUri);

  /// <summary>Send a DELETE request to the specified URI with a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance. -or- The `requestUri` is not an absolute URI. -or- `System.Net.Http.HttpClient.BaseAddress` is not set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> DeleteAsync(Uri requestUri, CancellationToken cancellationToken);

  /// <summary>Send a GET request to the specified URI as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> GetAsync(string requestUri);

  /// <summary>Send a GET request to the specified URI with an HTTP completion option as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="completionOption">An HTTP completion option value that indicates when the operation should be considered completed.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an underlying issue such as network connectivity, DNS failure, server certificate validation or timeout.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> GetAsync(string requestUri, HttpCompletionOption completionOption);

  /// <summary>Send a GET request to the specified URI with an HTTP completion option and a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="completionOption">An HTTP completion option value that indicates when the operation should be considered completed.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> GetAsync(string requestUri, HttpCompletionOption completionOption, CancellationToken cancellationToken);

  /// <summary>Send a GET request to the specified URI with a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> GetAsync(string requestUri, CancellationToken cancellationToken);

  /// <summary>Send a GET request to the specified URI as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> GetAsync(Uri requestUri);

  /// <summary>Send a GET request to the specified URI with an HTTP completion option as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="completionOption">An HTTP completion option value that indicates when the operation should be considered completed.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> GetAsync(Uri requestUri, HttpCompletionOption completionOption);

  /// <summary>Send a GET request to the specified URI with an HTTP completion option and a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="completionOption">An HTTP completion option value that indicates when the operation should be considered completed.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> GetAsync(Uri requestUri, HttpCompletionOption completionOption, CancellationToken cancellationToken);

  /// <summary>Send a GET request to the specified URI with a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">TThe request failed due to an issue getting an HTTP response such as network connectivity, DNS failure or server certificate validation. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> GetAsync(Uri requestUri, CancellationToken cancellationToken);

  /// <summary>Sends a GET request to the specified URI and return the response body as a byte array in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard). -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<byte[]> GetByteArrayAsync(string requestUri);

  /// <summary>Sends a GET request to the specified URI and return the response body as a byte array in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard).</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<byte[]> GetByteArrayAsync(string requestUri, CancellationToken cancellationToken);

  /// <summary>Send a GET request to the specified URI and return the response body as a byte array in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`. -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard). -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<byte[]> GetByteArrayAsync(Uri requestUri);

  /// <summary>Send a GET request to the specified URI and return the response body as a byte array in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard).</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<byte[]> GetByteArrayAsync(Uri requestUri, CancellationToken cancellationToken);

  /// <summary>Send a GET request to the specified URI and return the response body as a stream in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard). -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<Stream> GetStreamAsync(string requestUri);

  /// <summary>Send a GET request to the specified URI and return the response body as a stream in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `requestUri` is `null`.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard).</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<Stream> GetStreamAsync(string requestUri, CancellationToken cancellationToken);

  /// <summary>Send a GET request to the specified URI and return the response body as a stream in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard). -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<Stream> GetStreamAsync(Uri requestUri);

  /// <summary>Send a GET request to the specified URI and return the response body as a stream in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `requestUri` is `null`.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard).</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<Stream> GetStreamAsync(Uri requestUri, CancellationToken cancellationToken);

  /// <summary>Send a GET request to the specified URI and return the response body as a string in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard). -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<string> GetStringAsync(string requestUri);

  /// <summary>Send a GET request to the specified URI and return the response body as a string in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `requestUri` is `null`.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard).</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<string> GetStringAsync(string requestUri, CancellationToken cancellationToken);

  /// <summary>Send a GET request to the specified URI and return the response body as a string in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard). -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<string> GetStringAsync(Uri requestUri);

  /// <summary>Send a GET request to the specified URI and return the response body as a string in an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `requestUri` is `null`.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- The response status code was outside of the range of 200-299 (which indicate success according to the standard).</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<string> GetStringAsync(Uri requestUri, CancellationToken cancellationToken);

  /// <summary>Sends a PATCH request to a URI designated as a string as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The request failed due to timeout.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PatchAsync(string requestUri, HttpContent content);

  /// <summary>Sends a PATCH request with a cancellation token to a URI represented as a string as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled or the request failed due to timeout.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PatchAsync(string requestUri, HttpContent content, CancellationToken cancellationToken);

  /// <summary>Sends a PATCH request as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`</exception>
  /// <exception cref="T:System.OperationCanceledException">The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PatchAsync(Uri requestUri, HttpContent content);

  /// <summary>Sends a PATCH request with a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled or the request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PatchAsync(Uri requestUri, HttpContent content, CancellationToken cancellationToken);

  /// <summary>Send a POST request to the specified URI as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PostAsync(string requestUri, HttpContent content);

  /// <summary>Send a POST request with a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PostAsync(string requestUri, HttpContent content, CancellationToken cancellationToken);

  /// <summary>Send a POST request to the specified URI as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PostAsync(Uri requestUri, HttpContent content);

  /// <summary>Send a POST request with a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PostAsync(Uri requestUri, HttpContent content, CancellationToken cancellationToken);

  /// <summary>Send a PUT request to the specified URI as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PutAsync(string requestUri, HttpContent content);

  /// <summary>Send a PUT request with a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.UriFormatException">The provided request URI is not valid relative or absolute URI.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PutAsync(string requestUri, HttpContent content, CancellationToken cancellationToken);

  /// <summary>Send a PUT request to the specified URI as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PutAsync(Uri requestUri, HttpContent content);

  /// <summary>Send a PUT request with a cancellation token as an asynchronous operation.</summary>
  /// <param name="requestUri">The URI the request is sent to.</param>
  /// <param name="content">The HTTP request content sent to the server.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `requestUri` is not an absolute URI and `System.Net.Http.HttpClient.BaseAddress` isn't set.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> PutAsync(Uri requestUri, HttpContent content, CancellationToken cancellationToken);

  /// <summary>Sends an HTTP request with the specified request.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The HTTP version is 2.0 or higher or the version policy is set to `System.Net.Http.HttpVersionPolicy.RequestVersionOrHigher`. -or- The custom class derived from `System.Net.Http.HttpContent` does not override the `System.Net.Http.HttpContent.SerializeToStream(System.IO.Stream,System.Net.TransportContext,System.Threading.CancellationToken)` method. -or- The custom `System.Net.Http.HttpMessageHandler` does not override the `System.Net.Http.HttpMessageHandler.Send(System.Net.Http.HttpRequestMessage,System.Threading.CancellationToken)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`.</exception>
  /// <exception cref="T:System.OperationCanceledException">If the `System.OperationCanceledException` exception nests the `System.TimeoutException`: The request failed due to timeout.</exception>
  /// <returns>An HTTP response message.</returns>
  public HttpResponseMessage Send(HttpRequestMessage request);

  /// <summary>Sends an HTTP request.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <param name="completionOption">One of the enumeration values that specifies when the operation should complete (as soon as a response is available or after reading the response content).</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The HTTP version is 2.0 or higher or the version policy is set to `System.Net.Http.HttpVersionPolicy.RequestVersionOrHigher`. -or- The custom class derived from `System.Net.Http.HttpContent` does not override the `System.Net.Http.HttpContent.SerializeToStream(System.IO.Stream,System.Net.TransportContext,System.Threading.CancellationToken)` method. -or- The custom `System.Net.Http.HttpMessageHandler` does not override the `System.Net.Http.HttpMessageHandler.Send(System.Net.Http.HttpRequestMessage,System.Threading.CancellationToken)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`.</exception>
  /// <exception cref="T:System.OperationCanceledException">If the `System.OperationCanceledException` exception nests the `System.TimeoutException`: The request failed due to timeout.</exception>
  /// <returns>The HTTP response message.</returns>
  public HttpResponseMessage Send(HttpRequestMessage request, HttpCompletionOption completionOption);

  /// <summary>Sends an HTTP request with the specified request, completion option and cancellation token.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <param name="completionOption">One of the enumeration values that specifies when the operation should complete (as soon as a response is available or after reading the response content).</param>
  /// <param name="cancellationToken">The token to cancel the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The HTTP version is 2.0 or higher or the version policy is set to `System.Net.Http.HttpVersionPolicy.RequestVersionOrHigher`. -or- The custom class derived from `System.Net.Http.HttpContent` does not override the `System.Net.Http.HttpContent.SerializeToStream(System.IO.Stream,System.Net.TransportContext,System.Threading.CancellationToken)` method. -or- The custom `System.Net.Http.HttpMessageHandler` does not override the `System.Net.Http.HttpMessageHandler.Send(System.Net.Http.HttpRequestMessage,System.Threading.CancellationToken)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The HTTP response message.</returns>
  public HttpResponseMessage Send(HttpRequestMessage request, HttpCompletionOption completionOption, CancellationToken cancellationToken);

  /// <summary>Sends an HTTP request with the specified request and cancellation token.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <param name="cancellationToken">The token to cancel the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The HTTP version is 2.0 or higher or the version policy is set to `System.Net.Http.HttpVersionPolicy.RequestVersionOrHigher`. -or- The custom class derived from `System.Net.Http.HttpContent` does not override the `System.Net.Http.HttpContent.SerializeToStream(System.IO.Stream,System.Net.TransportContext,System.Threading.CancellationToken)` method. -or- The custom `System.Net.Http.HttpMessageHandler` does not override the `System.Net.Http.HttpMessageHandler.Send(System.Net.Http.HttpRequestMessage,System.Threading.CancellationToken)` method.</exception>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The HTTP response message.</returns>
  public HttpResponseMessage Send(HttpRequestMessage request, CancellationToken cancellationToken);

  /// <summary>Send an HTTP request as an asynchronous operation.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> SendAsync(HttpRequestMessage request);

  /// <summary>Send an HTTP request as an asynchronous operation.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <param name="completionOption">When the operation should complete (as soon as a response is available or after reading the whole response content).</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">.NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, HttpCompletionOption completionOption);

  /// <summary>Send an HTTP request as an asynchronous operation.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <param name="completionOption">When the operation should complete (as soon as a response is available or after reading the whole response content).</param>
  /// <param name="cancellationToken">The cancellation token to cancel operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: the request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, HttpCompletionOption completionOption, CancellationToken cancellationToken);

  /// <summary>Send an HTTP request as an asynchronous operation.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <param name="cancellationToken">The cancellation token to cancel operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The request message was already sent by the `System.Net.Http.HttpClient` instance.</exception>
  /// <exception cref="T:System.Net.Http.HttpRequestException">The request failed due to an issue getting a valid HTTP response, such as network connectivity failure, DNS failure, server certificate validation error, or invalid server response. On .NET 8 and later versions, the reason is indicated by `System.Net.Http.HttpRequestException.HttpRequestError` -or- .NET Framework only: The request timed out.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task. -or- .NET Core and .NET 5 and later only: The request failed due to timeout.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken);
}
