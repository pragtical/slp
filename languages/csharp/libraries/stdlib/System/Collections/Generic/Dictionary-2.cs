using System.Collections.Generic;

/// <summary>Represents a collection of keys and values.</summary>
public class Dictionary<TKey,TValue> {

  /// <summary>Gets the `System.Collections.Generic.IEqualityComparer` that is used to determine equality of keys for the dictionary.</summary>
  /// <returns>The `System.Collections.Generic.IEqualityComparer` generic interface implementation that is used to determine equality of keys for the current `System.Collections.Generic.Dictionary` and to provide hash values for the keys.</returns>
  public IEqualityComparer<TKey> Comparer { get; }

  /// <summary>Gets the number of key/value pairs contained in the `System.Collections.Generic.Dictionary`.</summary>
  /// <returns>The number of key/value pairs contained in the `System.Collections.Generic.Dictionary`.</returns>
  public int Count { get; }

  /// <summary>Gets the total numbers of elements the internal data structure can hold without resizing.</summary>
  public int Capacity { get; }

  /// <summary>Gets or sets the value associated with the specified key.</summary>
  /// <param name="key">The key of the value to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and `key` does not exist in the collection.</exception>
  /// <returns>The value associated with the specified key. If the specified key is not found, a get operation throws a `System.Collections.Generic.KeyNotFoundException`, and a set operation creates a new element with the specified key.</returns>
  public TValue Item { get; set; }

  /// <summary>Gets a collection containing the keys in the `System.Collections.Generic.Dictionary`.</summary>
  /// <returns>A `System.Collections.Generic.Dictionary.KeyCollection` containing the keys in the `System.Collections.Generic.Dictionary`.</returns>
  public KeyCollection<TKey,TValue> Keys { get; }

