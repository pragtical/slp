using System.Threading.Tasks;

/// <summary>Provides a set of static methods for configuring `System.Threading.Tasks.Task`-related behaviors on asynchronous enumerables and disposables.</summary>
public class TaskAsyncEnumerableExtensions {

  /// <summary>Configures how awaits on the tasks returned from an async disposable will be performed.</summary>
  /// <param name="source">The source async disposable.</param>
  /// <param name="continueOnCapturedContext">Whether to capture and marshal back to the current context.</param>
  /// <returns>The configured async disposable.</returns>
  public static ConfiguredAsyncDisposable ConfigureAwait(IAsyncDisposable source, bool continueOnCapturedContext);

  /// <summary>Configures how awaits on the tasks returned from an async iteration will be performed.</summary>
  /// <param name="source">The source enumerable being iterated.</param>
  /// <param name="continueOnCapturedContext">Whether to capture and marshal back to the current context.</param>
  /// <returns>The configured enumerable.</returns>
  public static ConfiguredCancelableAsyncEnumerable<T> ConfigureAwait<T>(IAsyncEnumerable<T> source, bool continueOnCapturedContext);

  /// <summary>Converts an `System.Collections.Generic.IAsyncEnumerable` instance into an `System.Collections.Generic.IEnumerable` that enumerates elements in a blocking manner.</summary>
  /// <param name="source">The source enumerable being iterated.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to use.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` instance that enumerates the source `System.Collections.Generic.IAsyncEnumerable` in a blocking manner.</returns>
  public static IEnumerable<T> ToBlockingEnumerable<T>(IAsyncEnumerable<T> source, CancellationToken cancellationToken = default);

  /// <summary>Sets the `System.Threading.CancellationToken` to be passed to `System.Collections.Generic.IAsyncEnumerable.GetAsyncEnumerator(System.Threading.CancellationToken)` when iterating.</summary>
  /// <param name="source">The source enumerable being iterated.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to use.</param>
  /// <returns>The configured enumerable.</returns>
  public static ConfiguredCancelableAsyncEnumerable<T> WithCancellation<T>(IAsyncEnumerable<T> source, CancellationToken cancellationToken);
}
