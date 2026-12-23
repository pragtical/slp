using System.Runtime.CompilerServices;

/// <summary>Provides an awaitable async enumerable that enables cancelable iteration and configured awaits.</summary>
public struct ConfiguredCancelableAsyncEnumerable<T> {

  /// <summary>Configures how awaits on the tasks returned from an async iteration will be performed.</summary>
  /// <param name="continueOnCapturedContext">Whether to capture and marshal back to the current context.</param>
  /// <returns>The configured enumerable.</returns>
  public ConfiguredCancelableAsyncEnumerable<T> ConfigureAwait(bool continueOnCapturedContext);

  /// <summary>Returns an enumerator that iterates asynchronously through collections that enables cancelable iteration and configured awaits.</summary>
  /// <returns>An enumerator for the `System.Runtime.CompilerServices.ConfiguredCancelableAsyncEnumerable` class.</returns>
  public Enumerator<T> GetAsyncEnumerator();

  /// <summary>Sets the `System.Threading.CancellationToken` to be passed to `System.Collections.Generic.IAsyncEnumerable.GetAsyncEnumerator(System.Threading.CancellationToken)` when iterating.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to use.</param>
  /// <returns>The configured enumerable.</returns>
  public ConfiguredCancelableAsyncEnumerable<T> WithCancellation(CancellationToken cancellationToken);

  /// <summary>Provides an awaitable async enumerator that enables cancelable iteration and configured awaits.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources asynchronously.</summary>
    /// <returns>A task that represents the asynchronous dispose operation.</returns>
    public ConfiguredValueTaskAwaitable DisposeAsync();

    /// <summary>Advances the enumerator asynchronously to the next element of the collection.</summary>
    /// <returns>A `System.Runtime.CompilerServices.ConfiguredValueTaskAwaitable` that will complete with a result of `true` if the enumerator was successfully advanced to the next element, or `false` if the enumerator has passed the end of the collection.</returns>
    public ConfiguredValueTaskAwaitable<bool> MoveNextAsync();
  }
}
