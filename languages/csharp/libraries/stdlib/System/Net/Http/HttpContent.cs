using System.Net.Http;

/// <summary>A base class representing an HTTP entity body and content headers.</summary>
public class HttpContent {

  /// <summary>Gets the HTTP content headers as defined in RFC 2616.</summary>
  /// <returns>The content headers as defined in RFC 2616.</returns>
  public HttpContentHeaders Headers { get; }

  /// <summary>Serializes the HTTP content into a stream of bytes and copies it to `stream`.</summary>
  /// <param name="stream">The target stream.</param>
  /// <param name="context">Information about the transport (for example, the channel binding token). This parameter may be `null`.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `stream` was `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  public void CopyTo(Stream stream, TransportContext context, CancellationToken cancellationToken);

  /// <summary>Serialize the HTTP content into a stream of bytes and copies it to the stream object provided as the `stream` parameter.</summary>
  /// <param name="stream">The target stream.</param>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task CopyToAsync(Stream stream);

  /// <summary>Serialize the HTTP content into a stream of bytes and copies it to the stream object provided as the `stream` parameter.</summary>
  /// <param name="stream">The target stream.</param>
  /// <param name="context">Information about the transport (channel binding token, for example). This parameter may be `null`.</param>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task CopyToAsync(Stream stream, TransportContext context);

  /// <summary>Serialize the HTTP content into a stream of bytes and copies it to the stream object provided as the `stream` parameter.</summary>
  /// <param name="stream">The target stream.</param>
  /// <param name="context">Information about the transport (channel binding token, for example). This parameter may be `null`.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task CopyToAsync(Stream stream, TransportContext context, CancellationToken cancellationToken);

  /// <summary>Serialize the HTTP content into a stream of bytes and copies it to the stream object provided as the `stream` parameter.</summary>
  /// <param name="stream">The target stream.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task CopyToAsync(Stream stream, CancellationToken cancellationToken);

  /// <summary>Releases the unmanaged resources and disposes of the managed resources used by the `System.Net.Http.HttpContent`.</summary>
  public void Dispose();

  /// <summary>Serialize the HTTP content to a memory buffer as an asynchronous operation.</summary>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task LoadIntoBufferAsync();

  /// <summary>Serialize the HTTP content to a memory buffer as an asynchronous operation.</summary>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task LoadIntoBufferAsync(CancellationToken cancellationToken);

  /// <summary>Serialize the HTTP content to a memory buffer as an asynchronous operation.</summary>
  /// <param name="maxBufferSize">The maximum size, in bytes, of the buffer to use.</param>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task LoadIntoBufferAsync(long maxBufferSize);

  /// <summary>Serialize the HTTP content to a memory buffer as an asynchronous operation.</summary>
  /// <param name="maxBufferSize">The maximum size, in bytes, of the buffer to use.</param>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has already been disposed.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task LoadIntoBufferAsync(long maxBufferSize, CancellationToken cancellationToken);

  /// <summary>Serialize the HTTP content to a byte array as an asynchronous operation.</summary>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<byte[]> ReadAsByteArrayAsync();

  /// <summary>Serialize the HTTP content to a byte array as an asynchronous operation.</summary>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<byte[]> ReadAsByteArrayAsync(CancellationToken cancellationToken);

  /// <summary>Serializes the HTTP content and returns a stream that represents the content.</summary>
  /// <returns>The stream that represents the HTTP content.</returns>
  public Stream ReadAsStream();

  /// <summary>Serializes the HTTP content and returns a stream that represents the content.</summary>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The stream that represents the HTTP content.</returns>
  public Stream ReadAsStream(CancellationToken cancellationToken);

  /// <summary>Serialize the HTTP content and return a stream that represents the content as an asynchronous operation.</summary>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<Stream> ReadAsStreamAsync();

  /// <summary>Serialize the HTTP content and return a stream that represents the content as an asynchronous operation.</summary>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<Stream> ReadAsStreamAsync(CancellationToken cancellationToken);

  /// <summary>Serialize the HTTP content to a string as an asynchronous operation.</summary>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<string> ReadAsStringAsync();

  /// <summary>Serialize the HTTP content to a string as an asynchronous operation.</summary>
  /// <param name="cancellationToken">The cancellation token to cancel the operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task<string> ReadAsStringAsync(CancellationToken cancellationToken);
}
