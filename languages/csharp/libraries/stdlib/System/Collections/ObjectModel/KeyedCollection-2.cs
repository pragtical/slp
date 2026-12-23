using System.Collections.ObjectModel;

/// <summary>Provides the abstract base class for a collection whose keys are embedded in the values.</summary>
public class KeyedCollection<TKey,TItem> : Collection<TItem> {

  /// <summary>Gets the generic equality comparer that is used to determine equality of keys in the collection.</summary>
  /// <returns>The implementation of the `System.Collections.Generic.IEqualityComparer` generic interface that is used to determine equality of keys in the collection.</returns>
  public IEqualityComparer<TKey> Comparer { get; }

  /// <summary>Gets the element with the specified key.</summary>
  /// <param name="key">The key of the element to get.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">An element with the specified key does not exist in the collection.</exception>
  /// <returns>The element with the specified key. If an element with the specified key is not found, an exception is thrown.</returns>
  public TItem Item { get; }

  /// <summary>Determines whether the collection contains an element with the specified key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.ObjectModel.KeyedCollection`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.ObjectModel.KeyedCollection` contains an element with the specified key; otherwise, `false`.</returns>
  public bool Contains(TKey key);

  /// <summary>Removes the element with the specified key from the `System.Collections.ObjectModel.KeyedCollection`.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the element is successfully removed; otherwise, `false`. This method also returns `false` if `key` is not found in the `System.Collections.ObjectModel.KeyedCollection`.</returns>
  public bool Remove(TKey key);

  /// <summary>Tries to get an item from the collection using the specified key.</summary>
  /// <param name="key">The key of the item to search in the collection.</param>
  /// <param name="item">When this method returns `true`, the item from the collection that matches the provided key; when this method returns `false`, the `default` value for the type of the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if an item for the specified key was found in the collection; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TItem item);
}
