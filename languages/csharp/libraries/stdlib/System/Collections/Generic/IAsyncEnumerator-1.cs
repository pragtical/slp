using System.Collections.Generic;

/// <summary>Supports a simple asynchronous iteration over a generic collection.</summary>
public interface IAsyncEnumerator<T> {

  /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
  /// <returns>The element in the collection at the current position of the enumerator.</returns>
  public T Current { get; }

  /// <summary>Advances the enumerator asynchronously to the next element of the collection.</summary>
  /// <returns>A `System.Threading.Tasks.ValueTask` that will complete with a result of `true` if the enumerator was successfully advanced to the next element, or `false` if the enumerator has passed the end of the collection.</returns>
  public ValueTask<bool> MoveNextAsync();
}
