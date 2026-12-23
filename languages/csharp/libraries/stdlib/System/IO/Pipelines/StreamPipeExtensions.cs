using System.IO.Pipelines;

/// <summary>Provides extension methods for `System.IO.Stream` that support read and write operations directly into pipes.</summary>
public class StreamPipeExtensions {

  /// <summary>Asynchronously reads the bytes from the `System.IO.Stream` and writes them to the specified `System.IO.Pipelines.PipeWriter`, using a cancellation token.</summary>
  /// <param name="source">The stream from which the contents of the current stream will be copied.</param>
  /// <param name="destination">The writer to which the contents of the source stream will be copied.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public static Task CopyToAsync(Stream source, PipeWriter destination, CancellationToken cancellationToken = default);
}
