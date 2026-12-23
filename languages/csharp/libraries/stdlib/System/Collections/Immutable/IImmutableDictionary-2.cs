using System.Collections.Immutable;

/// <summary>Represents an immutable collection of key/value pairs. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public interface IImmutableDictionary<TKey,TValue> {

  /// <summary>Adds an element with the specified key and value to the dictionary.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add.</param>
  /// <exception cref="T:System.ArgumentException">The given key already exists in the dictionary but has a different value.</exception>
  /// <returns>A new immutable dictionary that contains the additional key/value pair.</returns>
  public IImmutableDictionary<TKey,TValue> Add(TKey key, TValue value);

  /// <summary>Adds the specified key/value pairs to the dictionary.</summary>
  /// <param name="pairs">The key/value pairs to add.</param>
  /// <exception cref="T:System.ArgumentException">One of the given keys already exists in the dictionary but has a different value.</exception>
  /// <returns>A new immutable dictionary that contains the additional key/value pairs.</returns>
  public IImmutableDictionary<TKey,TValue> AddRange(IEnumerable<KeyValuePair<TKey,TValue>> pairs);

  /// <summary>Retrieves an empty dictionary that has the same ordering and key/value comparison rules as this dictionary instance.</summary>
  /// <returns>An empty dictionary with equivalent ordering and key/value comparison rules.</returns>
  public IImmutableDictionary<TKey,TValue> Clear();

  /// <summary>Determines whether the immutable dictionary contains the specified key/value pair.</summary>
  /// <param name="pair">The key/value pair to locate.</param>
  /// <returns>`true` if the specified key/value pair is found in the dictionary; otherwise, `false`.</returns>
  public bool Contains(KeyValuePair<TKey,TValue> pair);

  /// <summary>Removes the element with the specified key from the immutable dictionary.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <returns>A new immutable dictionary with the specified element removed; or this instance if the specified key cannot be found in the dictionary.</returns>
  public IImmutableDictionary<TKey,TValue> Remove(TKey key);

  /// <summary>Removes the elements with the specified keys from the immutable dictionary.</summary>
  /// <param name="keys">The keys of the elements to remove.</param>
  /// <returns>A new immutable dictionary with the specified keys removed; or this instance if the specified keys cannot be found in the dictionary.</returns>
  public IImmutableDictionary<TKey,TValue> RemoveRange(IEnumerable<TKey> keys);

  /// <summary>Sets the specified key and value in the immutable dictionary, possibly overwriting an existing value for the key.</summary>
  /// <param name="key">The key of the entry to add.</param>
  /// <param name="value">The key value to set.</param>
  /// <returns>A new immutable dictionary that contains the specified key/value pair.</returns>
  public IImmutableDictionary<TKey,TValue> SetItem(TKey key, TValue value);

  /// <summary>Sets the specified key/value pairs in the immutable dictionary, possibly overwriting existing values for the keys.</summary>
  /// <param name="items">The key/value pairs to set in the dictionary. If any of the keys already exist in the dictionary, this method will overwrite their previous values.</param>
  /// <returns>A new immutable dictionary that contains the specified key/value pairs.</returns>
  public IImmutableDictionary<TKey,TValue> SetItems(IEnumerable<KeyValuePair<TKey,TValue>> items);

  /// <summary>Determines whether this dictionary contains a specified key.</summary>
  /// <param name="equalKey">The key to search for.</param>
  /// <param name="actualKey">The matching key located in the dictionary if found, or `equalkey` if no match is found.</param>
  /// <returns>`true` if a match for `equalKey` is found; otherwise, `false`.</returns>
  public bool TryGetKey(TKey equalKey, out TKey actualKey);
}
