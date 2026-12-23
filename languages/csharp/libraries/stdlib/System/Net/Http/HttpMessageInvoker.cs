using System.Net.Http;

/// <summary>A specialty class that allows applications to call the `System.Net.Http.HttpMessageInvoker.SendAsync(System.Net.Http.HttpRequestMessage,System.Threading.CancellationToken)` method on an HTTP handler chain.</summary>
public class HttpMessageInvoker {

  /// <summary>Initializes an instance of a `System.Net.Http.HttpMessageInvoker` class with a specific `System.Net.Http.HttpMessageHandler`.</summary>
  /// <param name="handler">The `System.Net.Http.HttpMessageHandler` responsible for processing the HTTP response messages.</param>
  public HttpMessageInvoker(HttpMessageHandler handler);

  /// <summary>Initializes an instance of a `System.Net.Http.HttpMessageInvoker` class with a specific `System.Net.Http.HttpMessageHandler`.</summary>
  /// <param name="handler">The `System.Net.Http.HttpMessageHandler` responsible for processing the HTTP response messages.</param>
  /// <param name="disposeHandler">`true` if the inner handler should be disposed of by Dispose(), `false` if you intend to reuse the inner handler.</param>
  public HttpMessageInvoker(HttpMessageHandler handler, bool disposeHandler);

  /// <summary>Releases the unmanaged resources and disposes of the managed resources used by the `System.Net.Http.HttpMessageInvoker`.</summary>
  public void Dispose();

  /// <summary>Sends an HTTP request with the specified request and cancellation token.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <param name="cancellationToken">The cancellation token to cancel operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` was `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">For HTTP/2 and higher or when requesting version upgrade is enabled by `System.Net.Http.HttpVersionPolicy.RequestVersionOrHigher`. -or- If using custom class derived from `System.Net.Http.HttpContent` not overriding `System.Net.Http.HttpContent.SerializeToStream(System.IO.Stream,System.Net.TransportContext,System.Threading.CancellationToken)` method. -or- If using custom `System.Net.Http.HttpMessageHandler` not overriding `System.Net.Http.HttpMessageHandler.Send(System.Net.Http.HttpRequestMessage,System.Threading.CancellationToken)` method.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The HTTP response message.</returns>
  public HttpResponseMessage Send(HttpRequestMessage request, CancellationToken cancellationToken);

  /// <summary>Send an HTTP request as an asynchronous operation.</summary>
  /// <param name="request">The HTTP request message to send.</param>
  /// <param name="cancellationToken">The cancellation token to cancel operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `request` was `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken);
}
