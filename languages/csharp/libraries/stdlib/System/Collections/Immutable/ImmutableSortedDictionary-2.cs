using System.Collections.Immutable;

/// <summary>Represents an immutable sorted dictionary. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableSortedDictionary<TKey,TValue> {

  /// <summary>Gets an empty immutable sorted dictionary.</summary>
  public static ImmutableSortedDictionary<TKey,TValue> Empty;

  /// <summary>Gets the number of key/value pairs in the immutable sorted dictionary.</summary>
  /// <returns>The number of key/value pairs in the dictionary.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether this instance of the immutable sorted dictionary is empty.</summary>
  /// <returns>`true` if this instance is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the `TValue` associated with the specified key.</summary>
  /// <param name="key">The key to retrieve the value for.</param>
  /// <returns>The value associated with the specified key. If no results are found, the operation throws an exception.</returns>
  public TValue Item { get; }

  /// <summary>Gets the key comparer for the immutable sorted dictionary.</summary>
  /// <returns>The key comparer for the dictionary.</returns>
  public IComparer<TKey> KeyComparer { get; }

  /// <summary>Gets the keys in the immutable sorted dictionary.</summary>
  /// <returns>The keys in the immutable dictionary.</returns>
  public IEnumerable<TKey> Keys { get; }

  /// <summary>Gets the value comparer used to determine whether values are equal.</summary>
  /// <returns>The value comparer used to determine whether values are equal.</returns>
  public IEqualityComparer<TValue> ValueComparer { get; }

  /// <summary>Gets the values in the immutable sorted dictionary.</summary>
  /// <returns>The values in the dictionary.</returns>
  public IEnumerable<TValue> Values { get; }

  /// <summary>Adds an element with the specified key and value to the immutable sorted dictionary.</summary>
  /// <param name="key">The key of the entry to add.</param>
  /// <param name="value">The value of entry to add.</param>
  /// <exception cref="T:System.ArgumentException">The given key already exists in the dictionary but has a different value.</exception>
  /// <returns>A new immutable sorted dictionary that contains the additional key/value pair.</returns>
  public ImmutableSortedDictionary<TKey,TValue> Add(TKey key, TValue value);

  /// <summary>Adds the specific key/value pairs to the immutable sorted dictionary.</summary>
  /// <param name="items">The key/value pairs to add.</param>
  /// <exception cref="T:System.ArgumentException">One of the given keys already exists in the dictionary but has a different value.</exception>
  /// <returns>A new immutable dictionary that contains the additional key/value pairs.</returns>
  public ImmutableSortedDictionary<TKey,TValue> AddRange(IEnumerable<KeyValuePair<TKey,TValue>> items);

  /// <summary>Retrieves an empty immutable sorted dictionary that has the same ordering and key/value comparison rules as this dictionary instance.</summary>
  /// <returns>An empty dictionary with equivalent ordering and key/value comparison rules.</returns>
  public ImmutableSortedDictionary<TKey,TValue> Clear();

  /// <summary>Determines whether this immutable sorted dictionary contains the specified key/value pair.</summary>
  /// <param name="pair">The key/value pair to locate.</param>
  /// <returns>`true` if the specified key/value pair is found in the dictionary; otherwise, `false`.</returns>
  public bool Contains(KeyValuePair<TKey,TValue> pair);

  /// <summary>Determines whether this immutable sorted map contains the specified key.</summary>
  /// <param name="key">The key to locate.</param>
  /// <returns>`true` if the immutable dictionary contains the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Determines whether the immutable sorted dictionary contains an element with the specified value.</summary>
  /// <param name="value">The value to locate. The value can be `null` for reference types.</param>
  /// <returns>`true` if the dictionary contains an element with the specified value; otherwise, `false`.</returns>
  public bool ContainsValue(TValue value);

  /// <summary>Returns an enumerator that iterates through the immutable sorted dictionary.</summary>
  /// <returns>An enumerator that can be used to iterate through the dictionary.</returns>
  public Enumerator<TKey,TValue> GetEnumerator();

  /// <summary>Removes the element with the specified value from the immutable sorted dictionary.</summary>
  /// <param name="value">The value of the element to remove.</param>
  /// <returns>A new immutable dictionary with the specified element removed; or this instance if the specified value cannot be found in the dictionary.</returns>
  public ImmutableSortedDictionary<TKey,TValue> Remove(TKey value);

  /// <summary>Removes the elements with the specified keys from the immutable sorted dictionary.</summary>
  /// <param name="keys">The keys of the elements to remove.</param>
  /// <returns>A new immutable dictionary with the specified keys removed; or this instance if the specified keys cannot be found in the dictionary.</returns>
  public ImmutableSortedDictionary<TKey,TValue> RemoveRange(IEnumerable<TKey> keys);

  /// <summary>Sets the specified key and value in the immutable sorted dictionary, possibly overwriting an existing value for the given key.</summary>
  /// <param name="key">The key of the entry to add.</param>
  /// <param name="value">The key value to set.</param>
  /// <returns>A new immutable sorted dictionary that contains the specified key/value pair.</returns>
  public ImmutableSortedDictionary<TKey,TValue> SetItem(TKey key, TValue value);

  /// <summary>Sets the specified key/value pairs in the immutable sorted dictionary, possibly overwriting existing values for the keys.</summary>
  /// <param name="items">The key/value pairs to set in the dictionary. If any of the keys already exist in the dictionary, this method will overwrite their previous values.</param>
  /// <returns>An immutable dictionary that contains the specified key/value pairs.</returns>
  public ImmutableSortedDictionary<TKey,TValue> SetItems(IEnumerable<KeyValuePair<TKey,TValue>> items);

  /// <summary>Creates an immutable sorted dictionary with the same contents as this dictionary that can be efficiently mutated across multiple operations by using standard mutable interfaces.</summary>
  /// <returns>A collection with the same contents as this dictionary.</returns>
  public Builder<TKey,TValue> ToBuilder();

  /// <summary>Determines whether this dictionary contains a specified key.</summary>
  /// <param name="equalKey">The key to search for.</param>
  /// <param name="actualKey">The matching key located in the dictionary if found, or `equalkey` if no match is found.</param>
  /// <returns>`true` if a match for `equalKey` is found; otherwise, `false`.</returns>
  public bool TryGetKey(TKey equalKey, out TKey actualKey);

  /// <summary>Gets the value associated with the specified key.</summary>
  /// <param name="key">The key whose value will be retrieved.</param>
  /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, contains the default value for the type of the `value` parameter.</param>
  /// <returns>`true` if the dictionary contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);

  /// <summary>Returns a read-only reference to the value associated with the provided `key`.</summary>
  /// <param name="key">Key of the entry to be looked up.</param>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The `key` is not present.</exception>
  /// <returns>A read-only reference to the value associated with the provided `key`.</returns>
  public TValue ValueRef(TKey key);

  /// <summary>Gets an instance of the immutable sorted dictionary that uses the specified key comparer.</summary>
  /// <param name="keyComparer">The key comparer to use.</param>
  /// <returns>An instance of the immutable dictionary that uses the given comparer.</returns>
  public ImmutableSortedDictionary<TKey,TValue> WithComparers(IComparer<TKey> keyComparer);

  /// <summary>Gets an instance of the immutable sorted dictionary that uses the specified key and value comparers.</summary>
  /// <param name="keyComparer">The key comparer to use.</param>
  /// <param name="valueComparer">The value comparer to use.</param>
  /// <returns>An instance of the immutable dictionary that uses the given comparers.</returns>
  public ImmutableSortedDictionary<TKey,TValue> WithComparers(IComparer<TKey> keyComparer, IEqualityComparer<TValue> valueComparer);

  /// <summary>Represents a sorted dictionary that mutates with little or no memory allocations and that can produce or build on immutable sorted dictionary instances very efficiently. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public class Builder<TKey,TValue> {

    /// <summary>Gets the number of elements in this immutable sorted dictionary.</summary>
    /// <returns>The number of elements in this dictionary.</returns>
    public int Count { get; }

    /// <summary>Gets or sets the value for a specified key in the immutable sorted dictionary.</summary>
    /// <param name="key">The key to retrieve the value for.</param>
    /// <returns>The value associated with the given key.</returns>
    public TValue Item { get; set; }

    /// <summary>Gets or sets the key comparer.</summary>
    /// <returns>The key comparer.</returns>
    public IComparer<TKey> KeyComparer { get; set; }

    /// <summary>Gets a strongly typed, read-only collection of elements.</summary>
    /// <returns>A strongly typed, read-only collection of elements.</returns>
    public IEnumerable<TKey> Keys { get; }

    /// <summary>Gets or sets the value comparer.</summary>
    /// <returns>The value comparer.</returns>
    public IEqualityComparer<TValue> ValueComparer { get; set; }

    /// <summary>Gets a collection that contains the values of the immutable sorted dictionary.</summary>
    /// <returns>A collection that contains the values of the object that implements the dictionary.</returns>
    public IEnumerable<TValue> Values { get; }

    /// <summary>Adds the specified item to the immutable sorted dictionary.</summary>
    /// <param name="item">The object to add to the dictionary.</param>
    public void Add(KeyValuePair<TKey,TValue> item);

    /// <summary>Adds an element that has the specified key and value to the immutable sorted dictionary.</summary>
    /// <param name="key">The key of the element to add.</param>
    /// <param name="value">The value of the element to add.</param>
    public void Add(TKey key, TValue value);

    /// <summary>Adds a sequence of values to the immutable sorted dictionary.</summary>
    /// <param name="items">The items to add to the dictionary.</param>
    public void AddRange(IEnumerable<KeyValuePair<TKey,TValue>> items);

    /// <summary>Removes all items from the immutable sorted dictionary.</summary>
    public void Clear();

    /// <summary>Determines whether the immutable sorted dictionary contains a specific value.</summary>
    /// <param name="item">The object to locate in the dictionary.</param>
    /// <returns>`true` if `item` is found in the dictionary; otherwise, `false`.</returns>
    public bool Contains(KeyValuePair<TKey,TValue> item);

    /// <summary>Determines whether the immutable sorted dictionary contains an element with the specified key.</summary>
    /// <param name="key">The key to locate in the dictionary.</param>
    /// <returns>`true` if the dictionary contains an element with the key; otherwise, `false`.</returns>
    public bool ContainsKey(TKey key);

    /// <summary>Determines whether the immutable sorted dictionary contains an element with the specified value.</summary>
    /// <param name="value">The value to locate in the dictionary. The value can be `null` for reference types.</param>
    /// <returns>`true` if the immutable sorted dictionary contains an element with the specified value; otherwise, `false`.</returns>
    public bool ContainsValue(TValue value);

    /// <summary>Returns an enumerator that iterates through the immutable sorted dictionary.</summary>
    /// <returns>An enumerator that can be used to iterate through the dictionary.</returns>
    public Enumerator<TKey,TValue> GetEnumerator();

    /// <summary>Gets the value for a given key if a matching key exists in the dictionary; otherwise the default value.</summary>
    /// <param name="key">The key to search for.</param>
    /// <returns>The value for the key, or `default(TValue)` if no matching key was found.</returns>
    public TValue GetValueOrDefault(TKey key);

    /// <summary>Gets the value for a given key if a matching key exists in the dictionary; otherwise the default value.</summary>
    /// <param name="key">The key to search for.</param>
    /// <param name="defaultValue">The default value to return if no matching key is found in the dictionary.</param>
    /// <returns>The value for the key, or `defaultValue` if no matching key was found.</returns>
    public TValue GetValueOrDefault(TKey key, TValue defaultValue);

    /// <summary>Removes the first occurrence of a specific object from the immutable sorted dictionary.</summary>
    /// <param name="item">The object to remove from the dictionary.</param>
    /// <returns>`true` if `item` was successfully removed from the dictionary; otherwise, `false`. This method also returns `false` if `item` is not found in the dictionary.</returns>
    public bool Remove(KeyValuePair<TKey,TValue> item);

    /// <summary>Removes the element with the specified key from the immutable sorted dictionary.</summary>
    /// <param name="key">The key of the element to remove.</param>
    /// <returns>`true` if the element is successfully removed; otherwise, `false`. This method also returns `false` if `key` was not found in the original dictionary.</returns>
    public bool Remove(TKey key);

    /// <summary>Removes any entries with keys that match those found in the specified sequence from the immutable sorted dictionary.</summary>
    /// <param name="keys">The keys for entries to remove from the dictionary.</param>
    public void RemoveRange(IEnumerable<TKey> keys);

    /// <summary>Creates an immutable sorted dictionary based on the contents of this instance.</summary>
    /// <returns>An immutable sorted dictionary.</returns>
    public ImmutableSortedDictionary<TKey,TValue> ToImmutable();

    /// <summary>Determines whether this dictionary contains a specified key.</summary>
    /// <param name="equalKey">The key to search for.</param>
    /// <param name="actualKey">The matching key located in the dictionary if found, or `equalkey` if no match is found.</param>
    /// <returns>`true` if a match for `equalKey` is found; otherwise, `false`.</returns>
    public bool TryGetKey(TKey equalKey, out TKey actualKey);

    /// <summary>Gets the value associated with the specified key.</summary>
    /// <param name="key">The key whose value will be retrieved.</param>
    /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, contains the default value for the type of the `value` parameter. This parameter is passed uninitialized.</param>
    /// <returns>`true` if the object that implements the dictionary contains an element with the specified key; otherwise, `false`.</returns>
    public bool TryGetValue(TKey key, out TValue value);

    /// <summary>Returns a read-only reference to the value associated with the provided `key`.</summary>
    /// <param name="key">Key of the entry to be looked up.</param>
    /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The `key` is not present.</exception>
    /// <returns>A read-only reference to the value associated with the provided `key`.</returns>
    public TValue ValueRef(TKey key);
  }

  /// <summary>Enumerates the contents of a binary tree. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public struct Enumerator<TKey,TValue> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element at the current position of the enumerator.</returns>
    public KeyValuePair<TKey,TValue> Current { get; }

    /// <summary>Releases the resources used by the current instance of the `System.Collections.Immutable.ImmutableSortedDictionary.Enumerator` class.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the immutable sorted dictionary.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the sorted dictionary.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the immutable sorted dictionary.</summary>
    public void Reset();
  }
}
