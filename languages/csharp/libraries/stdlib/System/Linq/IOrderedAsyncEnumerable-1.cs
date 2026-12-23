using System.Linq;

/// <summary>Represents a sorted asynchronous sequence.</summary>
public interface IOrderedAsyncEnumerable<TElement> {

  /// <summary>Performs a subsequent ordering on the elements of an `System.Linq.IOrderedAsyncEnumerable` according to a key.</summary>
  /// <param name="keySelector">The function used to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` used to compare keys for placement in the returned sequence.</param>
  /// <param name="descending">true to sort the elements in descending order; false to sort the elements in ascending order.</param>
  /// <returns>An `System.Linq.IOrderedAsyncEnumerable` whose elements are sorted according to a key.</returns>
  public IOrderedAsyncEnumerable<TElement> CreateOrderedAsyncEnumerable<TKey>(Func<TElement,CancellationToken,ValueTask<TKey>> keySelector, IComparer<TKey> comparer, bool descending);

  /// <summary>Performs a subsequent ordering on the elements of an `System.Linq.IOrderedAsyncEnumerable` according to a key.</summary>
  /// <param name="keySelector">The function used to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` used to compare keys for placement in the returned sequence.</param>
  /// <param name="descending">true to sort the elements in descending order; false to sort the elements in ascending order.</param>
  /// <returns>An `System.Linq.IOrderedAsyncEnumerable` whose elements are sorted according to a key.</returns>
  public IOrderedAsyncEnumerable<TElement> CreateOrderedAsyncEnumerable<TKey>(Func<TElement,TKey> keySelector, IComparer<TKey> comparer, bool descending);
}
