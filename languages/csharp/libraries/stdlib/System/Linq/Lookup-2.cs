using System.Linq;

/// <summary>Represents a collection of keys each mapped to one or more values.</summary>
public class Lookup<TKey,TElement> {

  /// <summary>Gets the number of key/value collection pairs in the `System.Linq.Lookup`.</summary>
  /// <returns>The number of key/value collection pairs in the `System.Linq.Lookup`.</returns>
  public int Count { get; }

  /// <summary>Gets the collection of values indexed by the specified key.</summary>
  /// <param name="key">The key of the desired collection of values.</param>
  /// <returns>The collection of values indexed by the specified key.</returns>
  public IEnumerable<TElement> Item { get; }

  /// <summary>Applies a transform function to each key and its associated values and returns the results.</summary>
  /// <param name="resultSelector">A function to project a result value from each key and its associated values.</param>
  /// <returns>A collection that contains one value for each key/value collection pair in the `System.Linq.Lookup`.</returns>
  public IEnumerable<TResult> ApplyResultSelector<TResult>(Func<TKey,IEnumerable<TElement>,TResult> resultSelector);

  /// <summary>Determines whether a specified key is in the `System.Linq.Lookup`.</summary>
  /// <param name="key">The key to find in the `System.Linq.Lookup`.</param>
  /// <returns>`true` if `key` is in the `System.Linq.Lookup`; otherwise, `false`.</returns>
  public bool Contains(TKey key);

  /// <summary>Returns a generic enumerator that iterates through the `System.Linq.Lookup`.</summary>
  /// <returns>An enumerator for the `System.Linq.Lookup`.</returns>
  public IEnumerator<IGrouping<TKey,TElement>> GetEnumerator();
}
