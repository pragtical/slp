using System.Linq;

/// <summary>Defines an indexer, size property, and Boolean search method for data structures that map keys to `System.Collections.Generic.IEnumerable` sequences of values.</summary>
public interface ILookup<TKey,TElement> {

  /// <summary>Gets the number of key/value collection pairs in the `System.Linq.ILookup`.</summary>
  /// <returns>The number of key/value collection pairs in the `System.Linq.ILookup`.</returns>
  public int Count { get; }

  /// <summary>Gets the `System.Collections.Generic.IEnumerable` sequence of values indexed by a specified key.</summary>
  /// <param name="key">The key of the desired sequence of values.</param>
  /// <returns>The `System.Collections.Generic.IEnumerable` sequence of values indexed by the specified key.</returns>
  public IEnumerable<TElement> Item { get; }

  /// <summary>Determines whether a specified key exists in the `System.Linq.ILookup`.</summary>
  /// <param name="key">The key to search for in the `System.Linq.ILookup`.</param>
  /// <returns>`true` if `key` is in the `System.Linq.ILookup`; otherwise, `false`.</returns>
  public bool Contains(TKey key);
}