  /// <summary>Gets a collection containing the values in the `System.Collections.Generic.Dictionary`.</summary>
  /// <returns>A `System.Collections.Generic.Dictionary.ValueCollection` containing the values in the `System.Collections.Generic.Dictionary`.</returns>
  public ValueCollection<TKey,TValue> Values { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary` class that is empty, has the default initial capacity, and uses the default equality comparer for the key type.</summary>
  public Dictionary();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary` class that contains elements copied from the specified `System.Collections.Generic.IDictionary` and uses the default equality comparer for the key type.</summary>
  /// <param name="dictionary">The `System.Collections.Generic.IDictionary` whose elements are copied to the new `System.Collections.Generic.Dictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`dictionary` contains one or more duplicate keys.</exception>
  public Dictionary(IDictionary<TKey,TValue> dictionary);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary` class that contains elements copied from the specified `System.Collections.Generic.IDictionary` and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="dictionary">The `System.Collections.Generic.IDictionary` whose elements are copied to the new `System.Collections.Generic.Dictionary`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.EqualityComparer` for the type of the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`dictionary` contains one or more duplicate keys.</exception>
  public Dictionary(IDictionary<TKey,TValue> dictionary, IEqualityComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary` class that contains elements copied from the specified `System.Collections.Generic.IEnumerable`.</summary>
  /// <param name="collection">The `System.Collections.Generic.IEnumerable` whose elements are copied to the new `System.Collections.Generic.Dictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`collection` contains one or more duplicated keys.</exception>
  public Dictionary(IEnumerable<KeyValuePair<TKey,TValue>> collection);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary` class that contains elements copied from the specified `System.Collections.Generic.IEnumerable` and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="collection">The `System.Collections.Generic.IEnumerable` whose elements are copied to the new `System.Collections.Generic.Dictionary`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.EqualityComparer` for the type of the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`collection` contains one or more duplicated keys.</exception>
  public Dictionary(IEnumerable<KeyValuePair<TKey,TValue>> collection, IEqualityComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary` class that is empty, has the default initial capacity, and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.EqualityComparer` for the type of the key.</param>
  public Dictionary(IEqualityComparer<TKey> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary` class that is empty, has the specified initial capacity, and uses the default equality comparer for the key type.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Generic.Dictionary` can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than 0.</exception>
  public Dictionary(int capacity);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary` class that is empty, has the specified initial capacity, and uses the specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Generic.Dictionary` can contain.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` implementation to use when comparing keys, or `null` to use the default `System.Collections.Generic.EqualityComparer` for the type of the key.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than 0.</exception>
  public Dictionary(int capacity, IEqualityComparer<TKey> comparer);

  /// <summary>Adds the specified key and value to the dictionary.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add. The value can be `null` for reference types.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.Generic.Dictionary`.</exception>
  public void Add(TKey key, TValue value);

  /// <summary>Removes all keys and values from the `System.Collections.Generic.Dictionary`.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Collections.Generic.Dictionary` contains the specified key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Generic.Dictionary`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.Dictionary` contains an element with the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(TKey key);

  /// <summary>Determines whether the `System.Collections.Generic.Dictionary` contains a specific value.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Generic.Dictionary`. The value can be `null` for reference types.</param>
  /// <returns>`true` if the `System.Collections.Generic.Dictionary` contains an element with the specified value; otherwise, `false`.</returns>
  public bool ContainsValue(TValue value);

  /// <summary>Ensures that the dictionary can hold up to a specified number of entries without any further expansion of its backing storage.</summary>
  /// <param name="capacity">The number of entries.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than 0.</exception>
  /// <returns>The current capacity of the `System.Collections.Generic.Dictionary`.</returns>
  public int EnsureCapacity(int capacity);

  /// <summary>Gets an instance of a type that can be used to perform operations on the current `System.Collections.Generic.Dictionary` using a `TAlternateKey` as a key instead of a `TKey`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The dictionary's comparer is not compatible with `TAlternateKey`.</exception>
  /// <returns>The created lookup instance.</returns>
  public AlternateLookup<TKey,TValue,TAlternateKey> GetAlternateLookup<TAlternateKey>();

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.Dictionary`.</summary>
  /// <returns>A `System.Collections.Generic.Dictionary.Enumerator` structure for the `System.Collections.Generic.Dictionary`.</returns>
  public Enumerator<TKey,TValue> GetEnumerator();

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and returns the data needed to serialize the `System.Collections.Generic.Dictionary` instance.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object that contains the information required to serialize the `System.Collections.Generic.Dictionary` instance.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` structure that contains the source and destination of the serialized stream associated with the `System.Collections.Generic.Dictionary` instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and raises the deserialization event when the deserialization is complete.</summary>
  /// <param name="sender">The source of the deserialization event.</param>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `System.Runtime.Serialization.SerializationInfo` object associated with the current `System.Collections.Generic.Dictionary` instance is invalid.</exception>
  public void OnDeserialization(object sender);

  /// <summary>Removes the value with the specified key from the `System.Collections.Generic.Dictionary`.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the element is successfully found and removed; otherwise, `false`. This method returns `false` if `key` is not found in the `System.Collections.Generic.Dictionary`.</returns>
  public bool Remove(TKey key);

  /// <summary>Removes the value with the specified key from the `System.Collections.Generic.Dictionary`, and copies the element to the `value` parameter.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <param name="value">The removed element.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the element is successfully found and removed; otherwise, `false`.</returns>
  public bool Remove(TKey key, out TValue value);

  /// <summary>Sets the capacity of this dictionary to what it would be if it had been originally initialized with all its entries.</summary>
  public void TrimExcess();

  /// <summary>Sets the capacity of this dictionary to hold up a specified number of entries without any further expansion of its backing storage.</summary>
  /// <param name="capacity">The new capacity.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than `System.Collections.Generic.Dictionary.Count`.</exception>
  public void TrimExcess(int capacity);

  /// <summary>Attempts to add the specified key and value to the dictionary.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add. It can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the key/value pair was added to the dictionary successfully; otherwise, `false`.</returns>
  public bool TryAdd(TKey key, TValue value);

  /// <summary>Call `TryGetAlternateLookup(lookup)` to obtain a `bool` value.</summary>
  public bool TryGetAlternateLookup<TAlternateKey>(out AlternateLookup<TKey,TValue,TAlternateKey> lookup);

  /// <summary>Gets the value associated with the specified key.</summary>
  /// <param name="key">The key of the value to get.</param>
  /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, the default value for the type of the `value` parameter. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.Dictionary` contains an element with the specified key; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);

  /// <summary>Provides a type that can be used to perform operations on a `System.Collections.Generic.Dictionary` using a `TAlternateKey` as a key instead of a `TKey`.</summary>
  public struct AlternateLookup<TKey,TValue,TAlternateKey> {

    /// <summary>Gets the `System.Collections.Generic.Dictionary` against which this instance performs operations.</summary>
    public Dictionary<TKey,TValue> Dictionary { get; }

    /// <summary>Gets or sets the value associated with the specified alternate key.</summary>
    /// <param name="key">The alternate key of the value to get or set.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <exception cref="T:System.Collections.Generic.KeyNotFoundException">The property is retrieved and alternate key does not exist in the collection.</exception>
    /// <returns>The value associated with the specified alternate key. If the specified alternate key is not found, a get operation throws a `System.Collections.Generic.KeyNotFoundException`, and a set operation creates a new element with the specified key.</returns>
    public TValue Item { get; set; }

    /// <summary>Determines whether the `System.Collections.Generic.Dictionary` contains the specified alternate key.</summary>
    /// <param name="key">The alternate key to check.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if the key is in the dictionary; otherwise, `false`.</returns>
    public bool ContainsKey(TAlternateKey key);

    /// <summary>Attempts to add the specified key and value to the dictionary.</summary>
    /// <param name="key">The alternate key of the element to add.</param>
    /// <param name="value">The value of the element to add.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if the key/value pair was added to the dictionary successfully; otherwise, `false`.</returns>
    public bool TryAdd(TAlternateKey key, TValue value);

    /// <summary>Gets the value associated with the specified alternate key.</summary>
    /// <param name="key">The alternate key of the value to get.</param>
    /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, the default value for the type of the value parameter.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if an entry was found; otherwise, `false`.</returns>
    public bool TryGetValue(TAlternateKey key, out TValue value);

    /// <summary>Gets the value associated with the specified alternate key.</summary>
    /// <param name="key">The alternate key of the value to get.</param>
    /// <param name="actualKey">When this method returns, contains the actual key associated with the alternate key, if the key is found; otherwise, the default value for the type of the key parameter.</param>
    /// <param name="value">When this method returns, contains the value associated with the specified key, if the key is found; otherwise, the default value for the type of the value parameter.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if an entry was found; otherwise, `false`.</returns>
    public bool TryGetValue(TAlternateKey key, out TKey actualKey, out TValue value);

    /// <summary>Removes the value with the specified alternate key from the `System.Collections.Generic.Dictionary`.</summary>
    /// <param name="key">The alternate key of the element to remove.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if the element is successfully found and removed; otherwise, `false`.</returns>
    public bool Remove(TAlternateKey key);

    /// <summary>Removes the value with the specified alternate key from the `System.Collections.Generic.Dictionary`, and copies the element to the value parameter.</summary>
    /// <param name="key">The alternate key of the element to remove.</param>
    /// <param name="actualKey">When this method returns, contains the removed key.</param>
    /// <param name="value">When this method returns, contains the removed element.</param>
    /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
    /// <returns>`true` if the element is successfully found and removed; otherwise, `false`.</returns>
    public bool Remove(TAlternateKey key, out TKey actualKey, out TValue value);
  }

  /// <summary>Enumerates the elements of a `System.Collections.Generic.Dictionary`.</summary>
  public struct Enumerator<TKey,TValue> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element in the `System.Collections.Generic.Dictionary` at the current position of the enumerator.</returns>
    public KeyValuePair<TKey,TValue> Current { get; }

    /// <summary>Releases all resources used by the `System.Collections.Generic.Dictionary.Enumerator`.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.Dictionary`.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }

  /// <summary>Represents the collection of keys in a `System.Collections.Generic.Dictionary`. This class cannot be inherited.</summary>
  public class KeyCollection<TKey,TValue> {

    /// <summary>Gets the number of elements contained in the `System.Collections.Generic.Dictionary.KeyCollection`.</summary>
    /// <returns>The number of elements contained in the `System.Collections.Generic.Dictionary.KeyCollection`. Retrieving the value of this property is an O(1) operation.</returns>
    public int Count { get; }

    /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary.KeyCollection` class that reflects the keys in the specified `System.Collections.Generic.Dictionary`.</summary>
    /// <param name="dictionary">The `System.Collections.Generic.Dictionary` whose keys are reflected in the new `System.Collections.Generic.Dictionary.KeyCollection`.</param>
    /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
    public KeyCollection(Dictionary<TKey,TValue> dictionary);

    /// <summary>Copies the `System.Collections.Generic.Dictionary.KeyCollection` elements to an existing one-dimensional `System.Array`, starting at the specified array index.</summary>
    /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.Dictionary.KeyCollection`. The `System.Array` must have zero-based indexing.</param>
    /// <param name="index">The zero-based index in `array` at which copying begins.</param>
    /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
    /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.Dictionary.KeyCollection` is greater than the available space from `index` to the end of the destination `array`.</exception>
    public void CopyTo(TKey[] array, int index);

    /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.Dictionary.KeyCollection`.</summary>
    /// <returns>A `System.Collections.Generic.Dictionary.KeyCollection.Enumerator` for the `System.Collections.Generic.Dictionary.KeyCollection`.</returns>
    public Enumerator<TKey,TValue> GetEnumerator();

    /// <summary>Determines whether the `System.Collections.Generic.ICollection` contains a specific value.</summary>
    /// <param name="item">The object to locate in the `System.Collections.Generic.ICollection`.</param>
    /// <returns>`true` if `item` is found in the `System.Collections.Generic.ICollection`; otherwise, `false`.</returns>
    public bool Contains(TKey item);

    /// <summary>Enumerates the elements of a `System.Collections.Generic.Dictionary.KeyCollection`.</summary>
    public struct Enumerator<TKey,TValue> {

      /// <summary>Gets the element at the current position of the enumerator.</summary>
      /// <returns>The element in the `System.Collections.Generic.Dictionary.KeyCollection` at the current position of the enumerator.</returns>
      public TKey Current { get; }

      /// <summary>Releases all resources used by the `System.Collections.Generic.Dictionary.KeyCollection.Enumerator`.</summary>
      public void Dispose();

      /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.Dictionary.KeyCollection`.</summary>
      /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
      /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
      public bool MoveNext();
    }
  }

  /// <summary>Represents the collection of values in a `System.Collections.Generic.Dictionary`. This class cannot be inherited.</summary>
  public class ValueCollection<TKey,TValue> {

    /// <summary>Gets the number of elements contained in the `System.Collections.Generic.Dictionary.ValueCollection`.</summary>
    /// <returns>The number of elements contained in the `System.Collections.Generic.Dictionary.ValueCollection`.</returns>
    public int Count { get; }

    /// <summary>Initializes a new instance of the `System.Collections.Generic.Dictionary.ValueCollection` class that reflects the values in the specified `System.Collections.Generic.Dictionary`.</summary>
    /// <param name="dictionary">The `System.Collections.Generic.Dictionary` whose values are reflected in the new `System.Collections.Generic.Dictionary.ValueCollection`.</param>
    /// <exception cref="T:System.ArgumentNullException">`dictionary` is `null`.</exception>
    public ValueCollection(Dictionary<TKey,TValue> dictionary);

    /// <summary>Copies the `System.Collections.Generic.Dictionary.ValueCollection` elements to an existing one-dimensional `System.Array`, starting at the specified array index.</summary>
    /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.Dictionary.ValueCollection`. The `System.Array` must have zero-based indexing.</param>
    /// <param name="index">The zero-based index in `array` at which copying begins.</param>
    /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
    /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.Dictionary.ValueCollection` is greater than the available space from `index` to the end of the destination `array`.</exception>
    public void CopyTo(TValue[] array, int index);

    /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.Dictionary.ValueCollection`.</summary>
    /// <returns>A `System.Collections.Generic.Dictionary.ValueCollection.Enumerator` for the `System.Collections.Generic.Dictionary.ValueCollection`.</returns>
    public Enumerator<TKey,TValue> GetEnumerator();

    /// <summary>Enumerates the elements of a `System.Collections.Generic.Dictionary.ValueCollection`.</summary>
    public struct Enumerator<TKey,TValue> {

      /// <summary>Gets the element at the current position of the enumerator.</summary>
      /// <returns>The element in the `System.Collections.Generic.Dictionary.ValueCollection` at the current position of the enumerator.</returns>
      public TValue Current { get; }

      /// <summary>Releases all resources used by the `System.Collections.Generic.Dictionary.ValueCollection.Enumerator`.</summary>
      public void Dispose();

      /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.Dictionary.ValueCollection`.</summary>
      /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
      /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
      public bool MoveNext();
    }
  }
}
