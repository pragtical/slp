using System.Linq;

/// <summary>Represents a sorted sequence.</summary>
public interface IOrderedEnumerable<TElement> {

  /// <summary>Performs a subsequent ordering on the elements of an `System.Linq.IOrderedEnumerable` according to a key.</summary>
  /// <param name="keySelector">The `System.Func` used to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` used to compare keys for placement in the returned sequence.</param>
  /// <param name="descending">`true` to sort the elements in descending order; `false` to sort the elements in ascending order.</param>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted according to a key.</returns>
  public IOrderedEnumerable<TElement> CreateOrderedEnumerable<TKey>(Func<TElement,TKey> keySelector, IComparer<TKey> comparer, bool descending);
}
