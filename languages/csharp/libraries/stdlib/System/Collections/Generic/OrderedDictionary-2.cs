using System.Collections.Generic;

/// <summary>Represents a collection of key/value pairs that are accessible by the key or index.</summary>
public class OrderedDictionary<TKey,TValue> {

  /// <summary>Gets the total number of key/value pairs the internal data structure can hold without resizing.</summary>
  public int Capacity { get; }

  /// <summary>Gets the `System.Collections.Generic.IEqualityComparer` that is used to determine equality of keys for the dictionary.</summary>
  public IEqualityComparer<TKey> Comparer { get; }

  /// <summary>Gets the number of elements contained in the `System.Collections.Generic.ICollection`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the element with the specified key.</summary>
  /// <param name="key">The key of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and `key` does not exist in the collection.</exception>
  /// <returns>The element with the specified key.</returns>
  public TValue Item { get; set; }

  /// <summary>Gets a collection containing the keys in the `System.Collections.Generic.OrderedDictionary`.</summary>
  public KeyCollection<TKey,TValue> Keys { get; }

  /// <summary>Gets a collection containing the values in the `System.Collections.Generic.OrderedDictionary`.</summary>
  public ValueCollection<TKey,TValue> Values { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.OrderedDictionary` class that is empty, has the default initial capacity, and uses the default equality comparer for the key type.</summary>
  public OrderedDictionary();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.OrderedDictionary` class that contains elements copied from the specified `System.Collections.Generic.IDictionary` and uses the default equality comparer for the key type.</summary>
  /// <param name="dictionary">The `System.Collections.Generic.IDictionary` whose elements are copied to the new `System.Collections.Generic.OrderedDictionary`. The initial order of the elements in the new collection is the order the elements are enumerated from the supplied dictionary.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  public OrderedDictionary(IDictionary<TKey,TValue> dictionary);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.OrderedDictionary` class that contains elements copied from the specified `System.Collections.Generic.IDictionary` and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="dictionary">The `System.Collections.Generic.IDictionary` whose elements are copied to the new `System.Collections.Generic.OrderedDictionary`. The initial order of the elements in the new collection is the order the elements are enumerated from the supplied dictionary.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.EqualityComparer` for the type of the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  public OrderedDictionary(IDictionary<TKey,TValue> dictionary, IEqualityComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.OrderedDictionary` class that contains elements copied from the specified `System.Collections.Generic.IEnumerable` and uses the default equality comparer for the key type.</summary>
  /// <param name="collection">The `System.Collections.Generic.IEnumerable` whose elements are copied to the new `System.Collections.Generic.OrderedDictionary`. The initial order of the elements in the new collection is the order the elements are enumerated from the supplied collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public OrderedDictionary(IEnumerable<KeyValuePair<TKey,TValue>> collection);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.OrderedDictionary` class that contains elements copied from the specified `System.Collections.Generic.IEnumerable` and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="collection">The `System.Collections.Generic.IEnumerable` whose elements are copied to the new `System.Collections.Generic.OrderedDictionary`. The initial order of the elements in the new collection is the order the elements are enumerated from the supplied collection.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.EqualityComparer` for the type of the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public OrderedDictionary(IEnumerable<KeyValuePair<TKey,TValue>> collection, IEqualityComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.OrderedDictionary` class that is empty, has the default initial capacity, and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.EqualityComparer` for the type of the key.</param>
  public OrderedDictionary(IEqualityComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.OrderedDictionary` class that is empty, has the specified initial capacity, and uses the default equality comparer for the key type.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Generic.OrderedDictionary` can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">capacity is less than 0.</exception>
  public OrderedDictionary(int capacity);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.OrderedDictionary` class that is empty, has the specified initial capacity, and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Generic.OrderedDictionary` can contain.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.EqualityComparer` for the type of the key.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">capacity is less than 0.</exception>
  public OrderedDictionary(int capacity, IEqualityComparer<TKey> comparer);

  /// <summary>Adds an element with the provided key and value to the `System.Collections.Generic.IDictionary`.</summary>
  /// <param name="key">The object to use as the key of the element to add.</param>
  /// <param name="value">The object to use as the value of the element to add.</param>
  /// <exception cref="T:System.ArgumentNullException">key is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.Generic.OrderedDictionary`.</exception>
  public void Add(TKey key, TValue value);

  /// <summary>Removes all items from the `System.Collections.Generic.ICollection`.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Generic.IDictionary` contains an element with the specified key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Generic.IDictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.IDictionary` contains an element with the key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Determines whether the `System.Collections.Generic.OrderedDictionary` contains a specific value.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Generic.OrderedDictionary`. The value can be `null` for reference types.</param>
  /// <returns>`true` if the `System.Collections.Generic.OrderedDictionary` contains an element with the specified value; otherwise, `false`.</returns>
  public bool ContainsValue(TValue value);

  /// <summary>Ensures that the dictionary can hold up to `capacity` entries without resizing.</summary>
  /// <param name="capacity">The desired minimum capacity of the dictionary. The actual capacity provided may be larger.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is negative.</exception>
  /// <returns>The new capacity of the dictionary.</returns>
  public int EnsureCapacity(int capacity);

  /// <summary>Gets the key/value pair at the specified index.</summary>
  /// <param name="index">The zero-based index of the pair to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to `System.Collections.Generic.OrderedDictionary.Count`.</exception>
  /// <returns>The element at the specified index.</returns>
  public KeyValuePair<TKey,TValue> GetAt(int index);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.OrderedDictionary`.</summary>
  /// <returns>A `System.Collections.Generic.OrderedDictionary.Enumerator` structure for the `System.Collections.Generic.OrderedDictionary`.</returns>
  public Enumerator<TKey,TValue> GetEnumerator();

  /// <summary>Determines the index of a specific key in the `System.Collections.Generic.OrderedDictionary`.</summary>
  /// <param name="key">The key to locate.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>The index of `key` if found; otherwise, -1.</returns>
  public int IndexOf(TKey key);

  /// <summary>Inserts an item into the collection at the specified index.</summary>
  /// <param name="index">The zero-based index at which item should be inserted.</param>
  /// <param name="key">The key to insert.</param>
  /// <param name="value">The value to insert.</param>
  /// <exception cref="T:System.ArgumentNullException">key is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.Generic.OrderedDictionary`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than `System.Collections.Generic.OrderedDictionary.Count`.</exception>
  public void Insert(int index, TKey key, TValue value);

  /// <summary>Removes the element with the specified key from the `System.Collections.Generic.IDictionary`.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the element is successfully removed; otherwise, `false`. This method also returns `false` if `key` was not found in the original `System.Collections.Generic.IDictionary`.</returns>
  public bool Remove(TKey key);

  /// <summary>Removes the value with the specified key from the `System.Collections.Generic.OrderedDictionary` and copies the element to the value parameter.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <param name="value">The removed element.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the element is successfully found and removed; otherwise, `false`.</returns>
  public bool Remove(TKey key, out TValue value);

  /// <summary>Removes the `System.Collections.Generic.IList` item at the specified index.</summary>
  /// <param name="index">The zero-based index of the item to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to `System.Collections.Generic.OrderedDictionary.Count`.</exception>
  public void RemoveAt(int index);

  /// <summary>Sets the key/value pair at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <param name="key">The key to store at the specified index.</param>
  /// <param name="value">The value to store at the specified index.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to `System.Collections.Generic.OrderedDictionary.Count`.</exception>
  public void SetAt(int index, TKey key, TValue value);

  /// <summary>Sets the value for the key at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <param name="value">The value to store at the specified index.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to `System.Collections.Generic.OrderedDictionary.Count`.</exception>
  public void SetAt(int index, TValue value);

  /// <summary>Sets the capacity of this dictionary to what it would be if it had been originally initialized with all its entries.</summary>
  public void TrimExcess();

  /// <summary>Sets the capacity of this dictionary to hold up a specified number of entries without resizing.</summary>
  /// <param name="capacity">The desired capacity to which to shrink the dictionary.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than `System.Collections.Generic.OrderedDictionary.Count`.</exception>
  public void TrimExcess(int capacity);

  /// <summary>Adds the specified key and value to the dictionary if the key doesn't already exist.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add. The value can be `null` for reference types.</param>
  /// <exception cref="T:System.ArgumentNullException">key is `null`.</exception>
  /// <returns>`true` if the key didn't exist and the key and value were added to the dictionary; otherwise, `false`.</returns>
  public bool TryAdd(TKey key, TValue value);

  /// <summary>Adds the specified key and value to the dictionary if the key doesn't already exist.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add. The value can be `null` for reference types.</param>
  /// <param name="index">The index of the added or existing `key`. This is always a valid index into the dictionary.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the key didn't exist and the key and value were added to the dictionary; otherwise, `false`.</returns>
  public bool TryAdd(TKey key, TValue value, out int index);

  /// <summary>Gets the value associated with the specified key.</summary>
  /// <param name="key">The key whose value to get.</param>
  /// <param name="value">When this method returns, the value associated with the specified key, if the key is found; otherwise, the default value for the type of the `value` parameter. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the object that implements `System.Collections.Generic.IDictionary` contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);

  /// <summary>Gets the value associated with the specified key.</summary>
  /// <param name="key">The key of the value to get.</param>
  /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, the default value for the type of the value parameter.</param>
  /// <param name="index">The index of `key` if found; otherwise, -1.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.OrderedDictionary` contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value, out int index);

  /// <summary>Enumerates the elements of a `System.Collections.Generic.OrderedDictionary`.</summary>
  public struct Enumerator<TKey,TValue> {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public KeyValuePair<TKey,TValue> Current { get; }

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }

  /// <summary>Represents the collection of keys in a `System.Collections.Generic.OrderedDictionary`.</summary>
  public class KeyCollection<TKey,TValue> {

    /// <summary>Gets the number of elements contained in the `System.Collections.Generic.ICollection`.</summary>
    /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
    public int Count { get; }

    /// <summary>Determines whether the `System.Collections.Generic.ICollection` contains a specific value.</summary>
    /// <param name="key">They key to the location in the collection.</param>
    /// <returns>`true` if `key` is found in the `System.Collections.Generic.ICollection`; otherwise, `false`.</returns>
    public bool Contains(TKey key);

    /// <summary>Copies the elements of the `System.Collections.Generic.ICollection` to an `System.Array`, starting at a particular `System.Array` index.</summary>
    /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.ICollection`. The `System.Array` must have zero-based indexing.</param>
    /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
    public void CopyTo(TKey[] array, int arrayIndex);

    /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.OrderedDictionary.KeyCollection`.</summary>
    /// <returns>A `System.Collections.Generic.OrderedDictionary.KeyCollection.Enumerator` for the `System.Collections.Generic.OrderedDictionary.KeyCollection`.</returns>
    public Enumerator<TKey,TValue> GetEnumerator();

    /// <summary>Enumerates the elements of a `System.Collections.Generic.OrderedDictionary.KeyCollection`.</summary>
    public struct Enumerator<TKey,TValue> {

      /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
      /// <returns>The element in the collection at the current position of the enumerator.</returns>
      public TKey Current { get; }

      /// <summary>Advances the enumerator to the next element of the collection.</summary>
      /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
      public bool MoveNext();
    }
  }

  /// <summary>Represents the collection of values in a `System.Collections.Generic.OrderedDictionary`.</summary>
  public class ValueCollection<TKey,TValue> {

    /// <summary>Gets the number of elements contained in the `System.Collections.Generic.ICollection`.</summary>
    /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
    public int Count { get; }

    /// <summary>Copies the elements of the `System.Collections.Generic.ICollection` to an `System.Array`, starting at a particular `System.Array` index.</summary>
    /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.ICollection`. The `System.Array` must have zero-based indexing.</param>
    /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
    public void CopyTo(TValue[] array, int arrayIndex);

    /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.OrderedDictionary.ValueCollection`.</summary>
    /// <returns>A `System.Collections.Generic.OrderedDictionary.ValueCollection.Enumerator` for the `System.Collections.Generic.OrderedDictionary.ValueCollection`.</returns>
    public Enumerator<TKey,TValue> GetEnumerator();

    /// <summary>Enumerates the elements of a `System.Collections.Generic.OrderedDictionary.ValueCollection`.</summary>
    public struct Enumerator<TKey,TValue> {

      /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
      /// <returns>The element in the collection at the current position of the enumerator.</returns>
      public TValue Current { get; }

      /// <summary>Advances the enumerator to the next element of the collection.</summary>
      /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
      public bool MoveNext();
    }
  }
}
