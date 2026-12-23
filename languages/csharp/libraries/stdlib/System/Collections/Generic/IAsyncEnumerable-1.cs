using System.Collections.Generic;

/// <summary>Exposes an enumerator that provides asynchronous iteration over values of a specified type.</summary>
public interface IAsyncEnumerable<T> {

  /// <summary>Returns an enumerator that iterates asynchronously through the collection.</summary>
  /// <param name="cancellationToken">A `System.Threading.CancellationToken` that may be used to cancel the asynchronous iteration.</param>
  /// <returns>An enumerator that can be used to iterate asynchronously through the collection.</returns>
  public IAsyncEnumerator<T> GetAsyncEnumerator(CancellationToken cancellationToken = default);
}
